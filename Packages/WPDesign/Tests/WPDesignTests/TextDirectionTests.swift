import SwiftUI
import Testing
@testable import WPDesign

struct TextDirectionTests {
    @Test
    func theFirstLetterDecides() {
        #expect(WPTextDirection.of("مرحبا Zuzu") == .rightToLeft)
        #expect(WPTextDirection.of("Hello زوزو") == .leftToRight)
    }

    @Test
    func digitsSignsAndEmojiAreSkipped() {
        #expect(WPTextDirection.of("2:00 👍 مرحبا") == .rightToLeft)
        #expect(WPTextDirection.of("١٢ - ok") == .leftToRight)
    }

    @Test(arguments: ["", "123", "👍🎉", "؟!"])
    func aTextWithoutLettersHasNoDirectionOfItsOwn(text: String) {
        #expect(WPTextDirection.of(text) == nil)
    }
}
