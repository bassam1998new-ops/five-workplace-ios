import SwiftUI

/// One button of a decision card.
public struct WPDecisionAction {
    let title: Text
    let action: () -> Void

    public init(_ title: Text, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }
}

/// Something that waits for the person's decision. The picture box has a fixed size, so give it a resizable image.
public struct WPDecisionCard<Picture: View>: View {
    @Environment(\.dynamicTypeSize) private var textSize
    @Environment(\.wpIsDeckSwiping) private var isDeckSwiping

    private let tint: WPTint
    private let who: Text
    private let title: Text
    private let detail: Text?
    private let quiet: WPDecisionAction?
    private let main: WPDecisionAction
    private let picture: Picture

    private static var pictureWidth: CGFloat { 112 }
    private static var pictureHeight: CGFloat { 150 }

    public init(
        tint: WPTint,
        who: Text,
        title: Text,
        detail: Text? = nil,
        quiet: WPDecisionAction? = nil,
        main: WPDecisionAction,
        @ViewBuilder picture: () -> Picture
    ) {
        self.tint = tint
        self.who = who
        self.title = title
        self.detail = detail
        self.quiet = quiet
        self.main = main
        self.picture = picture()
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // A minimum on the top part, not on the card, keeps the buttons at the bottom inside a ScrollView.
            top.frame(minHeight: minimumTopHeight, alignment: .top)
            Spacer(minLength: WPSpace.large)
            buttons
        }
        .foregroundStyle(WPColor.onTint.color)
        .padding(WPSpace.page)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(tint.fill.color, in: .rect(cornerRadius: WPCorner.card, style: .continuous))
        // The tint is light by day and night, so the buttons on it must stay in their day colours.
        .environment(\.colorScheme, .light)
    }

    private var minimumTopHeight: CGFloat {
        WPSize.deck - 2 * WPSpace.page - WPSpace.large - WPSize.bigButton
    }

    private var top: some View {
        HStack(alignment: .top, spacing: WPSpace.medium) {
            words.frame(maxWidth: .infinity, alignment: .leading)
            if !textSize.isAccessibilitySize {
                picture
                    .frame(width: Self.pictureWidth, height: Self.pictureHeight)
                    .accessibilityHidden(true)
            }
        }
        // One element, or the swipe actions of a deck also land on the picture and on each short line.
        .accessibilityElement(children: .combine)
    }

    private var words: some View {
        VStack(alignment: .leading, spacing: WPSpace.small) {
            who.wpText(.secondaryStrong)
            title
                .wpText(.cardTitle)
                .accessibilityAddTraits(.isHeader)
            if let detail {
                detail.wpText(.body)
            }
        }
        .fixedSize(horizontal: false, vertical: true)
    }

    private var buttons: some View {
        let layout = textSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(spacing: WPSpace.small))
            : AnyLayout(HStackLayout(spacing: WPSpace.small))
        return layout {
            if let quiet {
                button(quiet, kind: .quietOnTint)
            }
            button(main, kind: .main)
        }
    }

    private func button(_ decision: WPDecisionAction, kind: WPButton.Kind) -> some View {
        WPButton(decision.title, kind: kind, size: .big, fillsWidth: true) {
            // A swipe that began on a button must not also press it.
            if !isDeckSwiping { decision.action() }
        }
    }
}
