import Foundation
import Testing
@testable import WPDesign

struct StringsTests {
    @Test
    func partsSpeakArabic() throws {
        let path = try #require(Bundle.module.path(forResource: "ar", ofType: "lproj"))
        let arabic = try #require(Bundle(path: path))
        #expect(arabic.localizedString(forKey: "Close", value: nil, table: nil) == "إغلاق")
    }
}
