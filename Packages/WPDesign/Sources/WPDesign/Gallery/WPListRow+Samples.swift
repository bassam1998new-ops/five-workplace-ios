#if DEBUG
import SwiftUI

extension WPSamples {
    static func listRow(_ language: WPSampleLanguage) -> [WPPartSample] {
        let title = language.text("Plan the spring stand", "تجهيز جناح الربيع")
        let subtitle = language.text("Thursday, second floor", "الخميس، الدور الثاني")
        let long = language.text(
            "Collect every supplier quote for the spring stand before the budget meeting",
            "جمع كل عروض الموردين لجناح الربيع قبل اجتماع الميزانية"
        )
        let icon = WPRowIcon(systemImage: "calendar", tint: .lilac)
        let row = WPListRow(title, subtitle: subtitle, showsChevron: true, leading: { icon })
        let tappable = Button {} label: { row }.buttonStyle(WPPressStyle())
        return [
            WPPartSample("normal") { tappable },
            WPPartSample("pressed") { tappable.environment(\.wpShowsPressed, true) },
            WPPartSample("off") { tappable.disabled(true) },
            WPPartSample("plain") { WPListRow(title) },
            WPPartSample("value") {
                WPListRow(title, trailing: {
                    language.text("2:00", "٢:٠٠")
                        .wpText(.secondary)
                        .foregroundStyle(WPColor.mutedInk.color)
                })
            },
            WPPartSample("button") {
                WPListRow(title, subtitle: subtitle, leading: { icon }, trailing: {
                    WPButton(language.text("Join", "انضمام"), size: .small) {}
                })
            },
            WPPartSample("selected") {
                WPListRow(title, leading: { icon }, trailing: {
                    Image(systemName: "checkmark")
                        .wpText(.bodyStrong)
                        .foregroundStyle(WPColor.ink.color)
                        .accessibilityLabel(Text("Selected", bundle: .module))
                })
            },
            WPPartSample("loading", isMoving: true) {
                WPListRow(title, subtitle: subtitle, leading: { icon }, trailing: { ProgressView() })
            },
            WPPartSample("done") { WPListRow(title, subtitle: subtitle, isDone: true, leading: { icon }) },
            WPPartSample("long") {
                WPListRow(long, subtitle: long, showsChevron: true, leading: { icon }, trailing: {
                    WPButton(language.text("Accept", "قبول"), kind: .quiet, size: .small) {}
                })
            }
        ]
    }
}
#endif
