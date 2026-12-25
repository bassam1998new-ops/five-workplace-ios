import XCTest

@MainActor
final class OpeningTests: XCTestCase {
    func testOpensInEnglish() {
        expectName(["The Five", "Workplace"], in: .english)
    }

    func testOpensInArabic() {
        expectName(["ذا فايف", "وركبليس"], in: .arabic)
    }

    func testArabicRunsRightToLeft() {
        let days = XCUIApplication.launched(in: .arabic, part: "segments").sample("three")
        XCTAssertTrue(days.waitForExistence(timeout: 10))
        XCTAssertGreaterThan(days.buttons["يوم"].frame.minX, days.buttons["شهر"].frame.minX)
    }

    func testEnglishRunsLeftToRight() {
        let days = XCUIApplication.launched(in: .english, part: "segments").sample("three")
        XCTAssertTrue(days.waitForExistence(timeout: 10))
        XCTAssertLessThan(days.buttons["Day"].frame.minX, days.buttons["Month"].frame.minX)
    }

    private func expectName(_ words: [String], in language: AppLanguage) {
        let app = XCUIApplication.launched(in: language)
        let opening = app.descendants(matching: .any)["opening"].firstMatch
        XCTAssertTrue(opening.waitForExistence(timeout: 10))
        for word in words {
            XCTAssertTrue(opening.label.contains(word), "\(opening.label) does not say \(word)")
        }
    }
}
