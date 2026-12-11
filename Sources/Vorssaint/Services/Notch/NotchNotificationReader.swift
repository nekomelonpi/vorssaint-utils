// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import AppKit
import ApplicationServices

typealias NotchNotificationReader = NotchNotificationReaderCore<NotchNativeNotificationAccess>

extension NotchNotificationReaderCore where Access == NotchNativeNotificationAccess {
    convenience init(pid: pid_t, cancellation: DispatchWorkItem) {
        let bundle = Bundle(path: "/System/Library/CoreServices/NotificationCenter.app")
        let localized = bundle.map {
            NotchNotificationSources.localizedTables("Localizable", in: $0, languages: Locale.preferredLanguages)
        } ?? []
        let closeTitle = localized.compactMap { $0["Close"] as? String }.first
            ?? bundle?.localizedString(forKey: "Close", value: "Close", table: "Localizable") ?? "Close"
        let descriptionFormats = NotchNotificationSupport.applicationDescriptionKeys.flatMap { key in
            (localized.compactMap { $0[key] as? String } + [key])
                .compactMap(NotchNotificationSupport.ApplicationDescriptionFormat.init)
        }
        self.init(access: NotchNativeNotificationAccess(pid: pid),
                  allowed: { !cancellation.isCancelled && NotchNotificationSupport.isEnabled() && AXIsProcessTrusted() },
                  sourceApplicationName: { labels in
                      guard !labels.isEmpty else { return nil }
                      return NotchNotificationSources.source(for: labels)?.name
                  }, sourceDescriptionFormats: descriptionFormats,
                  allowsNativeClose: { NotchNotificationSupport.dismissesNative() }, nativeCloseTitle: closeTitle,
                  displays: {
                      var count: UInt32 = 0
                      guard CGGetActiveDisplayList(0, nil, &count) == .success, count > 0 else { return [] }
                      var displays = [CGDirectDisplayID](repeating: 0, count: Int(count))
                      guard CGGetActiveDisplayList(count, &displays, &count) == .success else { return [] }
                      return displays.prefix(Int(count)).map(CGDisplayBounds)
                  })
    }
}

/// Resolves a notification's source among running and installed apps, so a
/// message from a closed app keeps its icon and can still open the app after
/// its native banner is gone (issue #2027). The installed list is walked on
/// the notification queue at most every few minutes; the main thread only
/// reads the last walk.
enum NotchNotificationSources {
    typealias Identity = (name: String, bundleIdentifier: String)
    private static let lock = NSLock()
    private static var installed: [Identity] = []
    private static var walkedAt: TimeInterval?
    private static let maximumAge: TimeInterval = 10 * 60

    static func refreshIfStale() {
        let now = ProcessInfo.processInfo.systemUptime
        guard lock.withLock({ walkedAt.map { now - $0 >= maximumAge } ?? true }) else { return }
        let languages = Locale.preferredLanguages
        let apps = InstalledApps.installedApplications(includeSystemApplications: true)
            .flatMap { app -> [Identity] in
                guard let identifier = app.bundleID else { return [] }
                return names(for: app, languages: languages).map { ($0, identifier) }
            }
        lock.withLock { installed = apps; walkedAt = now }
    }

    private static func names(for app: InstalledApps.InstalledApp, languages: [String]) -> [String] {
        guard let bundle = Bundle(url: app.url) else { return [app.name] }
        let keys = ["CFBundleDisplayName", "CFBundleName"]
        let localized = localizedTables("InfoPlist", in: bundle, languages: languages).flatMap { values in
            keys.compactMap { values[$0] as? String }
        }
        let names = localized + [app.name] + keys.compactMap { bundle.infoDictionary?[$0] as? String }
        var seen = Set<String>()
        return names.filter { !$0.isEmpty && seen.insert($0).inserted }
    }

    fileprivate static func localizedTables(_ name: String, in bundle: Bundle,
                                             languages: [String]) -> [[String: Any]] {
        guard let resources = bundle.resourceURL else { return [] }
        let localizations = Bundle.preferredLocalizations(from: bundle.localizations, forPreferences: languages)
        let table = plist(at: resources.appendingPathComponent("\(name).loctable"))
        return localizations.compactMap { language in
            table?[language] as? [String: Any]
                ?? plist(at: resources.appendingPathComponent("\(language).lproj/\(name).strings"))
        }
    }

    private static func plist(at url: URL) -> [String: Any]? {
        guard let data = try? Data(contentsOf: url),
              let value = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil) else { return nil }
        return value as? [String: Any]
    }

    static func source(for labels: [String]) -> (name: String, bundleIdentifier: String)? {
        guard labels.contains(where: { !$0.isEmpty }) else { return nil }
        var running: [Identity] = []
        var embedded: [Identity] = []
        for app in NSWorkspace.shared.runningApplications {
            guard let name = app.localizedName, let identifier = app.bundleIdentifier else { continue }
            if NotchNotificationSupport.isEmbeddedApplication(at: app.bundleURL) {
                embedded.append((name, identifier))
            } else {
                running.append((name, identifier))
            }
        }
        let installed = lock.withLock { self.installed }
        guard let identifier = NotchNotificationSupport.sourceBundleIdentifier(
            for: labels, running: running, installed: installed, embedded: embedded) else { return nil }
        return (running + installed + embedded).first { $0.bundleIdentifier == identifier }
    }
}

