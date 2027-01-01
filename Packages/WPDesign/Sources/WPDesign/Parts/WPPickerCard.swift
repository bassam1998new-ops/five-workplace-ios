import SwiftUI

/// The card every picker sits in: what is being chosen, the choice itself, then Cancel and Set.
struct WPPickerCard<Content: View>: View {
    let title: Text
    let subtitle: Text?
    let canSet: Bool
    let cancel: () -> Void
    let set: () -> Void
    @ViewBuilder let content: Content
    @Environment(\.dynamicTypeSize) private var textSize

    var body: some View {
        VStack(alignment: .leading, spacing: WPSpace.medium) {
            VStack(alignment: .leading, spacing: WPSpace.tiny) {
                title
                    .wpText(.bodyStrong)
                    .foregroundStyle(WPColor.ink.color)
                    .accessibilityAddTraits(.isHeader)
                if let subtitle {
                    subtitle
                        .wpText(.secondary)
                        .foregroundStyle(WPColor.mutedInk.color)
                }
            }
            .padding(.horizontal, WPSpace.small)
            content
            let buttons = textSize.isAccessibilitySize
                ? AnyLayout(VStackLayout(spacing: WPSpace.small))
                : AnyLayout(HStackLayout(spacing: WPSpace.small))
            buttons {
                WPButton(Text("Cancel", bundle: .module), kind: .quiet, fillsWidth: true, action: cancel)
                WPButton(Text("Set", bundle: .module), fillsWidth: true, action: set)
                    .disabled(!canSet)
            }
        }
        .padding(.horizontal, WPSpace.large)
        .padding(.vertical, WPSpace.page)
        .background(WPColor.page.color, in: .rect(cornerRadius: WPCorner.card, style: .continuous))
    }
}
