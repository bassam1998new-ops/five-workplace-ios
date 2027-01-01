import SwiftUI

/// A soft red card inside a page: one thing did not work, and it can be tried again.
public struct WPNotice: View {
    private let message: Text
    private let isRetrying: Bool
    private let retry: () -> Void

    public init(_ message: Text, isRetrying: Bool = false, retry: @escaping () -> Void) {
        self.message = message
        self.isRetrying = isRetrying
        self.retry = retry
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: WPSpace.small) {
            HStack(alignment: .firstTextBaseline, spacing: WPSpace.medium) {
                Image(systemName: "exclamationmark")
                    .accessibilityHidden(true)
                message
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .wpText(.secondary)
            .foregroundStyle(WPColor.onDangerSoft.color)
            WPButton(
                Text("Try again", bundle: .module),
                kind: .quietOnTint,
                size: .small,
                isLoading: isRetrying,
                action: retry
            )
        }
        .padding(.horizontal, WPSpace.large)
        .padding(.vertical, WPSpace.medium)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(WPColor.dangerSoft.color, in: .rect(cornerRadius: WPCorner.notice, style: .continuous))
    }
}
