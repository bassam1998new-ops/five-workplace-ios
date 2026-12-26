import SwiftUI

/// Says that something did not work and offers to try once more.
public struct WPProblemView: View {
    private let title: Text
    private let message: Text?
    private let isRetrying: Bool
    private let retry: () -> Void

    public init(_ title: Text, message: Text? = nil, isRetrying: Bool = false, retry: @escaping () -> Void) {
        self.title = title
        self.message = message
        self.isRetrying = isRetrying
        self.retry = retry
    }

    public var body: some View {
        WPEmptyView(title, message: message, action: tryAgain) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 44, weight: .semibold))
                .foregroundStyle(WPColor.danger.color)
                .accessibilityHidden(true)
        }
    }

    private var tryAgain: WPEmptyAction {
        WPEmptyAction(Text("Try again", bundle: .module), isLoading: isRetrying, action: retry)
    }
}
