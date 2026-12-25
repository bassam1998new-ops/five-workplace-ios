import Testing
@testable import WPDesign

struct SwipeToneTests {
    @Test(arguments: WPSwipeAction.Tone.allCases)
    func theSystemsWhiteTextIsReadableOnEveryTone(tone: WPSwipeAction.Tone) {
        let white = WPColorValue(hex: 0xFFFFFF)
        #expect(tone.fill.opacity == 1)
        #expect(white.contrast(with: tone.fill) >= 4.5)
    }
}
