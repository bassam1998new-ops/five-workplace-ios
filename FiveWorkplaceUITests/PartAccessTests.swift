import XCTest

/// Every control has a name for VoiceOver and is large enough for a finger.
@MainActor
final class PartAccessTests: XCTestCase {
    /// The parts with something to press, by their name in `WPPart`.
    private let partsWithControls = [
        "button", "iconButton", "segments", "listRow", "toggle", "decisionCard", "deck", "bubble",
        "sheetHeader", "menu", "toast", "empty", "problem"
    ]

    func testControlsAreNamedAndLargeEnough() throws {
        for part in partsWithControls {
            try XCTContext.runActivity(named: part) { _ in
                let app = XCUIApplication.launched(in: .english, part: part)
                let samples = app.descendants(matching: .any)
                    .matching(NSPredicate(format: "identifier BEGINSWITH 'sample.'"))
                XCTAssertTrue(samples.firstMatch.waitForExistence(timeout: 10), part)

                let buttons = samples.descendants(matching: .button).allElementsBoundByIndex
                // A switch holds a second, unnamed switch of the system's own size.
                let switches = samples.descendants(matching: .switch).allElementsBoundByIndex
                    .filter { !$0.label.isEmpty }
                XCTAssertFalse(buttons.isEmpty && switches.isEmpty, "\(part) shows no control")
                // A menu holds a second, unnamed button of the system's own inside the named one.
                let named = buttons.filter { !$0.label.isEmpty }.map { $0.frame.insetBy(dx: -1, dy: -1) }
                let ownButtons = buttons.filter { button in
                    !button.label.isEmpty || !named.contains { $0.contains(button.frame) }
                }
                for control in ownButtons + switches {
                    check(control, part: part)
                }
                try app.performAccessibilityAudit(for: [.sufficientElementDescription, .hitRegion])
            }
        }
    }

    func testASwipeTakesTheFrontCardOffTheDeck() {
        let deck = XCUIApplication.launched(in: .english, part: "deck").sample("several")
        let front = card("The page text is ready", in: deck)
        XCTAssertTrue(front.waitForExistence(timeout: 10))
        front.swipeRight()
        XCTAssertTrue(front.waitForNonExistence(timeout: 5))
        XCTAssertTrue(card("Put the new menu live?", in: deck).waitForExistence(timeout: 5))
    }

    func testTheWholeRowOfAToggleSwitchesItOnce() {
        let row = XCUIApplication.launched(in: .english, part: "toggle").sample("off").switches["Quiet hours"]
        XCTAssertTrue(row.waitForExistence(timeout: 10))
        XCTAssertEqual(row.value as? String, "0")
        let places = ["words": (0.1, 0.5), "above the switch": (0.93, 0.05), "switch": (0.93, 0.5)]
        for (place, at) in places {
            for value in ["1", "0"] {
                row.coordinate(withNormalizedOffset: CGVector(dx: at.0, dy: at.1)).tap()
                let hasValue = NSPredicate(format: "value == %@", value)
                let isSwitched = XCTNSPredicateExpectation(predicate: hasValue, object: row)
                XCTAssertEqual(XCTWaiter.wait(for: [isSwitched], timeout: 5), .completed, "\(place) to \(value)")
            }
        }
    }

    func testAToastGoesAwayByItself() {
        let app = XCUIApplication.launched(in: .english, part: "toast")
        let live = app.sample("live")
        XCTAssertTrue(live.waitForExistence(timeout: 10))
        live.buttons["Show toast"].tap()
        let words = live.staticTexts["Approved"]
        XCTAssertTrue(words.waitForExistence(timeout: 2))
        XCTAssertTrue(words.waitForNonExistence(timeout: 12))
    }

    /// The words of a decision card are one element, so its name holds more than the title.
    private func card(_ title: String, in deck: XCUIElement) -> XCUIElement {
        deck.staticTexts.matching(NSPredicate(format: "label CONTAINS %@", title)).firstMatch
    }

    private func check(_ control: XCUIElement, part: String) {
        let name = control.label
        // Half a point of room, because the frame comes back rounded to pixels.
        let smallest: CGFloat = 43.5
        XCTAssertFalse(name.isEmpty, "\(part) has a control without a name")
        XCTAssertGreaterThanOrEqual(control.frame.width, smallest, "\(part): \(name)")
        XCTAssertGreaterThanOrEqual(control.frame.height, smallest, "\(part): \(name)")
    }
}
