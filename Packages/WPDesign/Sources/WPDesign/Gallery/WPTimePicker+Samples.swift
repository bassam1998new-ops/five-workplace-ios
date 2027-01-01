#if DEBUG
import SwiftUI

extension WPSamples {
    static func timePicker(_ language: WPSampleLanguage) -> [WPPartSample] {
        let title = language.text("To", "إلى")
        let note = language.text("4 h", "٤ س")
        var calendar = Calendar(identifier: .gregorian)
        calendar.locale = language.locale
        return [
            WPPartSample("afternoon") {
                WPTimePicker(title, time: WPTime(hour: 13, minute: 0), note: note, cancel: {}, set: { _ in })
                    .environment(\.calendar, calendar)
            }
        ]
    }
}
#endif
