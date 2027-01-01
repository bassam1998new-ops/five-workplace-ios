#if DEBUG
import SwiftUI

extension WPSamples {
    static func codeBoxes(_ language: WPSampleLanguage) -> [WPPartSample] {
        let label = language.text("Code from your email", "الرمز من بريدك")
        return [
            WPPartSample("empty") { boxes(label, "") },
            WPPartSample("some") { boxes(label, "41") },
            WPPartSample("full") { boxes(label, "418027") }
        ]
    }

    private static func boxes(_ label: Text, _ value: String) -> some View {
        WPSampleState(value) { code in
            WPCodeBoxes(label, code: code)
        }
    }
}
#endif
