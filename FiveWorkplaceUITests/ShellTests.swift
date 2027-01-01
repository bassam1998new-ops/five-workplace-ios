import XCTest

final class ShellTests: XCTestCase {
    @MainActor
    func testEveryPlaceOpensAndIsKept() {
        let places = ["Now", "Office", "Chat", "Work", "Agents"]
        let app = launch(language: "en", locale: "en_US")
        for place in places {
            app.buttons[place].firstMatch.tap()
            XCTAssertTrue(app.navigationBars[place].waitForExistence(timeout: 5), place)
        }
        XCTAssertTrue(app.buttons["Dina"].exists)

        // The app opens again where the person left it.
        app.terminate()
        app.launch()
        XCTAssertTrue(app.navigationBars["Agents"].waitForExistence(timeout: 5))
    }

    @MainActor
    func testTheBarSpeaksArabic() {
        let app = launch(language: "ar", locale: "ar_EG")
        XCTAssertTrue(app.buttons["الآن"].firstMatch.waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["المساعدون"].exists)
    }

    @MainActor
    private func launch(language: String, locale: String) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["-WPShell", "YES", "-AppleLanguages", "(\(language))", "-AppleLocale", locale]
        app.launch()
        return app
    }
}
