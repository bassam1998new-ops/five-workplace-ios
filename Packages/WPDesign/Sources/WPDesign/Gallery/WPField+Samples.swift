#if DEBUG
import SwiftUI

extension WPSamples {
    static func field(_ language: WPSampleLanguage) -> [WPPartSample] {
        let label = language.text("Company name", "اسم الشركة")
        let value = language.string("Marlow Studio", "استوديو مارلو")
        let long = language.string(
            "We work Sunday to Thursday. Tell your lead when you are away.",
            "نعمل من الأحد إلى الخميس. أخبر مديرك عندما تغيب."
        )
        let wrong = language.text("Write a name", "اكتب اسمًا")
        let team = language.text("Design", "التصميم")
        return [
            WPPartSample("normal") { written(label, value) },
            WPPartSample("wrong") { written(label, "", error: wrong) },
            WPPartSample("off") { written(label, value).disabled(true) },
            WPPartSample("long") { written(label, long, kind: .long) },
            WPPartSample("secret") { written(label, value, kind: .secret) },
            WPPartSample("onCard") {
                written(label, value, isOnCard: true)
                    .padding(WPSpace.large)
                    .background(WPColor.card.color)
            },
            WPPartSample("choose") {
                WPSelectField(label, value: team, items: [WPMenuItem(id: "team", title: team) {}])
            }
        ]
    }

    private static func written(
        _ label: Text,
        _ value: String,
        kind: WPField.Kind = .line,
        error: Text? = nil,
        isOnCard: Bool = false
    ) -> some View {
        WPSampleState(value) { text in
            WPField(label, text: text, kind: kind, error: error, isOnCard: isOnCard)
        }
    }
}
#endif
