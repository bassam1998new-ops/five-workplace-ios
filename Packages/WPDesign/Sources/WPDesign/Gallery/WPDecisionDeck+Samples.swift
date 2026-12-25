#if DEBUG
import SwiftUI

private struct WPSampleDecision: Identifiable {
    let id: Int
    let tint: WPTint
    let title: String
}

extension WPSamples {
    static func deck(_ language: WPSampleLanguage) -> [WPPartSample] {
        let decisions = [
            WPSampleDecision(
                id: 1,
                tint: .peach,
                title: language.string("The page text is ready", "نص الصفحة جاهز")
            ),
            WPSampleDecision(
                id: 2,
                tint: .lilac,
                title: language.string("Put the new menu live?", "هل ننشر القائمة الجديدة؟")
            ),
            WPSampleDecision(
                id: 3,
                tint: .sky,
                title: language.string("Zuzu asks for two days off", "زوزو تطلب يومي إجازة")
            ),
            WPSampleDecision(
                id: 4,
                tint: .mint,
                title: language.string("Book the big room?", "هل نحجز القاعة الكبيرة؟")
            )
        ]
        return [
            WPPartSample("several") { sampleDeck(language, decisions: decisions) },
            WPPartSample("lastCard") { sampleDeck(language, decisions: Array(decisions.suffix(1))) }
        ]
    }

    private static func sampleDeck(_ language: WPSampleLanguage, decisions: [WPSampleDecision]) -> some View {
        WPSampleState(decisions) { left in
            if left.wrappedValue.isEmpty {
                WPButton(language.text("Start again", "ابدأ من جديد"), kind: .quiet) {
                    left.wrappedValue = decisions
                }
            } else {
                let remove: (WPSampleDecision) -> Void = { decided in
                    left.wrappedValue.removeAll { $0.id == decided.id }
                }
                WPDecisionDeck(
                    left.wrappedValue,
                    yes: language.text("Yes", "نعم"),
                    later: language.text("Later", "لاحقًا"),
                    onYes: remove,
                    onLater: remove
                ) { decision in
                    WPSamples.sampleCard(language, tint: decision.tint, title: decision.title)
                }
            }
        }
    }
}
#endif
