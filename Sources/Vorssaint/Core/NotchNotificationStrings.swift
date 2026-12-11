// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import Foundation

struct NotchNotificationStrings {
    let title: String
    let description: String
    let privacy: String
    let empty: String
    let waiting: String
    let open: String
    let dismiss: String
    let clearAll: String
    let unavailable: String
    let hideSystemBanner: String
    let hideSystemBannerHint: String
    let tallerList: String
    let tallerListHint: String
}

extension FeatureStrings {
    static func notchNotificationsIslandOnly(_ language: AppLanguage) -> (title: String, hint: String) {
        switch language {
        case .enUS:
            return ("Keep only in the Dynamic Island", "Remove each temporary notification’s system copy once it reaches the island. The island’s list clears when you lock your Mac or quit.")
        case .ptBR:
            return ("Manter apenas no Dynamic Island", "Remove a cópia de cada aviso temporário do sistema ao recebê-lo na ilha. A lista é apagada ao bloquear o Mac ou sair do app.")
        case .es:
            return ("Conservar solo en Dynamic Island", "Elimina la copia de cada aviso temporal al recibirlo en la isla. La lista se borra al bloquear el Mac o cerrar la app.")
        case .sk:
            return ("Ponechať len v Dynamic Island", "Po prijatí do ostrova odstráni systémovú kópiu dočasného hlásenia. Zoznam sa vymaže pri zamknutí Macu alebo ukončení aplikácie.")
        case .de:
            return ("Nur in der Dynamic Island behalten", "Entfernt nach der Übernahme die Systemkopie vorübergehender Hinweise. Beim Sperren des Mac oder Beenden der App wird die Liste geleert.")
        case .fr:
            return ("Conserver uniquement dans le Dynamic Island", "Supprime la copie système des alertes temporaires après réception. La liste est vidée lorsque vous verrouillez le Mac ou quittez l’app.")
        case .it:
            return ("Conserva solo nel Dynamic Island", "Rimuove la copia di sistema degli avvisi temporanei ricevuti dall’isola. L’elenco si svuota quando blocchi il Mac o esci dall’app.")
        case .ru:
            return ("Хранить только в Dynamic Island", "Удаляет системную копию временного уведомления после получения. Список очищается при блокировке Mac или выходе из приложения.")
        case .tr:
            return ("Yalnızca Dynamic Island’da sakla", "Geçici bildirim adaya ulaştığında sistem kopyası silinir. Mac kilitlendiğinde veya uygulamadan çıkıldığında liste temizlenir.")
        case .ja:
            return ("Dynamic Islandにのみ残す", "一時的な通知を受信後、システム側のコピーを削除します。Macのロック時やアプリの終了時に一覧が消去されます。")
        case .ko:
            return ("Dynamic Island에만 보관", "일시적 알림이 Dynamic Island에 도착하면 시스템 사본을 제거합니다. Mac을 잠그거나 앱을 종료하면 목록이 지워집니다.")
        case .zhHans:
            return ("只在灵动岛留档", "临时通知进岛后移除系统副本。锁屏或退出时，岛内列表会清空。")
        case .zhTW, .zhHK:
            return ("只在 Dynamic Island 保留通知", "暫時通知進入 Dynamic Island 後會移除系統副本。鎖定 Mac 或結束 App 時會清空清單。")
        case .uk:
            return ("Зберігати лише в Dynamic Island", "Видаляє системну копію тимчасового сповіщення після отримання. Список очищається під час замикання Mac або виходу із застосунку.")
        }
    }

