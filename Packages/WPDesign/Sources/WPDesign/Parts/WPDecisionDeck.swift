import SwiftUI

/// A pile of decisions. The front one is swiped forward for yes and backward for later.
public struct WPDecisionDeck<Item: Identifiable, Card: View>: View {
    @Environment(\.layoutDirection) private var layoutDirection
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @GestureState(resetTransaction: Transaction(animation: .snappy)) private var drag: WPDeckDrag?
    @State private var lock: WPDeckLock?
    @State private var flight: Flight?

    private let items: [Item]
    private let yes: Text
    private let later: Text
    private let onYes: (Item) -> Void
    private let onLater: (Item) -> Void
    private let card: (Item) -> Card

    private static var shown: Int { 3 }
    private static var peek: CGFloat { 12 }
    private static var shrink: CGFloat { 0.05 }
    private static var flightDistance: CGFloat { 520 }
    private static var pointsPerDegree: CGFloat { 18 }
    private static var fullStampDistance: CGFloat { 90 }

    private struct Flight {
        let id: Item.ID
        let decision: WPDeckDecision
        let releasedAt: CGFloat
    }

    public init(
        _ items: [Item],
        yes: Text,
        later: Text,
        onYes: @escaping (Item) -> Void,
        onLater: @escaping (Item) -> Void,
        @ViewBuilder card: @escaping (Item) -> Card
    ) {
        self.items = items
        self.yes = yes
        self.later = later
        self.onYes = onYes
        self.onLater = onLater
        self.card = card
    }

    public var body: some View {
        WPDeckLayout {
            ForEach(items.prefix(Self.shown).reversed()) { item in
                layer(item)
            }
        }
        .simultaneousGesture(swipe)
        // Offsets and drags are mirrored right to left. Here they stay as on the screen; each card turns back.
        .environment(\.layoutDirection, .leftToRight)
        .padding(.bottom, items.isEmpty ? 0 : Self.peek * CGFloat(Self.shown - 1))
        .wpAnimation(.move, value: items.first?.id)
    }

    private func layer(_ item: Item) -> some View {
        let depth = items.firstIndex { $0.id == item.id } ?? 0
        let isFront = depth == 0
        let isFlying = flight?.id == item.id
        let x = isFront ? position(of: item) : 0
        let tilt = reduceMotion ? 0 : Double(x / Self.pointsPerDegree)
        return face(item, x: x)
            .frame(minHeight: 0, maxHeight: .infinity, alignment: .bottom)
            .clipShape(.rect(cornerRadius: WPCorner.card, style: .continuous))
            .scaleEffect(1 - CGFloat(depth) * Self.shrink, anchor: .bottom)
            .rotationEffect(.degrees(tilt))
            .offset(x: x, y: CGFloat(depth) * Self.peek)
            .opacity(reduceMotion && isFlying ? 0 : 1)
            .allowsHitTesting(isFront && flight == nil)
            .accessibilityHidden(!isFront)
            .accessibilityActions {
                if isFront {
                    Button { decide(item, .yes, releasedAt: 0) } label: { yes }
                    Button { decide(item, .later, releasedAt: 0) } label: { later }
                }
            }
    }

    private func face(_ item: Item, x: CGFloat) -> some View {
        let forward = WPDeckDecision.forward(x, direction: layoutDirection)
        let isSwiping = drag?.isSideways == true || flight != nil
        return card(item)
            .environment(\.wpIsDeckSwiping, isSwiping)
            .overlay(alignment: .topLeading) {
                stamp(yes, fill: .main, text: .onMain, opacity: forward / Self.fullStampDistance)
            }
            .overlay(alignment: .topTrailing) {
                stamp(later, fill: .card, text: .ink, opacity: -forward / Self.fullStampDistance)
            }
            .environment(\.layoutDirection, layoutDirection)
    }

    private func stamp(_ word: Text, fill: WPColor, text: WPColor, opacity: CGFloat) -> some View {
        word
            .wpText(.bodyStrong)
            .foregroundStyle(text.color)
            .padding(.horizontal, WPSpace.large)
            .padding(.vertical, WPSpace.small)
            .background(fill.color, in: .capsule)
            .padding(WPSpace.page)
            .environment(\.colorScheme, .light)
            .opacity(Double(min(1, max(0, opacity))))
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }

