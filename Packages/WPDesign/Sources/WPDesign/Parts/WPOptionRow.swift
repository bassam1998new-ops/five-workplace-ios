import SwiftUI

/// One of a few bigger choices: an icon, two lines and a round mark. The chosen one is lilac.
///
/// A page stacks them in one rounded group.
public struct WPOptionRow: View {
    private let title: Text
    private let subtitle: Text?
    private let systemImage: String
    private let tint: WPTint
    private let isSelected: Bool
    private let action: () -> Void

    public init(
        _ title: Text,
        subtitle: Text? = nil,
        systemImage: String,
        tint: WPTint,
        isSelected: Bool,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.subtitle = subtitle
        self.systemImage = systemImage
        self.tint = tint
        self.isSelected = isSelected
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: WPSpace.medium) {
                WPRowIcon(systemImage: systemImage, tint: tint)
                texts.frame(maxWidth: .infinity, alignment: .leading)
                mark
            }
            .padding(.horizontal, WPSpace.large)
            .padding(.vertical, WPSpace.medium)
            .frame(minHeight: WPSize.optionRow)
            .background(isSelected ? WPColor.lilac.color : WPColor.card.color)
            .contentShape(.rect)
        }
        .buttonStyle(WPPressStyle())
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private var texts: some View {
        VStack(alignment: .leading, spacing: WPSpace.tiny) {
            title
                .wpText(.secondaryStrong)
                .foregroundStyle(isSelected ? WPColor.onTint.color : WPColor.ink.color)
            if let subtitle {
                subtitle
                    .wpText(.caption)
                    .foregroundStyle(isSelected ? WPColor.onTint.color : WPColor.mutedInk.color)
            }
        }
        .multilineTextAlignment(.leading)
        .fixedSize(horizontal: false, vertical: true)
    }

    private var mark: some View {
        let ink = isSelected ? WPColor.onTint.color : WPColor.mutedInk.color
        return Circle()
            .strokeBorder(ink, lineWidth: isSelected ? WPSize.chosenMark : WPSize.mark)
            .frame(width: WPSize.radio, height: WPSize.radio)
            .accessibilityHidden(true)
    }
}
