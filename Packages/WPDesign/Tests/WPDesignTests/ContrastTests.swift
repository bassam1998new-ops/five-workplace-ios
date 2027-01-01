import Testing
@testable import WPDesign

struct ContrastTests {
    struct Pair: CustomTestStringConvertible {
        let text: WPColor
        let background: WPColor
        /// The solid colour under a see-through background.
        var base: WPColor?

        var testDescription: String {
            "\(text) on \(background)" + (base.map { " over \($0)" } ?? "")
        }
    }

    private static let pages: [WPColor] = [.page, .card]
    private static let tints = WPTint.allCases.map(\.fill)

    static let pairs: [Pair] =
        pages.flatMap { page in
            [WPColor.ink, .mutedInk, .dangerInk, .positive, .accent].map { Pair(text: $0, background: page) }
        }
        + pages.map { Pair(text: .ink, background: .quiet, base: $0) }
        + tints.map { Pair(text: .onTint, background: $0) }
        + tints.map { Pair(text: .onTint, background: .quietOnTint, base: $0) }
        + [
            Pair(text: .onMain, background: .main),
            Pair(text: .onDanger, background: .danger),
            Pair(text: .onToast, background: .toast),
            Pair(text: .tagInk, background: .toastAction, base: .toast),
            Pair(text: .onDangerSoft, background: .dangerSoft),
            Pair(text: .tagLateInk, background: .tagLate),
            Pair(text: .tagInk, background: .tagGood),
            Pair(text: .tagInk, background: .tagWaiting),
            Pair(text: .tagInk, background: .tagUnmet)
        ]

    @Test(arguments: pairs)
    func textIsReadableByDayAndNight(pair: Pair) {
        #expect(contrast(of: pair, value: \.day) >= 4.5)
        #expect(contrast(of: pair, value: \.night) >= 4.5)
    }

    @Test
    func contrastMatchesTheKnownEnds() {
        let black = WPColorValue(hex: 0x000000)
        let white = WPColorValue(hex: 0xFFFFFF)
        #expect(abs(black.contrast(with: white) - 21) < 0.001)
        #expect(abs(white.contrast(with: white) - 1) < 0.001)
    }

    @Test
    func seeThroughColourMixesWithItsBase() {
        let half = WPColorValue(hex: 0xFFFFFF, opacity: 0.5).over(WPColorValue(hex: 0x000000))
        #expect(abs(half.red - 0.5) < 0.001)
        #expect(half.opacity == 1)
    }

    private func contrast(of pair: Pair, value: (WPColor) -> WPColorValue) -> Double {
        let background = value(pair.background)
        let solid = pair.base.map { background.over(value($0)) } ?? background
        return value(pair.text).contrast(with: solid)
    }
}
