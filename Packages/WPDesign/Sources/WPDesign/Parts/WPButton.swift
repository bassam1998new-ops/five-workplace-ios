import SwiftUI

/// The app's button: main, quiet or danger.
public struct WPButton: View {
    public enum Kind: CaseIterable, Sendable {
        case main
        case quiet
        /// A quiet button that lies on a tint, for example on a decision card.
        case quietOnTint
        case danger

        var fill: WPColor {
            switch self {
            case .main: .main
            case .quiet: .quiet
            case .quietOnTint: .quietOnTint
            case .danger: .positive
            }
        }

        var text: WPColor {
            switch self {
            case .main: .onMain
            case .quiet: .ink
            case .quietOnTint: .onTint
            case .danger: .onDanger
            }
        }
    }

    public enum Size: Sendable {
        case regular
        /// 36 pt to look at, 44 pt to touch.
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
        .wpText(size == .regular ? .bodyStrong : .secondaryStrong)
        .opacity(isLoading ? 0 : 1)
        .overlay {
            if isLoading {
                ProgressView().tint(kind.text.color)
            }
        }
        .foregroundStyle(kind.text.color)
        .padding(.horizontal, size == .regular ? WPSpace.page : WPSpace.large)
        .padding(.vertical, WPSpace.small)
        .frame(maxWidth: fillsWidth ? .infinity : nil, minHeight: visibleHeight)
        .background(kind.fill.color, in: .rect(cornerRadius: visibleHeight / 2, style: .continuous))
        .frame(minHeight: WPSize.touch)
    }

    private var visibleHeight: CGFloat {
        size == .regular ? WPSize.button : WPSize.smallButton
    }
}
