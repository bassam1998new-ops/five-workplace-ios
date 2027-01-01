import SwiftUI

/// A labelled place to write in. What is wrong is said in red under it.
/// Its box is white on a page or a sheet, and the page colour when it lies on a card.
public struct WPField: View {
    public enum Kind: Sendable {
        case line
        /// Grows with what is written.
        case long
        case secret
    }

    @Environment(\.isEnabled) private var isEnabled
    @FocusState private var isFocused: Bool

    private let label: Text
    @Binding private var text: String
    private let kind: Kind
    private let error: Text?
    private let isOnCard: Bool

    public init(
        _ label: Text,
        text: Binding<String>,
        kind: Kind = .line,
        error: Text? = nil,
        isOnCard: Bool = false
    ) {
        self.isOnCard = isOnCard
        self.label = label
        _text = text
        self.kind = kind
        self.error = error
    }

    public var body: some View {
        WPFieldFrame(label: label, error: error, border: border, isOnCard: isOnCard) {
            input
                .focused($isFocused)
                .wpText(.body)
                .foregroundStyle(WPColor.ink.color)
                .accessibilityLabel(label)
                .accessibilityHint(error ?? Text(verbatim: ""))
        }
        .opacity(isEnabled ? 1 : WPOpacity.off)
    }

    @ViewBuilder
    private var input: some View {
        switch kind {
        case .line:
            TextField(text: $text) { EmptyView() }
        case .long:
            TextField(text: $text, axis: .vertical) { EmptyView() }
                .lineLimit(3 ... 8)
        case .secret:
            SecureField(text: $text) { EmptyView() }
        }
    }

    private var border: WPColor? {
        if error != nil { return .danger }
        return isFocused ? .positive : nil
    }
}

/// A field that opens a list of choices instead of the keyboard.
public struct WPSelectField: View {
    private let label: Text
    private let value: Text
    private let items: [WPMenuItem]
    private let error: Text?
    private let isOnCard: Bool

    public init(_ label: Text, value: Text, items: [WPMenuItem], error: Text? = nil, isOnCard: Bool = false) {
        self.isOnCard = isOnCard
        self.label = label
        self.value = value
        self.items = items
        self.error = error
    }

    public var body: some View {
        WPMenu(items) {
            WPFieldFrame(
                label: label,
                error: error,
                border: error == nil ? nil : .danger,
                isOnCard: isOnCard
            ) {
                HStack(spacing: WPSpace.small) {
                    value
                        .wpText(.body)
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Image(systemName: "chevron.down")
                        .wpText(.secondaryStrong)
                        .accessibilityHidden(true)
                }
                .foregroundStyle(WPColor.ink.color)
            }
        }
        .accessibilityLabel(label)
        .accessibilityValue(value)
    }
}

/// The label, the box and the error that every field has.
private struct WPFieldFrame<Content: View>: View {
    let label: Text
    let error: Text?
    let border: WPColor?
    let isOnCard: Bool
    @ViewBuilder let content: Content

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: WPCorner.field, style: .continuous)
        VStack(alignment: .leading, spacing: WPSpace.small) {
            label
                .wpText(.secondaryStrong)
                .foregroundStyle(WPColor.ink.color)
                .padding(.leading, WPSpace.tiny)
                .accessibilityHidden(true)
            content
                .padding(.horizontal, WPSpace.large)
                .padding(.vertical, WPSpace.medium)
                .frame(minHeight: WPSize.field)
                .background(isOnCard ? WPColor.page.color : WPColor.card.color, in: shape)
                .overlay {
                    if let border {
                        shape.strokeBorder(border.color, lineWidth: WPSize.focus)
                    }
                }
            if let error {
                error
                    .wpText(.secondaryStrong)
                    .foregroundStyle(WPColor.dangerInk.color)
                    .padding(.leading, WPSpace.tiny)
            }
        }
        .multilineTextAlignment(.leading)
        .fixedSize(horizontal: false, vertical: true)
    }
}
