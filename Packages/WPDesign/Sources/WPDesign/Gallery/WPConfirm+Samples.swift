#if DEBUG
import SwiftUI

extension WPSamples {
    static func confirm(_ language: WPSampleLanguage) -> [WPPartSample] {
        [
            WPPartSample("ask") {
                WPConfirm(
                    language.text("Delete this note?", "حذف هذه الملاحظة؟"),
                    message: language.text("It is removed for you.", "ستُحذف عندك."),
                    keepTitle: language.text("Keep it", "أبقها"),
                    removeTitle: language.text("Delete", "حذف"),
                    keep: {},
                    remove: {}
                )
            }
        ]
    }
}
#endif
