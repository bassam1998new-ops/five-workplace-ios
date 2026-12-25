@testable import FiveWorkplace
import Foundation
import Testing
import UIKit
import WPDesign

struct AppSetupTests {
    @Test
    func theAppSpeaksEnglishAndArabic() {
        #expect(Set(Bundle.main.localizations).isSuperset(of: ["en", "ar"]))
    }

    /// The launch screen cannot read the named values, so its colour is a copy that has to stay equal.
    @Test(arguments: [UIUserInterfaceStyle.light, .dark])
    @MainActor
    func theLaunchScreenHasThePageColour(style: UIUserInterfaceStyle) throws {
        let traits = UITraitCollection(userInterfaceStyle: style)
        let launch = try #require(UIColor(named: "LaunchBackground")?.resolvedColor(with: traits))
        let page = WPColor.page.uiColor.resolvedColor(with: traits)
        #expect(parts(of: launch) == parts(of: page))
    }

    @Test
    func thePartsScreenOpensOnlyWhenAskedFor() throws {
        let defaults = try #require(UserDefaults(suiteName: "PartsRequestTests"))
        defer { defaults.removePersistentDomain(forName: "PartsRequestTests") }
        #expect(PartsRequest(defaults: defaults) == nil)

        defaults.set("all", forKey: "WPParts")
        let all = try #require(PartsRequest(defaults: defaults))
        #expect(all.part == nil)

        defaults.set("button", forKey: "WPParts")
        #expect(PartsRequest(defaults: defaults)?.part == .button)
    }

    private func parts(of color: UIColor) -> [Int] {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        color.getRed(&red, green: &green, blue: &blue, alpha: &alpha)
        return [red, green, blue, alpha].map { Int(($0 * 255).rounded()) }
    }
}
