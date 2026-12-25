import SwiftUI

public enum WPRingState: Equatable, Sendable {
    /// From 0 to 1. Values outside are pulled to the nearest end.
    case progress(Double)
    case needsYou

    /// How much of the ring is drawn.
    var fraction: Double {
        switch self {
        case .progress(let value): value.isNaN ? 0 : min(max(value, 0), 1)
        case .needsYou: 1
        }
    }
}

/// Progress drawn around round content. A full red ring means it waits for the person.
public struct WPRing<Content: View>: View {
    private let label: Text
    private let state: WPRingState
    private let content: Content

    public init(_ label: Text, state: WPRingState, @ViewBuilder content: () -> Content) {
        self.label = label
        self.state = state
        self.content = content()
    }

    private var outer: CGFloat { 74 }
    private var lineWidth: CGFloat { 4 }
    private var gap: CGFloat { 3 }

    public var body: some View {
        let inner = outer - 2 * (lineWidth + gap)
        content
            .frame(width: inner, height: inner)
            .clipShape(.circle)
            .frame(width: outer, height: outer)
            .overlay { ring }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(label)
            .accessibilityValue(value)
    }

    private var ring: some View {
        ZStack {
            Circle()
                .strokeBorder(WPColor.quiet.color, lineWidth: lineWidth)
            WPArc(fraction: state.fraction)
                .stroke(color.color, lineWidth: lineWidth)
                .padding(lineWidth / 2)
        }
        .wpAnimation(.move, value: state.fraction)
    }

    private var color: WPColor {
        state == .needsYou ? .danger : .ink
    }

    private var value: Text {
        switch state {
        case .progress: Text(state.fraction, format: .percent.precision(.fractionLength(0)))
        case .needsYou: Text("Needs you", bundle: .module)
        }
    }
}

/// An arc that starts at the top and goes clockwise.
private struct WPArc: Shape {
    var fraction: Double

    var animatableData: Double {
        get { fraction }
        set { fraction = newValue }
    }

    /// Makes the arc go the other way in right-to-left languages.
    var layoutDirectionBehavior: LayoutDirectionBehavior { .mirrors }

    func path(in rect: CGRect) -> Path {
        var path = Path()
        // SwiftUI's y axis points down, so `clockwise: false` is clockwise on the screen.
        path.addArc(
            center: CGPoint(x: rect.midX, y: rect.midY),
            radius: min(rect.width, rect.height) / 2,
            startAngle: .degrees(-90),
            endAngle: .degrees(-90 + 360 * fraction),
            clockwise: false
        )
        return path
    }
}
