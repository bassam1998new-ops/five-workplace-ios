#if DEBUG
import SwiftUI

extension WPSamples {
    static func menu(_ language: WPSampleLanguage) -> [WPPartSample] {
        let title = language.text("Options", "خيارات")
        let long = language.text(
            "Choose who can see the plans for the spring stand",
            "اختر من يمكنه رؤية خطط جناح الربيع"
        )
        let items = [
            WPMenuItem(id: "copy", title: language.text("Copy", "نسخ"), systemImage: "doc.on.doc") {},
            WPMenuItem(id: "pin", title: language.text("Pin", "تثبيت")) {},
            WPMenuItem(id: "move", title: language.text("Move", "نقل"), systemImage: "folder", isOff: true) {},
            WPMenuItem(
                id: "delete",
                title: language.text("Delete", "حذف"),
                systemImage: "trash",
                role: .destructive
            ) {}
        ]
        let menu = WPMenu(items) { WPMenuSampleLabel(title: title) }
        return [
            WPPartSample("normal") { menu },
            WPPartSample("pressed") { menu.environment(\.wpShowsPressed, true) },
            WPPartSample("off") { menu.disabled(true) },
            WPPartSample("selected") {
                WPSampleState("day") { choice in
                    WPMenu(WPSamples.choices(language, choice: choice)) { WPMenuSampleLabel(title: title) }
                }
            },
            WPPartSample("longPress") {
                WPListRow(language.text("Hold this row", "اضغط مطولا على هذا الصف"))
                    .wpContextMenu(items)
            },
            WPPartSample("long") { WPMenu(items) { WPMenuSampleLabel(title: long) } }
        ]
    }

    private static func choices(_ language: WPSampleLanguage, choice: Binding<String>) -> [WPMenuItem] {
        let names = [
            ("day", language.text("Day", "يوم")),
            ("week", language.text("Week", "أسبوع"))
        ]
        return names.map { id, name in
            WPMenuItem(id: id, title: name, isSelected: choice.wrappedValue == id) {
                choice.wrappedValue = id
            }
        }
    }
}

private struct WPMenuSampleLabel: View {
    let title: Text

    var body: some View {
        HStack(spacing: WPSpace.small) {
            title.multilineTextAlignment(.leading)
            Image(systemName: "chevron.down").accessibilityHidden(true)
        }
        .wpText(.bodyStrong)
        .foregroundStyle(WPColor.ink.color)
        .padding(.horizontal, WPSpace.large)
        .padding(.vertical, WPSpace.small)
        .frame(minHeight: WPSize.touch)
        .background(WPColor.quiet.color, in: .rect(cornerRadius: WPSize.touch / 2, style: .continuous))
    }
}
#endif
