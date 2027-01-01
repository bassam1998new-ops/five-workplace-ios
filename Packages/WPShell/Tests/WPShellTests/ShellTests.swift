import SwiftUI
import Testing
@testable import WPShell

struct ShellTests {
    @Test
    func theBarHasTheFivePlacesInOrder() {
        #expect(WPTab.allCases.map(\.rawValue) == ["now", "office", "chat", "work", "agents"])
    }

    @Test
    func aCallIsShownBeforeATimer() {
        let call = line(.call)
        let timer = line(.timer)
        #expect(WPLiveLine.shown(of: [timer, call])?.kind == .call)
        #expect(WPLiveLine.shown(of: [timer])?.kind == .timer)
        #expect(WPLiveLine.shown(of: [])?.kind == nil)
    }

    private func line(_ kind: WPLiveLine.Kind) -> WPLiveLine {
        let words = Text(verbatim: "")
        return WPLiveLine(kind: kind, title: words, detail: words, actionTitle: words) {}
    }
}
