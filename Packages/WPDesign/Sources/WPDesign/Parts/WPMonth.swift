import Foundation

/// The days of one month, laid out in weeks the way the person's calendar starts them.
struct WPMonth: Equatable {
    let first: Date
    let calendar: Calendar

    init(containing date: Date, calendar: Calendar) {
        self.calendar = calendar
        first = calendar.dateInterval(of: .month, for: date)?.start ?? calendar.startOfDay(for: date)
    }

    /// Empty places before the first day.
    var blanks: Int {
        let weekday = calendar.component(.weekday, from: first)
        return (weekday - calendar.firstWeekday + 7) % 7
    }

    var days: [Date] {
        let count = calendar.range(of: .day, in: .month, for: first)?.count ?? 0
        return (0 ..< count).compactMap { calendar.date(byAdding: .day, value: $0, to: first) }
    }

    /// One short word for each column, in the order of the week.
    var weekdays: [String] {
        let words = calendar.veryShortStandaloneWeekdaySymbols
        let start = calendar.firstWeekday - 1
        return Array(words[start...] + words[..<start])
    }

    func moved(by months: Int) -> WPMonth {
        WPMonth(containing: calendar.date(byAdding: .month, value: months, to: first) ?? first, calendar: calendar)
    }
}
