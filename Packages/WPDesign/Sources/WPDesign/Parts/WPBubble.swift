import SwiftUI

/// The earlier message that a chat message answers.
public struct WPReply: Equatable, Sendable {
    public let sender: String
    public let text: String

    public init(sender: String, text: String) {
        self.sender = sender
        self.text = text
    }
}

/// How many people answered a message with one emoji.
public struct WPReaction: Identifiable, Equatable, Sendable {
    public let emoji: String
    public let count: Int

    public var id: String { emoji }

    public init(_ emoji: String, count: Int) {
        self.emoji = emoji
        self.count = count
    }
}

/// One chat message.
public struct WPBubble: View {
    public enum Delivery {
        case sent
        case sending
        case failed(retry: () -> Void)
    }

    @Environment(\.dynamicTypeSize) private var textSize
    @Environment(\.layoutDirection) private var layoutDirection
    @Environment(\.locale) private var locale

    private let text: String
    private let isOwn: Bool
    private let sender: String?
    private let reply: WPReply?
    private let reactions: [WPReaction]
    private let delivery: Delivery

    /// How far the reactions reach into the padding under the text.
    private static var reactionOverlap: CGFloat { 8 }

    /// `sender` is shown only on messages from others.
    public init(
        _ text: String,
        isOwn: Bool,
        sender: String? = nil,
        reply: WPReply? = nil,
        reactions: [WPReaction] = [],
        delivery: Delivery = .sent
    ) {
        self.text = text
        self.isOwn = isOwn
        self.sender = sender
        self.reply = reply
        self.reactions = reactions
        self.delivery = delivery
    }

    public var body: some View {
        VStack(alignment: side, spacing: WPSpace.tiny) {
            message.accessibilityRepresentation { spoken }
            status
        }
        .frame(maxWidth: textSize.isAccessibilitySize ? .infinity : WPSize.bubbleWidth, alignment: placement)
        .frame(maxWidth: .infinity, alignment: placement)
    }

    private var side: HorizontalAlignment {
        isOwn ? .trailing : .leading
    }

    private var placement: Alignment {
        isOwn ? .trailing : .leading
    }

    private var message: some View {
        VStack(alignment: isOwn ? .leading : .trailing, spacing: -Self.reactionOverlap) {
            balloon
            if !reactions.isEmpty {
                reactionPill.padding(.horizontal, WPSpace.small)
            }
        }
    }

    private var balloon: some View {
        VStack(alignment: .leading, spacing: WPSpace.tiny) {
            if !isOwn, let sender {
                Text(verbatim: sender)
                    .wpText(.captionStrong)
                    .foregroundStyle(WPColor.mutedInk.color)
            }
            if let reply {
                quote(reply)
            }
            Text(verbatim: text)
                .wpText(.body)
                .textSelection(.enabled)
        }
        .multilineTextAlignment(.leading)
        .fixedSize(horizontal: false, vertical: true)
        .foregroundStyle(isOwn ? WPColor.onMain.color : WPColor.ink.color)
        .padding(.horizontal, WPSpace.large)
        .padding(.top, WPSpace.medium)
        .padding(.bottom, WPSpace.medium + (reactions.isEmpty ? 0 : Self.reactionOverlap))
        .background(
            isOwn ? WPColor.main.color : WPColor.card.color,
            in: .rect(cornerRadius: WPCorner.bubble, style: .continuous)
        )
        // The message reads in the direction of its own language, whatever the app's is.
        .environment(\.layoutDirection, WPTextDirection.of(text) ?? layoutDirection)
    }

    private func quote(_ reply: WPReply) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(verbatim: reply.sender).wpText(.captionStrong)
            Text(verbatim: reply.text).wpText(.secondary)
        }
        .padding(.leading, WPSpace.medium)
        .overlay(alignment: .leading) {
            Capsule().frame(width: 3)
        }
    }

    private var reactionPill: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: WPSpace.small) { reactionWords }
            VStack(alignment: .leading, spacing: 0) { reactionWords }
        }
        .wpText(.secondary)
        .foregroundStyle(WPColor.ink.color)
        .padding(.horizontal, WPSpace.small)
        .padding(.vertical, WPSpace.tiny)
        .background(WPColor.quiet.color, in: .rect(cornerRadius: WPCorner.icon, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: WPCorner.icon, style: .continuous)
                .strokeBorder(WPColor.page.color, lineWidth: 2)
        }
    }

    private var reactionWords: some View {
        ForEach(reactions) { reaction in
            Text(verbatim: "\(reaction.emoji) \(reaction.count.formatted(.number.locale(locale)))")
        }
    }

    /// What VoiceOver reads in place of the bubble, as one element.
    private var spoken: some View {
        VStack {
            if isOwn {
                Text("You", bundle: .module)
            } else if let sender {
                Text(verbatim: sender)
            }
            if let reply {
                Text("Reply to \(reply.sender): \(reply.text)", bundle: .module)
            }
            Text(verbatim: text)
            reactionWords
            switch delivery {
            case .sent: EmptyView()
            case .sending: Text("Sending", bundle: .module)
            case .failed: Text("Not sent", bundle: .module)
            }
        }
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private var status: some View {
        switch delivery {
        case .sent:
            EmptyView()
        case .sending:
            Text("Sending", bundle: .module)
                .wpText(.caption)
                .foregroundStyle(WPColor.mutedInk.color)
                .accessibilityHidden(true)
        case let .failed(retry):
            failure(retry: retry)
        }
    }

    private func failure(retry: @escaping () -> Void) -> some View {
        let layout = textSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: side, spacing: WPSpace.tiny))
            : AnyLayout(HStackLayout(spacing: WPSpace.small))
        return layout {
            Text("Not sent", bundle: .module)
                .wpText(.captionStrong)
                .foregroundStyle(WPColor.dangerInk.color)
                .accessibilityHidden(true)
            WPButton(Text("Try again", bundle: .module), kind: .quiet, size: .small, action: retry)
        }
    }
}

/// The direction of a text, taken from its first letter as the Unicode bidirectional rules do.
enum WPTextDirection {
    /// Hebrew, Arabic and their neighbours, then their presentation forms.
    private static let rightToLeft: [ClosedRange<UInt32>] = [0x0590 ... 0x08FF, 0xFB1D ... 0xFDFF, 0xFE70 ... 0xFEFF]

    /// Nil for a text with no letters, for example only digits or emoji.
    static func of(_ text: String) -> LayoutDirection? {
        guard let letter = text.unicodeScalars.first(where: { $0.properties.isAlphabetic }) else { return nil }
        return rightToLeft.contains { $0.contains(letter.value) } ? .rightToLeft : .leftToRight
    }
}
