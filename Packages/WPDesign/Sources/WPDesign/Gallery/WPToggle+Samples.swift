#if DEBUG
import SwiftUI

extension WPSamples {
    static func toggle(_ language: WPSampleLanguage) -> [WPPartSample] {
        let title = language.text("Quiet hours", "ساعات الهدوء")
        let long = language.text(
            "Tell me when somebody knocks while I am focusing on my work",
            "أخبرني عندما يطرق أحدهم الباب وأنا منشغل بالتركيز على عملي"
        )
        return [
            WPPartSample("on") { switched(title, isOn: true) },
            WPPartSample("off") { switched(title, isOn: false) },
            WPPartSample("disabledOn") { switched(title, isOn: true).disabled(true) },
            WPPartSample("disabledOff") { switched(title, isOn: false).disabled(true) },
            WPPartSample("long") { switched(long, isOn: true) }
        ]
    }

    private static func switched(_ title: Text, isOn: Bool) -> some View {
        WPSampleState(isOn) { value in
            WPToggle(title, isOn: value)
        }
    }
}
#endif
