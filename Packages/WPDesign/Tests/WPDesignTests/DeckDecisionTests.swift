import SwiftUI
import Testing
@testable import WPDesign

struct DeckDecisionTests {
    @Test
    func pastTheDistanceForwardIsYesAndBackwardIsLater() {
        #expect(decision(x: 106) == .yes)
        #expect(decision(x: -106) == .later)
    }

    @Test
    func arabicForwardIsToTheLeft() {
        #expect(decision(x: -106, direction: .rightToLeft) == .yes)
        #expect(decision(x: 106, direction: .rightToLeft) == .later)
        #expect(decision(x: -40, aimed: -300, direction: .rightToLeft) == .yes)
    }

    @Test
    func aFastFlickDecidesBeforeTheDistance() {
        #expect(decision(x: 40, aimed: 300) == .yes)
        #expect(decision(x: -40, aimed: -300) == .later)
    }

    @Test
    func smallMovesStay() {
        #expect(decision(x: 105) == .stay)
        #expect(decision(x: 60, aimed: 120) == .stay)
        #expect(decision(x: 10, aimed: 400) == .stay)
    }

    @Test
    func aFlickBackTowardTheStartStays() {
        #expect(decision(x: 60, aimed: -300) == .stay)
    }

    @Test
    func mostlyVerticalMovesStay() {
        #expect(decision(x: 120, y: 200) == .stay)
        #expect(decision(x: 40, y: -90, aimed: 400) == .stay)
        #expect(!WPDeckDecision.isSideways(CGSize(width: 20, height: 20)))
    }

    @Test
    func theCardLeavesOnTheSideTheFingerWent() {
        #expect(WPDeckDecision.yes.screenSide(.leftToRight) == 1)
        #expect(WPDeckDecision.yes.screenSide(.rightToLeft) == -1)
        #expect(WPDeckDecision.later.screenSide(.leftToRight) == -1)
        #expect(WPDeckDecision.later.screenSide(.rightToLeft) == 1)
        #expect(WPDeckDecision.stay.screenSide(.leftToRight) == 0)
    }

    private func decision(
        x: CGFloat,
        y: CGFloat = 0,
        aimed: CGFloat? = nil,
        direction: LayoutDirection = .leftToRight
    ) -> WPDeckDecision {
        WPDeckDecision(
            translation: CGSize(width: x, height: y),
            predicted: CGSize(width: aimed ?? x, height: y),
            direction: direction
        )
    }
}
