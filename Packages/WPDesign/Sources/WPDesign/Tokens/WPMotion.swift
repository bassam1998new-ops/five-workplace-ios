import SwiftUI

/// Movement by its job, made of the system's own springs.
public enum WPMotion: CaseIterable, Sendable {
    /// A control answers a finger.
    case press
    /// A selection or a value moves to its new place.
    case move
    /// Something appears, for example a toast.
    case arrive
    /// Something goes away.
    case leave

    public func animation(reduceMotion: Bool) -> Animation {
        if reduceMotion { return .easeOut(duration: 0.15) }
        return switch self {
        case .press: .snappy(duration: 0.25)
        case .move: .snappy
        case .arrive: .bouncy
        case .leave: .smooth(duration: 0.3)
        }
    }
}

public extension View {
    /// Animates a change of `value`, calmly when the person asks the phone for less motion.
    func wpAnimation(_ motion: WPMotion, value: some Equatable) -> some View {
        modifier(WPAnimationModifier(motion: motion, value: value))
    }
}

private struct WPAnimationModifier<Value: Equatable>: ViewModifier {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let motion: WPMotion
    let value: Value

    func body(content: Content) -> some View {
        content.animation(motion.animation(reduceMotion: reduceMotion), value: value)
    }
}

public extension AnyTransition {
    /// Slides in from an edge, or only fades when the person asks the phone for less motion.
    static func wpArrive(from edge: Edge, reduceMotion: Bool) -> AnyTransition {
        reduceMotion ? .opacity : .move(edge: edge).combined(with: .opacity)
    }
}
