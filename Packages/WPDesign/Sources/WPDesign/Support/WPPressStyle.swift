import SwiftUI

public extension EnvironmentValues {
    /// Shows buttons as if a finger holds them, so that pictures can show the pressed state.
    @Entry var wpShowsPressed: Bool = false
}

/// How every tappable part answers a finger and shows that it is off.
struct WPPressStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.wpShowsPressed) private var showsPressed
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        let isPressed = configuration.isPressed || showsPressed
        configuration.label
            .scaleEffect(isPressed && !reduceMotion ? 0.95 : 1)
            .compositingGroup()
            .opacity(opacity(isPressed: isPressed))
            .contentShape(.rect)
            .wpAnimation(.press, value: isPressed)
    }

    private func opacity(isPressed: Bool) -> Double {
        if !isEnabled { return WPOpacity.off }
        return isPressed ? WPOpacity.pressed : 1
    }
}