    static func notchNotifications(_ language: AppLanguage) -> NotchNotificationStrings {
        switch language {
        case .enUS: return NotchNotificationStrings(
            title: "Notifications",
            description: "New system notifications in the Dynamic Island.",
            privacy: "Show new visible banners only. Messages stay in memory and are cleared when you lock this Mac or turn this off.",
            empty: "New notifications will appear here",
            waiting: "Waiting for the system notification service",
            open: "Open",
            dismiss: "Dismiss",
            clearAll: "Clear All",
            unavailable: "This notification can no longer accept this action.",
            hideSystemBanner: "Hide the system banner",
            hideSystemBannerHint: "Hide the original while the Dynamic Island shows it. To mirror an app’s notifications, keep its desktop alerts on in macOS.",
            tallerList: "Taller notification list",
            tallerListHint: "Show more messages at once while Notifications is open. Other pages keep their usual size.")
        case .ptBR: return NotchNotificationStrings(
            title: "Notificações",
            description: "Novas notificações do sistema no Dynamic Island.",
            privacy: "Mostre apenas os novos avisos visíveis. As mensagens ficam na memória e somem ao bloquear este Mac ou desligar o recurso.",
            empty: "As novas notificações vão aparecer aqui",
            waiting: "Aguardando as notificações do sistema",
            open: "Abrir",
            dismiss: "Dispensar",
            clearAll: "Limpar tudo",
            unavailable: "Esta notificação não aceita mais esta ação.",
            hideSystemBanner: "Esconder aviso do sistema",
            hideSystemBannerHint: "Esconde o aviso original enquanto o Dynamic Island o mostra. Para ver os avisos de um app na ilha, mantenha os alertas desse app ativados na mesa do macOS.",
            tallerList: "Lista de notificações mais alta",
            tallerListHint: "Mostre mais mensagens de uma vez com Notificações aberto. As outras páginas mantêm o tamanho normal.")
        case .es: return NotchNotificationStrings(
            title: "Notificaciones",
            description: "Nuevas notificaciones del sistema en el Dynamic Island.",
            privacy: "Muestra solo los avisos nuevos visibles. Los mensajes se guardan en memoria y se borran al bloquear este Mac o desactivar la función.",
            empty: "Las nuevas notificaciones aparecerán aquí",
            waiting: "Esperando las notificaciones del sistema",
            open: "Abrir",
            dismiss: "Descartar",
            clearAll: "Borrar todo",
            unavailable: "Esta notificación ya no admite esta acción.",
            hideSystemBanner: "Ocultar el aviso del sistema",
            hideSystemBannerHint: "Oculta el aviso original mientras el Dynamic Island lo muestra. Para ver las notificaciones de una app en la isla, mantén activados sus avisos en el escritorio de macOS.",
            tallerList: "Lista de notificaciones más alta",
            tallerListHint: "Muestra más mensajes a la vez mientras Notificaciones está abierta. Las demás páginas conservan su tamaño habitual.")
        case .sk: return NotchNotificationStrings(
            title: "Hlásenia",
            description: "Nové systémové hlásenia v Dynamic Island.",
            privacy: "Zobrazuje iba nové viditeľné hlásenia. Správy zostávajú v pamäti a vymažú sa pri uzamknutí tohto Macu alebo pri vypnutí tejto funkcie.",
            empty: "Nové hlásenia sa zobrazia tu",
            waiting: "Čaká sa na systémovú službu hlásení",
            open: "Otvoriť",
            dismiss: "Zavrieť",
            clearAll: "Vymazať všetko",
            unavailable: "Toto hlásenie už túto akciu neumožňuje.",
            hideSystemBanner: "Skryť systémové hlásenie",
            hideSystemBannerHint: "Skryje pôvodné hlásenie, kým ho zobrazuje Dynamic Island. Pre apky, ktorých hlásenia chcete zrkadliť, nechajte v macOS zapnuté hlásenia na ploche.",
            tallerList: "Vyšší zoznam hlásení",
            tallerListHint: "Zobrazí viac správ naraz, keď je otvorené Hlásenia. Ostatné stránky si zachovajú pôvodnú veľkosť.")
        case .de: return NotchNotificationStrings(
            title: "Mitteilungen",
            description: "Neue Systemmitteilungen im Dynamic Island.",
            privacy: "Zeigt nur neue sichtbare Hinweise. Nachrichten bleiben im Arbeitsspeicher und werden beim Sperren oder Ausschalten gelöscht.",
            empty: "Neue Mitteilungen erscheinen hier",
            waiting: "Warten auf den Mitteilungsdienst des Systems",
            open: "Öffnen",
            dismiss: "Verwerfen",
            clearAll: "Alle löschen",
            unavailable: "Diese Mitteilung unterstützt diese Aktion nicht mehr.",
            hideSystemBanner: "Systemhinweis ausblenden",
            hideSystemBannerHint: "Blendet den ursprünglichen Hinweis aus, solange die Dynamic Island ihn zeigt. Lass in macOS die Hinweise auf dem Schreibtisch für Apps aktiviert, deren Mitteilungen du hier sehen möchtest.",
            tallerList: "Höhere Mitteilungsliste",
            tallerListHint: "Zeigt mehr Mitteilungen gleichzeitig, solange Mitteilungen geöffnet ist. Andere Seiten behalten ihre Größe.")
        case .fr: return NotchNotificationStrings(
            title: "Notifications",
            description: "Les nouvelles notifications système dans le Dynamic Island.",
            privacy: "Affiche uniquement les nouvelles alertes visibles. Les messages restent en mémoire et sont effacés au verrouillage ou à la désactivation.",
            empty: "Les nouvelles notifications apparaîtront ici",
            waiting: "En attente du service de notifications système",
            open: "Ouvrir",
            dismiss: "Ignorer",
            clearAll: "Tout effacer",
            unavailable: "Cette notification ne permet plus cette action.",
            hideSystemBanner: "Masquer la bannière système",
            hideSystemBannerHint: "Masque la bannière d’origine pendant que la Dynamic Island l’affiche. Pour y voir les notifications d’une app, laissez ses alertes sur le bureau activées dans macOS.",
            tallerList: "Liste de notifications plus haute",
            tallerListHint: "Affiche plus de messages à la fois lorsque Notifications est ouvert. Les autres pages gardent leur taille habituelle.")
        case .it: return NotchNotificationStrings(
            title: "Notifiche",
            description: "Nuove notifiche di sistema nel Dynamic Island.",
            privacy: "Mostra solo i nuovi avvisi visibili. I messaggi restano in memoria e vengono cancellati al blocco o alla disattivazione.",
            empty: "Le nuove notifiche appariranno qui",
            waiting: "In attesa del servizio notifiche di sistema",
            open: "Apri",
            dismiss: "Ignora",
            clearAll: "Cancella tutto",
            unavailable: "Questa notifica non consente più questa azione.",
            hideSystemBanner: "Nascondi l’avviso di sistema",
            hideSystemBannerHint: "Nasconde l’avviso originale mentre il Dynamic Island lo mostra. Per vedere le notifiche di un’app nell’isola, lascia attivi i suoi avvisi sulla scrivania di macOS.",
            tallerList: "Elenco notifiche più alto",
            tallerListHint: "Mostra più messaggi alla volta mentre Notifiche è aperta. Le altre pagine mantengono le dimensioni abituali.")
        case .ru: return NotchNotificationStrings(
            title: "Уведомления",
            description: "Новые системные уведомления в вырезе экрана.",
            privacy: "Только новые видимые уведомления. Сообщения хранятся в памяти и удаляются при блокировке Mac или отключении функции.",
            empty: "Здесь появятся новые уведомления",
            waiting: "Ожидание службы системных уведомлений",
            open: "Открыть",
            dismiss: "Убрать",
            clearAll: "Очистить все",
            unavailable: "Это уведомление больше не поддерживает данное действие.",
            hideSystemBanner: "Скрывать системное уведомление",
            hideSystemBannerHint: "Скрывает исходное уведомление, пока его показывает Dynamic Island. Чтобы видеть здесь уведомления приложения, оставьте включённым их показ на рабочем столе macOS.",
            tallerList: "Высокий список уведомлений",
            tallerListHint: "Показывает больше сообщений, пока открыты Уведомления. Остальные страницы сохраняют обычный размер.")
        case .tr: return NotchNotificationStrings(
            title: "Bildirimler",
            description: "Yeni sistem bildirimleri çentikte.",
            privacy: "Yalnızca yeni ve görünür bildirimleri gösterir. Mesajlar bellekte kalır ve Mac kilitlendiğinde veya özellik kapatıldığında silinir.",
            empty: "Yeni bildirimler burada görünecek",
            waiting: "Sistem bildirim hizmeti bekleniyor",
            open: "Aç",
            dismiss: "Kapat",
            clearAll: "Tümünü temizle",
            unavailable: "Bu bildirim artık bu işlemi desteklemiyor.",
            hideSystemBanner: "Sistem bildirimini gizle",
            hideSystemBannerHint: "Dynamic Island gösterirken asıl bildirimi gizler. Bir uygulamanın bildirimlerini adada görmek için macOS’te o uygulamanın masaüstü uyarılarını açık bırakın.",
            tallerList: "Daha uzun bildirim listesi",
            tallerListHint: "Bildirimler açıkken daha fazla ileti gösterir. Diğer sayfalar boyutlarını korur.")
        case .ja: return NotchNotificationStrings(
            title: "通知",
            description: "新しいシステム通知をDynamic Islandに表示します。",
            privacy: "新しく表示された通知のみを表示します。メッセージはメモリ内に保持され、Macのロック時や機能をオフにしたときに消去されます。",
            empty: "新しい通知がここに表示されます",
            waiting: "システムの通知サービスを待機中",
            open: "開く",
            dismiss: "閉じる",
            clearAll: "すべて消去",
            unavailable: "この通知では、この操作を実行できなくなりました。",
            hideSystemBanner: "システムの通知を隠す",
            hideSystemBannerHint: "Dynamic Islandに表示している間、元の通知を隠します。通知を表示したいアプリは、macOSの通知設定でデスクトップへの通知をオンにしてください。",
            tallerList: "通知リストを高くする",
            tallerListHint: "通知を開いている間、より多くのメッセージを表示します。他のページはこれまでどおりのサイズです。")
        case .ko: return NotchNotificationStrings(
            title: "알림",
            description: "새 시스템 알림을 Dynamic Island에서 확인하세요.",
            privacy: "새로 표시된 알림만 보여줍니다. 메시지는 메모리에 보관되며 Mac을 잠그거나 기능을 끄면 지워집니다.",
            empty: "새 알림이 여기에 표시됩니다",
            waiting: "시스템 알림 서비스를 기다리는 중",
            open: "열기",
            dismiss: "닫기",
            clearAll: "모두 지우기",
            unavailable: "이 알림에서는 더 이상 이 동작을 사용할 수 없습니다.",
            hideSystemBanner: "시스템 알림 숨기기",
            hideSystemBannerHint: "Dynamic Island에 표시되는 동안 원래 알림을 숨깁니다. 앱 알림을 Dynamic Island에서 보려면 macOS 알림 설정에서 해당 앱의 데스크탑 알림을 켜 두세요.",
            tallerList: "더 높은 알림 목록",
            tallerListHint: "알림을 열어 둔 동안 더 많은 메시지를 표시합니다. 다른 페이지는 원래 크기를 유지합니다.")
        case .zhHans: return NotchNotificationStrings(
            title: "通知",
            description: "在Dynamic Island中查看新的系统通知。",
            privacy: "仅显示新出现的通知。消息只保存在内存中，锁定此 Mac 或关闭功能时会清除。",
            empty: "新通知将显示在这里",
            waiting: "正在等待系统通知服务",
            open: "打开",
            dismiss: "忽略",
            clearAll: "全部清除",
            unavailable: "此通知已无法执行此操作。",
            hideSystemBanner: "隐藏系统通知",
            hideSystemBannerHint: "在Dynamic Island中显示时隐藏原通知。要在岛上查看某个应用的通知，请在 macOS 的通知设置中为该应用开启桌面提醒。",
            tallerList: "更高的通知列表",
            tallerListHint: "打开通知中心时一次显示更多消息；其他功能仍保持原有尺寸。")
        case .zhTW: return NotchNotificationStrings(
            title: "通知",
            description: "在Dynamic Island中查看新的系統通知。",
            privacy: "只顯示新出現的通知。訊息僅保留在記憶體中，鎖定這部 Mac 或關閉功能時會清除。",
            empty: "新通知會顯示在這裡",
            waiting: "正在等待系統通知服務",
            open: "打開",
            dismiss: "關閉",
            clearAll: "全部清除",
            unavailable: "此通知已無法執行此操作。",
            hideSystemBanner: "隱藏系統通知",
            hideSystemBannerHint: "在Dynamic Island中顯示時隱藏原通知。若要在島上查看某個 App 的通知，請在 macOS 的通知設定中為該 App 開啟桌面提示。",
            tallerList: "更高的通知列表",
            tallerListHint: "開啟通知中心時一次顯示更多訊息；其他功能維持原有尺寸。")
        case .zhHK: return NotchNotificationStrings(
            title: "通知",
            description: "在Dynamic Island中查看新的系統通知。",
            privacy: "只顯示新出現的通知。訊息只保留在記憶體中，鎖定此 Mac 或關閉功能時會清除。",
            empty: "新通知會顯示在這裏",
            waiting: "正在等候系統通知服務",
            open: "開啟",
            dismiss: "關閉",
            clearAll: "全部清除",
            unavailable: "此通知已無法執行此操作。",
            hideSystemBanner: "隱藏系統通知",
            hideSystemBannerHint: "在Dynamic Island顯示時隱藏原通知。如要在島上查看某個 App 的通知，請在 macOS 的通知設定中為該 App 開啟桌面提示。",
            tallerList: "更高的通知列表",
            tallerListHint: "開啟通知中心時一次顯示更多訊息；其他功能維持原有尺寸。")
        case .uk: return NotchNotificationStrings(
            title: "Сповіщення",
            description: "Нові системні сповіщення у Dynamic Island.",
            privacy: "Показує лише нові видимі банери. Повідомлення залишаються в пам’яті та очищаються, коли ви блокуєте цей Mac або вимикаєте цю функцію.",
            empty: "Нові сповіщення з’являться тут",
            waiting: "Очікування на службу системних сповіщень",
            open: "Відкрити",
            dismiss: "Відхилити",
            clearAll: "Очистити все",
            unavailable: "Це сповіщення більше не підтримує цю дію.",
            hideSystemBanner: "Приховувати системний банер",
            hideSystemBannerHint: "Приховує оригінальний банер, поки його показує Dynamic Island. Щоб бачити тут сповіщення програми, залиште для неї ввімкненими сповіщення на робочому столі macOS.",
            tallerList: "Вищий список сповіщень",
            tallerListHint: "Показує більше повідомлень, поки відкрито Сповіщення. Інші сторінки зберігають звичайний розмір.")
        }
    }
}
