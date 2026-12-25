import Testing
@testable import WPDesign

@MainActor
struct SamplesTests {
    @Test(arguments: WPPart.allCases, WPSampleLanguage.allCases)
    func everyPartShowsItsStatesUnderDifferentNames(part: WPPart, language: WPSampleLanguage) {
        let names = part.samples(in: language).map(\.id)
        #expect(!names.isEmpty)
        #expect(Set(names).count == names.count)
    }
}
