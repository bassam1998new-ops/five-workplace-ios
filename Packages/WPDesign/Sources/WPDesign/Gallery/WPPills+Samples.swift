#if DEBUG
import SwiftUI

extension WPSamples {
    static func pills(_ language: WPSampleLanguage) -> [WPPartSample] {
        let label = language.text("Day", "اليوم")
        let options = [
            WPSegment(value: 0, title: language.text("Today", "اليوم")),
            WPSegment(value: 1, title: language.text("Tomorrow", "غدًا")),
            WPSegment(value: 2, title: language.text("Pick a day", "اختر يومًا"))
        ]
        return [
            WPPartSample("first") { chosen(label, options: options, value: 0) },
            WPPartSample("second") { chosen(label, options: options, value: 1) },
            WPPartSample("off") { chosen(label, options: options, value: 0).disabled(true) }
        ]
    }

    private static func chosen(_ label: Text, options: [WPSegment<Int>], value: Int) -> some View {
        WPSampleState(value) { selection in
            WPSegments(label, options: options, selection: selection, style: .pills)
        }
    }
}
#endif
