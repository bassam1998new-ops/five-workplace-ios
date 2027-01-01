import Foundation
import Testing
@testable import WPDesign

struct PickerTests {
    private var calendar: Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = .gmt
        calendar.firstWeekday = 1
        return calendar
    }

    /// 20 November 2026 at noon.
    private let day = Date(timeIntervalSince1970: 1_795_176_000)

    @Test
    func aMonthStartsInItsOwnColumn() {
        let month = WPMonth(containing: day, calendar: calendar)
        #expect(month.days.count == 30)
        // 1 November 2026 is a Sunday.
        #expect(month.blanks == 0)
        #expect(month.moved(by: 1).blanks == 2)
        #expect(month.moved(by: 1).days.count == 31)
        #expect(month.moved(by: -1).moved(by: 1) == month)
    }

    @Test
    func theWeekStartsWhereThePersonsCalendarSays() {
        var monday = calendar
        monday.firstWeekday = 2
        let month = WPMonth(containing: day, calendar: monday)
        #expect(month.blanks == 6)
        #expect(month.weekdays.count == 7)
        #expect(month.weekdays.last == monday.veryShortStandaloneWeekdaySymbols.first)
    }

    @Test(arguments: [(0, 12, false), (9, 9, false), (12, 12, true), (23, 11, true)])
    func theClockShowsTwelveHours(hour: Int, shown: Int, afternoon: Bool) {
        var time = WPTime(hour: hour, minute: 0)
        #expect(time.clockHour == shown)
        #expect(time.isAfternoon == afternoon)
        time.clockHour = shown
        #expect(time.hour == hour)
    }

    @Test
    func changingHalfOfTheDayKeepsTheHour() {
        var time = WPTime(hour: 13, minute: 5)
        time.isAfternoon = false
        #expect(time == WPTime(hour: 1, minute: 5))
    }
}
