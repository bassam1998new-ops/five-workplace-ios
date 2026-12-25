#if DEBUG
import SwiftUI

extension WPSamples {
    static func sheetHeader(_ language: WPSampleLanguage) -> [WPPartSample] {
        let title = language.text("Meeting room", "غرفة الاجتماعات")
        let long = language.text(
            "Which of the three stand designs should go to the printer?",
            "أي تصميم من تصاميم الجناح الثلاثة نرسله إلى المطبعة؟"
        )
        let share = language.text("Share", "مشاركة")
        return [
            WPPartSample("normal") { WPSheetHeader(title, close: {}) },
            WPPartSample("accessory") {
                WPSheetHeader(title, accessory: {
                    WPIconButton(share, systemImage: "square.and.arrow.up", surface: .quiet) {}
                }, close: {})
            },
            WPPartSample("pressed") {
                WPSheetHeader(title, close: {}).environment(\.wpShowsPressed, true)
            },
            WPPartSample("off") { WPSheetHeader(title, close: {}).disabled(true) },
            WPPartSample("long") {
                WPSheetHeader(long, accessory: {
                    WPButton(share, kind: .quiet, size: .small) {}
                }, close: {})
            }
        ]
    }
}
#endif
