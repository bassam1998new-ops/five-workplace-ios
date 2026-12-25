import Testing
@testable import WPDesign

struct RingStateTests {
    @Test(arguments: [
        (-0.5, 0.0),
        (0.0, 0.0),
        (0.64, 0.64),
        (1.0, 1.0),
        (1.5, 1.0),
        (Double.infinity, 1.0),
        (-Double.infinity, 0.0),
        (Double.nan, 0.0)
    ])
    func progressStaysBetweenNoneAndAll(value: Double, expected: Double) {
        #expect(WPRingState.progress(value).fraction == expected)
    }

    @Test
    func needsYouDrawsTheWholeRing() {
        #expect(WPRingState.needsYou.fraction == 1)
    }
}
