#if DEBUG
import SwiftUI

extension WPSamples {
    static func segments(_ language: WPSampleLanguage) -> [WPPartSample] {
        let two = [
            language.text("English", "الإنجليزية"),
            language.text("Arabic", "العربية")
        ]
        let three = [
            language.text("Day", "يوم"),
            language.text("Week", "أسبوع"),
            language.text("Month", "شهر")
        ]
        let long = [
            language.text("Everything that waits for me", "كل ما ينتظر ردي"),
            language.text("Finished", "المنتهية")
        ]
        return [
            WPPartSample("two") { segmented(language, two) },
            WPPartSample("three") { segmented(language, three) },
            WPPartSample("lastChosen") { segmented(language, three, chosen: 2) },
            WPPartSample("pressed") { segmented(language, three).environment(\.wpShowsPressed, true) },
            WPPartSample("off") { segmented(language, three).disabled(true) },
            WPPartSample("long") { segmented(language, long) }
        ]
    }

    private static func segmented(
        _ language: WPSampleLanguage,
        _ titles: [Text],
        chosen: Int = 0
    ) -> some View {
        let options = titles.enumerated().map { WPSegment(value: $0.offset, title: $0.element) }
        let label = language.text("View", "العرض")
        return WPSampleState(chosen) { selection in
            WPSegments(label, options: options, selection: selection)
        }
    }
}
#endif
