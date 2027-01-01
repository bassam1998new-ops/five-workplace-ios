import SwiftUI

/// A round button with only an icon. The label is what VoiceOver says and what a long press shows at large text sizes.
public struct WPIconButton: View {
    public enum Surface: Sendable {
        /// Floats above a page.
        case glass
        /// Sits inside a sheet or a row. 40 pt to look at, 44 pt to touch.
        case quiet
    }

    private let label: Text
    private let systemImage: String
    private let surface: Surface
    private let badge: Int
    private let action: () -> Void

    public init(
        _ label: Text,
        systemImage: String,
        surface: Surface = .glass,
        badge: Int = 0,
        action: @escaping () -> Void
    ) {
        self.label = label
        self.systemImage = systemImage
        self.surface = surface
        self.badge = badge
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            icon
                .overlay(alignment: .topTrailing) {
                    WPBadge(number: badge)
                }
        }
        .buttonStyle(WPPressStyle())
        .accessibilityLabel(label)
        .accessibilityValue(badge > 0 ? Text("New: \(badge)", bundle: .module) : Text(verbatim: ""))
        .accessibilityShowsLargeContentViewer {
            Label { label } icon: { Image(systemName: systemImage) }
        }
    }

    @ViewBuilder
    private var icon: some View {
        switch surface {
        case .glass:
            image(size: 19)
                .frame(width: WPSize.touch, height: WPSize.touch)
                .wpBarBackground(in: .circle, isInteractive: true)
        case .quiet:
            image(size: 14)
                .frame(width: WPSize.quietIconButton, height: WPSize.quietIconButton)
                .background(WPColor.quiet.color, in: .circle)
                .frame(width: WPSize.touch, height: WPSize.touch)
        }
    }

    private func image(size: CGFloat) -> some View {
        Image(systemName: systemImage)
            .font(.system(size: size, weight: .semibold))
            .foregroundStyle(WPColor.ink.color)
            .accessibilityHidden(true)
    }
}

/// A small red number. Shows nothing at zero, and "99+" above 99.
public struct WPBadge: View {
    private let number: Int

    public init(number: Int) {
        self.number = number
    }

    public var body: some View {
        if number > 0 {
            Text(verbatim: number > 99 ? "99+" : "\(number)")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(WPColor.onDanger.color)
                .padding(.horizontal, 5)
                .frame(minWidth: 19, minHeight: 19)
                .background(WPColor.danger.color, in: .capsule)
                .accessibilityHidden(true)
        }
    }
}
