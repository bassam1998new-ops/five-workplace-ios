import SwiftUI

/// Asks once before something is removed. The page shows it in a sheet.
public struct WPConfirm: View {
    @Environment(\.dynamicTypeSize) private var textSize

    private let title: Text
    private let message: Text
    private let keepTitle: Text
    private let removeTitle: Text
    private let keep: () -> Void
    private let remove: () -> Void

    public init(
        _ title: Text,
        message: Text,
        keepTitle: Text,
        removeTitle: Text,
        keep: @escaping () -> Void,
        remove: @escaping () -> Void
    ) {
        self.title = title
        self.message = message
        self.keepTitle = keepTitle
        self.removeTitle = removeTitle
        self.keep = keep
        self.remove = remove
    }

    public var body: some View {
        let buttons = textSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(spacing: WPSpace.small))
            : AnyLayout(HStackLayout(spacing: WPSpace.small))
        VStack(alignment: .leading, spacing: WPSpace.large) {
            title
                .wpText(.sectionTitle)
                .foregroundStyle(WPColor.ink.color)
                .accessibilityAddTraits(.isHeader)
            message
                .wpText(.secondary)
                .foregroundStyle(WPColor.mutedInk.color)
            buttons {
                WPButton(keepTitle, kind: .quiet, fillsWidth: true, action: keep)
                WPButton(removeTitle, kind: .danger, fillsWidth: true, action: remove)
            }
        }
        .multilineTextAlignment(.leading)
        .fixedSize(horizontal: false, vertical: true)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, WPSpace.page)
    }
}
