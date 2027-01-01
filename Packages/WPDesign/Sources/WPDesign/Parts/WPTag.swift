import SwiftUI

/// A small coloured word about something's state, or about a rule that is or is not met.
public struct WPTag: View {
    public enum Kind: CaseIterable, Sendable {
        case good
        case waiting
        case late
        /// A rule that is met, with a tick.
        case met
        /// A rule that is not met yet, with a faint tick.
        case unmet

        var fill: WPColor {
            switch self {
            case .good, .met: .tagGood
            case .waiting: .tagWaiting
            case .late: .tagLate
            case .unmet: .tagUnmet
            }
        }

        var ink: WPColor {
            self == .late ? .tagLateInk : .tagInk
        }
    }

    private let title: Text
    private let kind: Kind

    public init(_ title: Text, kind: Kind) {
        self.title = title
        self.kind = kind
    }

    public var body: some View {
        HStack(spacing: WPSpace.tiny) {
            if kind == .met || kind == .unmet {
                Image(systemName: "checkmark")
                    .opacity(kind == .met ? 1 : WPOpacity.off)
                    .accessibilityHidden(true)
            }
            title.fixedSize(horizontal: false, vertical: true)
        }
        .wpText(.captionStrong)
        .foregroundStyle(kind.ink.color)
        .padding(.horizontal, WPSpace.small)
        .padding(.vertical, WPSpace.tiny)
        .frame(minHeight: WPSize.tag)
        .background(kind.fill.color, in: .rect(cornerRadius: WPSize.tag / 2, style: .continuous))
        .accessibilityElement(children: .combine)
        .accessibilityValue(ruleWord)
    }

    private var ruleWord: Text {
        switch kind {
        case .met: Text("Done", bundle: .module)
        case .unmet: Text("Not done", bundle: .module)
        case .good, .waiting, .late: Text(verbatim: "")
        }
    }
}
