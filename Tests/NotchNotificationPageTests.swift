// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import AppKit

/// The pure contracts behind the notifications page: a named source,
/// a vertical list that follows new arrivals only at its top,
/// and a page that grows without moving any other module's geometry.
enum NotchNotificationPageTests {
    static func run(_ suite: TestSuite) {
        sourceLine(suite)
        verticalList(suite)
        growth(suite)
        geometryIsolation(suite)
    }

    private static func sourceLine(_ suite: TestSuite) {
        suite.expect(NotchLayout.notificationSource("", fallback: "Notifications") == "Notifications"
               && NotchLayout.notificationSource("Mail", fallback: "Notifications") == "Mail",
               "a message without an app label uses the neutral source title")
        suite.expect(NotchLayout.notificationCardHeight >= 70 && NotchLayout.notificationCardHeight < 90
               && NotchLayout.notificationCardSpacing > 0,
               "a compact card keeps room for the icon, source, title and body")
    }

    private static func verticalList(_ suite: TestSuite) {
        suite.expect(NotchLayout.notificationFollowsInsertion(atTop: true)
               && !NotchLayout.notificationFollowsInsertion(atTop: false),
               "a new message pulls the list to the top only while it was already there")
        suite.expect(NotchLayout.notificationVisibleCards(contentHeight: 0) == 0
               && NotchLayout.notificationVisibleCards(contentHeight: 180) == 2
               && NotchLayout.notificationVisibleCards(contentHeight: 300) == 3
               && NotchLayout.notificationVisibleCards(contentHeight: 360) == 4,
               "the compact card baseline fits two rows, or three to four with the taller list")
    }

    private static func growth(_ suite: TestSuite) {
        suite.expect(NotchLayout.notificationContentHeight(native: 180, grows: false) == 180
               && NotchLayout.notificationContentHeight(native: 264, grows: false) == 264,
               "with the setting off the page is exactly the preset's strip")
        suite.expect(NotchLayout.notificationContentHeight(native: 180, grows: true) == 300
               && NotchLayout.notificationContentHeight(native: 264, grows: true) == 360
               && NotchLayout.notificationContentHeight(native: 400, grows: true) == 400
               && NotchLayout.notificationContentHeight(native: 580, grows: true) == 580,
               "compact grows to 300, spacious to 360, and a taller custom strip is never shrunk")
        var bounded = true
        for native in stride(from: CGFloat(0), through: 640, by: 20) {
            let grown = NotchLayout.notificationContentHeight(native: native, grows: true)
            if grown < native || grown - native > NotchLayout.notificationGrowthLimit { bounded = false }
        }
        suite.expect(bounded, "growth never shrinks a strip nor adds more than the gentle step")
    }

    private static func geometryIsolation(_ suite: TestSuite) {
        let screen = CGRect(x: 0, y: 0, width: 1512, height: 982)
        for layout in NotchSize.allCases {
            let native = NotchGeometry(screen: screen, safeAreaTop: 32, cameraWidth: 210, layout: layout)
            var grown = native
            grown.notificationsGrow = true
            let before = native.expandedSize(module: .notifications)
            let after = grown.expandedSize(module: .notifications)
            suite.expect(native.contentSize(for: before).height == native.contentBudget,
                   "with growth off the notifications page is the preset's strip: \(layout)")
            if layout == .custom {
                suite.expect(after == before,
                       "a height set by hand keeps its limit even while the setting is on: \(layout)")
            } else {
                suite.expect(after.height > before.height
                       && after.height - before.height <= NotchLayout.notificationGrowthLimit,
                       "the notifications page grows by at most the gentle step: \(layout)")
                suite.expect(grown.contentSize(for: after).height
                        == NotchLayout.notificationContentHeight(native: native.contentBudget, grows: true),
                       "the grown window and the page's content budget agree: \(layout)")
            }
            for module in NotchModule.allCases where module != .notifications {
                suite.expect(grown.expandedSize(module: module) == native.expandedSize(module: module),
                       "\(module.rawValue) keeps its native size while notifications grows: \(layout)")
            }
        }
        var shortScreen = NotchGeometry(screen: CGRect(x: 0, y: 0, width: 1024, height: 400),
                                        safeAreaTop: 0, cameraWidth: 0, layout: .spacious, silhouette: .capsule)
        shortScreen.notificationsGrow = true
        suite.expect(shortScreen.expandedSize(module: .notifications).height <= 400 - 48,
               "a short display still bounds the grown page below the menu bar")
    }
}
