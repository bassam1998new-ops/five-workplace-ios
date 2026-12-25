import SwiftUI

/// The one thing a person can do from an empty place.
public struct WPEmptyAction {
    let title: Text
    let isLoading: Bool
    let action: () -> Void

    public init(_ title: Text, action: @escaping () -> Void) {
        self.init(title, isLoading: false, action: action)
    }

    init(_ title: Text, isLoading: Bool, action: @escaping () -> Void) {
        self.title = title
        self.isLoading = isLoading
        self.action = action
    }
}

/// Fills a place that has nothing to show.
public struct WPEmptyView<Picture: View>: View {
    private let title: Text
    private let message: Text?
    private let action: WPEmptyAction?
    private let picture: Picture

    public init(
        _ title: Text,
        message: Text? = nil,
        action: WPEmptyAction? = nil,
        @ViewBuilder picture: () -> Picture
    ) {
        self.title = title
        self.message = message
        self.action = action
        self.picture = picture()
    }

    public var body: some View {
        VStack(spacing: WPSpace.medium) {
            picture.accessibilityHidden(true)
            title
                .wpText(.cardTitle)
                .foregroundStyle(WPColor.ink.color)
                .accessibilityAddTraits(.isHeader)
            if let message {
                message
                    .wpText(.body)
                    .foregroundStyle(WPColor.mutedInk.color)
            }
            if let action {
                WPButton(action.title, isLoading: action.isLoading) {
                    action.action()
                }
                .padding(.top, WPSpace.small)
            }
        }
        .multilineTextAlignment(.center)
        .fixedSize(horizontal: false, vertical: true)
        .frame(maxWidth: .infinity)
        .padding(.horizontal, WPSpace.page)
        .padding(.vertical, WPSpace.section)
    }
}

public extension WPEmptyView where Picture == EmptyView {
    init(_ title: Text, message: Text? = nil, action: WPEmptyAction? = nil) {
        self.init(title, message: message, action: action, picture: { EmptyView() })
    }
}
