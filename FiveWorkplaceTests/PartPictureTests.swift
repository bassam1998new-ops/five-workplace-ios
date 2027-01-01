@testable import FiveWorkplace
import SnapshotTesting
import SwiftUI
import WPDesign
import XCTest

/// Compares every state of every part with its picture in `__Snapshots__`.
///
/// New pictures come only from the "record-pictures" workflow, on the same simulator as the checks.
@MainActor
final class PartPictureTests: XCTestCase {
    func testEnglishDay() {
        comparePictures(PictureLook(name: "en-day"))
    }

    func testEnglishNight() {
        comparePictures(PictureLook(name: "en-night", isNight: true))
    }

    func testArabicDay() {
        comparePictures(PictureLook(name: "ar-day", language: .arabic))
    }

    func testArabicNight() {
        comparePictures(PictureLook(name: "ar-night", language: .arabic, isNight: true))
    }

    func testEnglishLargestText() {
        comparePictures(PictureLook(name: "en-largest", usesLargestText: true))
    }

    func testArabicLargestText() {
        comparePictures(PictureLook(name: "ar-largest", language: .arabic, usesLargestText: true))
    }

    /// The bars of iOS 17 and 18, which the simulator of the checks no longer has.
    func testBarsBeforeLiquidGlass() {
        comparePictures(PictureLook(name: "en-material", bars: .material), of: [.iconButton])
    }

    func testBarsWithReducedTransparency() {
        comparePictures(PictureLook(name: "en-solid", bars: .solid), of: [.iconButton])
    }

    func testOpeningScreen() {
        let looks = [
            PictureLook(name: "en-day"),
            PictureLook(name: "ar-night", language: .arabic, isNight: true)
        ]
        for look in looks {
            let screen = UIHostingController(rootView: OpeningView().environment(\.locale, look.language.locale))
            assertSnapshot(
                of: screen,
                as: .image(on: .iPhone13Pro, precision: 0.995, perceptualPrecision: 0.98, traits: look.traits),
                named: look.name,
                testName: "openingScreen"
            )
        }
    }

    private func comparePictures(_ look: PictureLook, of parts: [WPPart] = WPPart.allCases) {
        for part in parts {
            for sample in part.samples(in: look.language) {
                let page = StillPage(PicturePage(sample: sample, look: look))
                assertSnapshot(
                    of: page.controller,
                    as: .image(
                        drawHierarchyInKeyWindow: true,
                        precision: 0.995,
                        perceptualPrecision: 0.98,
                        size: page.size,
                        traits: look.traits
                    ),
                    named: "\(sample.id)-\(look.name)",
                    testName: part.rawValue
                )
            }
        }
    }
}

private struct PictureLook {
    let name: String
    var language = WPSampleLanguage.english
    var isNight = false
    var usesLargestText = false
    var bars = WPBarLook.automatic

    /// System controls inside a part read these, SwiftUI reads the environment of `PicturePage`.
    @MainActor var traits: UITraitCollection {
        UITraitCollection { traits in
            traits.userInterfaceStyle = isNight ? .dark : .light
            traits.layoutDirection = language == .arabic ? .rightToLeft : .leftToRight
            traits.preferredContentSizeCategory = usesLargestText ? .accessibilityExtraExtraExtraLarge : .large
            traits.displayScale = 2
        }
    }
}

private struct PicturePage: View {
    let sample: WPPartSample
    let look: PictureLook

    var body: some View {
        sample.content
            .padding(WPSpace.large)
            .frame(width: 393, alignment: .leading)
            .fixedSize(horizontal: false, vertical: true)
            .background(WPColor.page.color)
            .environment(\.locale, look.language.locale)
            .environment(\.layoutDirection, look.language.direction)
            .environment(\.dynamicTypeSize, look.usesLargestText ? .accessibility5 : .large)
            .environment(\.wpBarLook, look.bars)
            .environment(\.colorScheme, look.isNight ? .dark : .light)
    }
}

/// A page whose clock stands still, so a spinner shows the same moment in every picture.
///
/// The page is a child because a picture starts at the drawn view and ignores a stopped clock above it.
@MainActor
private struct StillPage {
    let controller = UIViewController()
    let size: CGSize

    init(_ content: PicturePage) {
        let page = UIHostingController(rootView: content)
        page.safeAreaRegions = []
        size = page.sizeThatFits(in: .zero)
        page.view.layer.speed = 0
        page.view.frame = controller.view.bounds
        page.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        controller.addChild(page)
        controller.view.addSubview(page.view)
        page.didMove(toParent: controller)
    }
}
