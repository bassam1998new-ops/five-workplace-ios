import SwiftUI

/// How bars and floating controls should look.
public enum WPBarLook: String, CaseIterable, Sendable {
    /// Liquid Glass on iOS 26 and later, the system's blurred material before that.
    case automatic
    /// The look before iOS 26, on any iOS.
    case material
    /// No see-through at all. Reduce Transparency always gives this one.
    case solid
}

enum WPBarFill: Equatable {
    case glass
    case material
    case solid

    init(look: WPBarLook, reduceTransparency: Bool, hasGlass: Bool) {
        self = if reduceTransparency || look == .solid {
            .solid
        } else if look == .automatic, hasGlass {
            .glass
        } else {
            .material
        }
    }
}

public extension EnvironmentValues {
    @Entry var wpBarLook: WPBarLook = .automatic
}

public extension View {
    /// Puts the view on a glass bar surface with the given shape.
    func wpBarBackground(in shape: some InsettableShape, isInteractive: Bool = false) -> some View {
        modifier(WPBarBackground(shape: shape, isInteractive: isInteractive))
    }
}

private struct WPBarBackground<Surface: InsettableShape>: ViewModifier {
    @Environment(\.wpBarLook) private var look
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    let shape: Surface
    let isInteractive: Bool

    @ViewBuilder
    func body(content: Content) -> some View {
        switch fill {
        case .glass:
            if #available(iOS 26.0, *) {
                content.glassEffect(.regular.interactive(isInteractive), in: shape)
            }
        case .material:
            content
                .background(.regularMaterial, in: shape)
                .overlay { edge }
        case .solid:
            content
                .background(WPColor.card.color, in: shape)
                .overlay { edge }
        }
    }

    private var edge: some View {
        shape
            .strokeBorder(WPColor.line.color, lineWidth: 1)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }

    private var fill: WPBarFill {
        var hasGlass = false
        if #available(iOS 26.0, *) { hasGlass = true }
        return WPBarFill(look: look, reduceTransparency: reduceTransparency, hasGlass: hasGlass)
    }
}
