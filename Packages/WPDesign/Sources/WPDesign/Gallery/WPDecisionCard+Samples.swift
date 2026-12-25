#if DEBUG
import SwiftUI

extension WPSamples {
    static func decisionCard(_ language: WPSampleLanguage) -> [WPPartSample] {
        let tints = WPTint.allCases.map { tint in
            WPPartSample(tint.rawValue) { sampleCard(language, tint: tint) }
        }
        return tints + [
            WPPartSample("oneButton") { sampleCard(language, tint: .mint, hasQuiet: false) },
            WPPartSample("noDetail") { sampleCard(language, tint: .sky, hasDetail: false) },
            WPPartSample("long") {
                sampleCard(
                    language,
                    tint: .butter,
                    title: language.string(
                        "The new welcome page for people who join next month is ready for you",
                        "صفحة الترحيب الجديدة للمنضمين الشهر القادم جاهزة لمراجعتك"
                    )
                )
            }
        ]
    }

    static func sampleCard(
        _ language: WPSampleLanguage,
        tint: WPTint,
        title: String? = nil,
        hasQuiet: Bool = true,
        hasDetail: Bool = true
    ) -> some View {
        let quiet = WPDecisionAction(language.text("Read", "قراءة")) {}
        return WPDecisionCard(
            tint: tint,
            who: language.text("Pip", "بيبو"),
            title: Text(verbatim: title ?? language.string("The page text is ready", "نص الصفحة جاهز")),
            detail: hasDetail ? language.text("English and Arabic", "بالعربية والإنجليزية") : nil,
            quiet: hasQuiet ? quiet : nil,
            main: WPDecisionAction(language.text("Approve", "موافقة")) {}
        ) {
            Image(systemName: "doc.text.image")
                .resizable()
                .scaledToFit()
        }
    }
}
#endif
