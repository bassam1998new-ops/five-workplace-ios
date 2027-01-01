#if DEBUG
import SwiftUI

extension WPSamples {
    static func dayPicker(_ language: WPSampleLanguage) -> [WPPartSample] {
        let title = language.text("Access ends on", "ينتهي الوصول يوم")
        // 20 November 2026 at noon, so the pictures never change with the clock.
        let today = Date(timeIntervalSince1970: 1_795_176_000)
        return [
            WPPartSample("empty") { days(title, today: today, chosen: nil, language: language) },
            WPPartSample("chosen") {
                days(title, today: today, chosen: today.addingTimeInterval(6 * 86400), language: language)
            }
        ]
    }

    private static func days(
        _ title: Text,
        today: Date,
        chosen: Date?,
        language: WPSampleLanguage
    ) -> some View {
        var calendar = Calendar(identifier: .gregorian)
        calendar.locale = language.locale
        calendar.timeZone = .gmt
        calendar.firstWeekday = 1
        return WPDayPicker(title, chosen: chosen, today: today, earliest: today, cancel: {}, set: { _ in })
            .environment(\.calendar, calendar)
    }
}
#endif
