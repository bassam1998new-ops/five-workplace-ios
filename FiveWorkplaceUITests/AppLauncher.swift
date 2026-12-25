import XCTest

enum AppLanguage: String {
    case english = "en"
    case arabic = "ar"
}

@MainActor
extension XCUIApplication {
    /// Opens the app in a language and, when asked, straight on the parts screen of one part.
    static func launched(in language: AppLanguage, part: String? = nil) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = [
            "-AppleLanguages", "(\(language.rawValue))",
            "-AppleLocale", language == .arabic ? "ar_EG" : "en_US"
        ]
        if let part {
            app.launchArguments += ["-WPParts", part]
        }
        app.launch()
        return app
    }

    /// One state on the parts screen.
    func sample(_ id: String) -> XCUIElement {
        descendants(matching: .any)["sample.\(id)"].firstMatch
    }
}