    private func position(of item: Item) -> CGFloat {
        guard let flight, flight.id == item.id else { return drag?.x ?? 0 }
        if reduceMotion { return flight.releasedAt }
        return flight.decision.screenSide(layoutDirection) * Self.flightDistance
    }

    private var swipe: some Gesture {
        DragGesture(minimumDistance: 16)
            .updating($drag) { value, state, _ in
                // The first movement settles the axis, so that a scroll never turns into a swipe.
                let isSideways = state?.isSideways ?? WPDeckDecision.isSideways(value.translation)
                state = WPDeckDrag(isSideways: isSideways, x: isSideways ? value.translation.width : 0)
            }
            .onChanged { value in
                // A cancelled gesture never ends, so an old lock is told apart by where it started.
                if lock?.start != value.startLocation {
                    lock = WPDeckLock(
                        start: value.startLocation,
                        isSideways: WPDeckDecision.isSideways(value.translation)
                    )
                }
            }
            .onEnded { value in
                let isSideways = lock?.isSideways == true
                lock = nil
                guard isSideways, let front = items.first else { return }
                let decision = WPDeckDecision(
                    translation: value.translation,
                    predicted: value.predictedEndTranslation,
                    direction: layoutDirection
                )
                decide(front, decision, releasedAt: value.translation.width)
            }
    }

    private func decide(_ item: Item, _ decision: WPDeckDecision, releasedAt x: CGFloat) {
        guard decision != .stay, flight == nil else { return }
        let leave = WPMotion.leave.animation(reduceMotion: reduceMotion)
        withAnimation(leave) {
            flight = Flight(id: item.id, decision: decision, releasedAt: x)
        } completion: {
            if decision == .yes {
                onYes(item)
            } else {
                onLater(item)
            }
            // A card that the owner of the list keeps comes back.
            withAnimation(WPMotion.move.animation(reduceMotion: reduceMotion)) {
                flight = nil
            }
        }
    }
}

/// What a sideways drag on the front card means. Distances are as on the screen, not mirrored.
enum WPDeckDecision: Equatable {
    case yes
    case later
    case stay

    static let distance: CGFloat = 105
    /// Where the system expects the finger to end up, far enough to call the movement a flick.
    static let flickDistance: CGFloat = 250
    /// A flick still has to travel this far, so that a shaky tap decides nothing.
    static let flickStart: CGFloat = 30

    init(translation: CGSize, predicted: CGSize, direction: LayoutDirection) {
        let moved = Self.forward(translation.width, direction: direction)
        let aimed = Self.forward(predicted.width, direction: direction)
        let isFar = abs(moved) > Self.distance
        let isFlick = abs(moved) > Self.flickStart && abs(aimed) > Self.flickDistance && moved * aimed > 0
        self = if Self.isSideways(translation), isFar || isFlick {
            moved > 0 ? .yes : .later
        } else {
            .stay
        }
    }

    static func isSideways(_ translation: CGSize) -> Bool {
        abs(translation.width) > abs(translation.height)
    }

    /// Positive toward the trailing side.
    static func forward(_ x: CGFloat, direction: LayoutDirection) -> CGFloat {
        direction == .rightToLeft ? -x : x
    }

    /// -1 for the left of the screen, 1 for the right, 0 to stay.
    func screenSide(_ direction: LayoutDirection) -> CGFloat {
        switch self {
        case .yes: Self.forward(1, direction: direction)
        case .later: Self.forward(-1, direction: direction)
        case .stay: 0
        }
    }
}

extension EnvironmentValues {
    @Entry var wpIsDeckSwiping: Bool = false
}

private struct WPDeckDrag {
    let isSideways: Bool
    let x: CGFloat
}

private struct WPDeckLock {
    let start: CGPoint
    let isSideways: Bool
}

/// Takes the size of the front card (the last one) and gives it to those behind, so that they peek evenly.
private struct WPDeckLayout: Layout {
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache _: inout ()) -> CGSize {
        subviews.last?.sizeThatFits(ProposedViewSize(width: proposal.width, height: nil)) ?? .zero
    }

    func placeSubviews(in bounds: CGRect, proposal _: ProposedViewSize, subviews: Subviews, cache _: inout ()) {
        for subview in subviews {
            subview.place(
                at: CGPoint(x: bounds.midX, y: bounds.maxY),
                anchor: .bottom,
                proposal: ProposedViewSize(bounds.size)
            )
        }
    }
}
