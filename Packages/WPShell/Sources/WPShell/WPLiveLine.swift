import SwiftUI
import WPDesign

/// The call or the timer that is running now.
public struct WPLiveLine {
    public enum Kind: Int, Sendable {
        /// A call comes before a timer.
        case call
        case timer
    }

    public let kind: Kind
    let title: Text
    let detail: Text
    let actionTitle: Text
    let action: @MainActor () -> Void

    public init(
        kind: Kind,
        title: Text,
        detail: Text,
        actionTitle: Text,
        action: @escaping @MainActor () -> Void
    ) {
        self.kind = kind
        self.title = title
        self.detail = detail
        self.actionTitle = actionTitle
        self.action = action
    }

    /// Only one line is shown at a time.
    public static func shown(of lines: [WPLiveLine]) -> WPLiveLine? {
        lines.min { $0.kind.rawValue < $1.kind.rawValue }
    }
}

struct WPLiveLineView: View {
    let line: WPLiveLine

    var body: some View {
        HStack(spacing: WPSpace.medium) {
            VStack(alignment: .leading, spacing: 0) {
                line.title.wpText(.bodyStrong)
                line.detail.wpText(.caption)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityElement(children: .combine)
            WPButton(line.actionTitle, size: .small, action: line.action)
        }
        .foregroundStyle(WPColor.onTint.color)
        .padding(.horizontal, WPSpace.medium)
        .padding(.vertical, WPSpace.small)
        .frame(minHeight: WPSize.liveLine)
        .background(WPColor.butter.color, in: .rect(cornerRadius: WPCorner.group, style: .continuous))
    }
}

struct WPOfflineSign: View {
    var body: some View {
        Label {
            Text("Offline", bundle: .module)
        } icon: {
            Image(systemName: "icloud.slash")
        }
        .wpText(.captionStrong)
        .foregroundStyle(WPColor.ink.color)
        .padding(.horizontal, WPSpace.medium)
        .frame(minHeight: WPSize.tag)
        .background(WPColor.quiet.color, in: .capsule)
    }
}
