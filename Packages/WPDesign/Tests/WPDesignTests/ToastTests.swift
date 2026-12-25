import Foundation
import Testing
@testable import WPDesign

struct ToastTests {
    @Test
    func toastsAreTheSameOnlyByTheirId() {
        let id = UUID()
        #expect(WPToast("Saved", id: id) == WPToast("Sent", id: id, undo: {}))
        #expect(WPToast("Saved") != WPToast("Saved"))
    }

    @Test
    func voiceOverGetsMoreTime() {
        #expect(WPToast.lifetime(voiceOver: false) == .seconds(3.5))
        #expect(WPToast.lifetime(voiceOver: true) == .seconds(10))
    }
}
