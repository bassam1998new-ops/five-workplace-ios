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
    func aToastWithUndoStaysLonger() {
        #expect(WPToast("Saved").lifetime(voiceOver: false) == .seconds(3.5))
        #expect(WPToast("Saved", undo: {}).lifetime(voiceOver: false) == .seconds(6))
    }

    @Test
    func voiceOverGetsTheLongestTime() {
        #expect(WPToast("Saved").lifetime(voiceOver: true) == .seconds(10))
        #expect(WPToast("Saved", undo: {}).lifetime(voiceOver: true) == .seconds(10))
    }
}
