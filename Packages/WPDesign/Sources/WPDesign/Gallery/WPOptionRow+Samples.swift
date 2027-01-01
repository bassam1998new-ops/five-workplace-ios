#if DEBUG
import SwiftUI

extension WPSamples {
    static func optionRow(_ language: WPSampleLanguage) -> [WPPartSample] {
        let title = language.text("Chosen card", "البطاقة المختارة")
        let subtitle = language.text("One of two", "واحدة من اثنتين")
        let long = language.text(
            "A room for the whole company with a screen and a long table",
            "غرفة للشركة كلها بها شاشة وطاولة طويلة"
        )
        return [
            WPPartSample("chosen") {
                WPOptionRow(title, subtitle: subtitle, systemImage: "macwindow", tint: .lilac, isSelected: true) {}
            },
            WPPartSample("other") {
                WPOptionRow(title, subtitle: subtitle, systemImage: "map", tint: .mint, isSelected: false) {}
            },
            WPPartSample("long") {
                WPOptionRow(long, systemImage: "map", tint: .mint, isSelected: false) {}
            }
        ]
    }
}
#endif
