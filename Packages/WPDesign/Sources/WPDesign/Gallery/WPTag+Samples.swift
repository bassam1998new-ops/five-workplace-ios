#if DEBUG
import SwiftUI

extension WPSamples {
    static func tag(_ language: WPSampleLanguage) -> [WPPartSample] {
        [
            WPPartSample("good") { WPTag(language.text("Active", "نشط"), kind: .good) },
            WPPartSample("waiting") { WPTag(language.text("Waiting", "في الانتظار"), kind: .waiting) },
            WPPartSample("late") { WPTag(language.text("Late", "متأخر"), kind: .late) },
            WPPartSample("met") { WPTag(language.text("A number", "رقم"), kind: .met) },
            WPPartSample("unmet") { WPTag(language.text("A capital letter", "حرف كبير"), kind: .unmet) }
        ]
    }
}
#endif