/// Thin native adapter. The core owns traversal, identity checks, budgets and
/// action order; this type only translates its operations to accessibility calls.
struct NotchNativeNotificationAccess: NotchNotificationAccess {
    typealias Element = AXUIElement
    private enum Failure: Error { case unavailable }
    private let application: AXUIElement

    init(pid: pid_t) {
        application = AXUIElementCreateApplication(pid)
        AXUIElementSetMessagingTimeout(application, 0.1)
    }

    func windows() throws -> [AXUIElement] {
        guard let value = try value(application, kAXWindowsAttribute) else { return [] }
        guard let elements = value as? [AXUIElement] else { throw Failure.unavailable }
        return elements
    }

    func hasFocusedWindow() throws -> Bool {
        // AXNoValue means no focused window; an unsupported attribute cannot
        // establish that the center is closed, so it fails the read instead.
        guard let value = try value(application, kAXFocusedWindowAttribute, allowsUnsupported: false) else { return false }
        guard CFGetTypeID(value) == AXUIElementGetTypeID() else { throw Failure.unavailable }
        return true
    }

    func string(_ element: AXUIElement, _ attribute: String) throws -> String? {
        guard let value = try value(element, attribute) else { return nil }
        if attribute == "AXAttributedDescription", let text = value as? NSAttributedString { return text.string }
        guard let string = value as? String else { throw Failure.unavailable }
        return string
    }

    func children(_ element: AXUIElement) throws -> [AXUIElement] {
        guard let value = try value(element, kAXChildrenAttribute) else { return [] }
        guard let elements = value as? [AXUIElement] else { throw Failure.unavailable }
        return elements
    }

    func actions(_ element: AXUIElement) throws -> [String] {
        AXUIElementSetMessagingTimeout(element, 0.1)
        var result: CFArray?
        let error = AXUIElementCopyActionNames(element, &result)
        if error == .notImplemented || error == .actionUnsupported { return [] }
        guard error == .success, let actions = result as? [String] else { throw Failure.unavailable }
        return actions
    }

    /// Global screen coordinates with the origin at the top left, the same
    /// space as the display bounds the core compares against. Nil once the
    /// window is gone or when it has no position to move.
    func frame(_ element: AXUIElement) throws -> CGRect? {
        AXUIElementSetMessagingTimeout(element, 0.1)
        var result: CFTypeRef?
        let error = AXUIElementCopyAttributeValue(element, kAXPositionAttribute as CFString, &result)
        if [.invalidUIElement, .noValue, .attributeUnsupported].contains(error) { return nil }
        guard error == .success, let position = result, let size = try value(element, kAXSizeAttribute) else {
            throw Failure.unavailable
        }
        guard CFGetTypeID(position) == AXValueGetTypeID(), CFGetTypeID(size) == AXValueGetTypeID() else {
            throw Failure.unavailable
        }
        var origin = CGPoint.zero
        var extent = CGSize.zero
        guard AXValueGetValue(unsafeBitCast(position, to: AXValue.self), .cgPoint, &origin),
              AXValueGetValue(unsafeBitCast(size, to: AXValue.self), .cgSize, &extent) else { throw Failure.unavailable }
        return CGRect(origin: origin, size: extent)
    }

    func press(_ element: AXUIElement) -> Bool {
        perform(kAXPressAction, on: element)
    }

    func perform(_ action: String, on element: AXUIElement) -> Bool {
        AXUIElementSetMessagingTimeout(element, 0.1)
        return AXUIElementPerformAction(element, action as CFString) == .success
    }

    func move(_ element: AXUIElement, to origin: CGPoint) -> Bool {
        AXUIElementSetMessagingTimeout(element, 0.1)
        var origin = origin
        guard let value = AXValueCreate(.cgPoint, &origin) else { return false }
        return AXUIElementSetAttributeValue(element, kAXPositionAttribute as CFString, value) == .success
    }

    func same(_ lhs: AXUIElement, _ rhs: AXUIElement) -> Bool { CFEqual(lhs, rhs) }

    private func value(_ element: AXUIElement, _ attribute: String, allowsUnsupported: Bool = true) throws -> CFTypeRef? {
        AXUIElementSetMessagingTimeout(element, 0.1)
        var result: CFTypeRef?
        let error = AXUIElementCopyAttributeValue(element, attribute as CFString, &result)
        if error == .noValue || (allowsUnsupported && error == .attributeUnsupported) { return nil }
        guard error == .success else { throw Failure.unavailable }
        return result
    }
}
