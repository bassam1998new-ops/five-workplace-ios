import Testing
import UIKit
@testable import WPDesign

struct ArabicFontTests {
    @Test
    func theArabicLettersAreInThePackageAndCanBeUsed() {
        #expect(WPArabicFont.isRegistered)
        #expect(!UIFont.fontNames(forFamilyName: WPArabicFont.family).isEmpty)
    }
}
