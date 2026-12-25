import Testing
@testable import WPDesign

struct BarFillTests {
    @Test
    func glassOnlyWhereThePhoneHasIt() {
        #expect(WPBarFill(look: .automatic, reduceTransparency: false, hasGlass: true) == .glass)
        #expect(WPBarFill(look: .automatic, reduceTransparency: false, hasGlass: false) == .material)
    }

    @Test
    func olderLookCanBeAskedForOnANewPhone() {
        #expect(WPBarFill(look: .material, reduceTransparency: false, hasGlass: true) == .material)
    }

    @Test(arguments: WPBarLook.allCases)
    func reduceTransparencyAlwaysWins(look: WPBarLook) {
        #expect(WPBarFill(look: look, reduceTransparency: true, hasGlass: true) == .solid)
    }
}
