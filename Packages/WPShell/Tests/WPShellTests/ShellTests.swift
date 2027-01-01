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
        WPLiveLine(kind: kind, title: Text(verbatim: ""), detail: Text(verbatim: ""), actionTitle: Text(verbatim: "")) {}
    }
}
