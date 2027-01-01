import SwiftUI

/// The app's button: main, quiet, outline or danger.
/// While it is working the page passes the words for that, such as "Saving…", and the button fades.
public struct WPButton: View {
    public enum Kind: CaseIterable, Sendable {
        case main
        case quiet
        /// A quiet button that lies on a tint, for example on a decision card.
        case quietOnTint
        /// Only an edge, for the least important answer.
        case outline
        case danger

        var fill: WPColor? {
            switch self {
            case .main: .main
            case .quiet: .quiet
            case .quietOnTint: .quietOnTint
            case .outline: nil
            case .danger: .danger
            }
        }

        var text: WPColor {
            switch self {
            case .main: .onMain
            case .quiet, .outline: .ink
            case .quietOnTint: .onTint
            case .danger: .onDanger
            }
        }
    }

    public enum Size: Sendable {
        /// The two answers of a decision card.
        case big
        case regular
        /// 34 pt to look at, 44 pt to touch.
        case small
    }

    private let title: Text
    private let systemImage: String?
    private let kind: Kind
    private let size: Size
    private let fillsWidth: Bool
    private let isLoading: Bool
    private let action: () -> Void

    public init(
        _ title: Text,
        systemImage: String? = nil,
        kind: Kind = .main,
        size: Size = .regular,
        fillsWidth: Bool = false,
        isLoading: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.systemImage = systemImage
        self.kind = kind
        self.size = size
        self.fillsWidth = fillsWidth
        self.isLoading = isLoading
        self.action = action
    }

    public var body: some View {
        Button {
            if !isLoading { action() }
        } label: {
            label
        }
        .buttonStyle(WPPressStyle())
        .accessibilityLabel(title)
        .accessibilityValue(isLoading ? Text("Loading", bundle: .module) : Text(verbatim: ""))
    }

    private var label: some View {
        HStack(spacing: WPSpace.small) {
            if let systemImage {
                Image(systemName: systemImage).accessibilityHidden(true)
            }
            title.multilineTextAlignment(.center)
        }
        .wpText(textStyle)
        .foregroundStyle(kind.text.color)
        .padding(.horizontal, size == .small ? WPSpace.medium : WPSpace.large)
        .padding(.vertical, WPSpace.small)
        .frame(maxWidth: fillsWidth ? .infinity : nil, minHeight: visibleHeight)
        .background(kind.fill?.color ?? .clear, in: shape)
        .overlay {
            if kind == .outline {
                shape.strokeBorder(WPColor.edge.color, lineWidth: WPSize.edge)
            }
        }
        // Fades as one layer, so the words stay as bright as in the design.
        .compositingGroup()
        .opacity(isLoading ? WPOpacity.off : 1)
        .frame(minHeight: WPSize.touch)
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: visibleHeight / 2, style: .continuous)
    }

    private var textStyle: WPTextStyle {
        switch size {
        case .big: .bodyStrong
        case .regular: .button
        case .small: .secondaryStrong
        }
    }

    private var visibleHeight: CGFloat {
        switch size {
        case .big: WPSize.bigButton
        case .regular: WPSize.button
        case .small: WPSize.smallButton
        }
    }
}
