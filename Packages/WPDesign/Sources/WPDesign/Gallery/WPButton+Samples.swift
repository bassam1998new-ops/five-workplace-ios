#if DEBUG
import SwiftUI

extension WPSamples {
    static func button(_ language: WPSampleLanguage) -> [WPPartSample] {
        let title = language.text("Approve", "موافقة")
        let long = language.text(
            "Send the careers page back with my notes",
            "إعادة صفحة الوظائف مع ملاحظاتي"
        )
        let saving = language.text("Saving…", "جارٍ الحفظ…")
        let again = language.text("Try again", "إعادة المحاولة")
        return [
            WPPartSample("main") { WPButton(title) {} },
            WPPartSample("quiet") { WPButton(title, kind: .quiet) {} },
            WPPartSample("outline") { WPButton(title, kind: .outline) {} },
            WPPartSample("danger") { WPButton(title, kind: .danger) {} },
            WPPartSample("quietOnTint") {
                WPButton(title, kind: .quietOnTint) {}
                    .padding(WPSpace.large)
                    .background(WPColor.peach.color)
            },
            WPPartSample("icon") { WPButton(title, systemImage: "checkmark") {} },
            WPPartSample("small") { WPButton(title, size: .small) {} },
            WPPartSample("big") { WPButton(title, size: .big) {} },
            WPPartSample("wide") { WPButton(title, fillsWidth: true) {} },
            WPPartSample("pressed") { WPButton(title) {}.environment(\.wpShowsPressed, true) },
            WPPartSample("off") { WPButton(title) {}.disabled(true) },
            WPPartSample("loading") { WPButton(saving, isLoading: true) {} },
            WPPartSample("wrong") { WPButton(again, systemImage: "exclamationmark") {} },
            WPPartSample("long") { WPButton(long, fillsWidth: true) {} }
        ]
    }

    static func iconButton(_ language: WPSampleLanguage) -> [WPPartSample] {
        let alerts = language.text("Alerts", "التنبيهات")
        let close = language.text("Close", "إغلاق")
        return [
            WPPartSample("glass") { WPIconButton(alerts, systemImage: "bell") {} },
            WPPartSample("quiet") { WPIconButton(close, systemImage: "xmark", surface: .quiet) {} },
            WPPartSample("badge") { WPIconButton(alerts, systemImage: "bell", badge: 3) {} },
            WPPartSample("manyNew") { WPIconButton(alerts, systemImage: "bell", badge: 128) {} },
            WPPartSample("pressed") {
                WPIconButton(alerts, systemImage: "bell") {}.environment(\.wpShowsPressed, true)
            },
            WPPartSample("off") { WPIconButton(alerts, systemImage: "bell") {}.disabled(true) }
        ]
    }
}
#endif
