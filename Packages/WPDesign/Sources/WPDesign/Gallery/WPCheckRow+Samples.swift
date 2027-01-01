#if DEBUG
import SwiftUI

extension WPSamples {
    static func checkRow(_ language: WPSampleLanguage) -> [WPPartSample] {
        let title = language.text("Send me a copy", "أرسل لي نسخة")
        let long = language.text(
            "Also tell the people who follow this project when I am done",
            "أخبر أيضًا من يتابعون هذا المشروع عندما أنتهي"
        )
        return [
            WPPartSample("off") { ticked(title, isOn: false) },
            WPPartSample("on") { ticked(title, isOn: true) },
            WPPartSample("locked") { ticked(title, isOn: false, isLocked: true) },
            WPPartSample("long") { ticked(long, isOn: true) },
            WPPartSample("chosenMark") { WPSelectedMark() }
        ]
    }

    private static func ticked(_ title: Text, isOn: Bool, isLocked: Bool = false) -> some View {
        WPSampleState(isOn) { value in
            WPCheckRow(title, isOn: value, isLocked: isLocked)
        }
    }
}
#endif
