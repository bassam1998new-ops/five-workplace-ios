import CoreText
import Foundation

/// Alexandria, the design's letters for Arabic. The file holds only Arabic letters, so any other letter
/// in an Arabic page falls back to the phone's own font, as in the design.
enum WPArabicFont {
    static let family = "Alexandria"

    /// A package font is not listed in the app's Info.plist, so it is registered before its first use.
    static let isRegistered: Bool = {
        guard let file = Bundle.module.url(forResource: "Alexandria-Arabic", withExtension: "ttf") else { return false }
        return CTFontManagerRegisterFontsForURL(file as CFURL, .process, nil)
    }()
}
