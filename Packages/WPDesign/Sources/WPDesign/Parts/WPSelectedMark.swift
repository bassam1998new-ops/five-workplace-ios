import SwiftUI

/// The tick at the end of the chosen line in a list. The line itself says "selected" to VoiceOver.
public struct WPSelectedMark: View {
    public init() {}

    public var body: some View {
        Image(systemName: "checkmark")
            .font(.system(size: 13, weight: .bold))
            .foregroundStyle(WPColor.onTint.color)
            .frame(width: WPSize.tickBox, height: WPSize.tickBox)
            .background(WPColor.lilac.color, in: .rect(cornerRadius: WPCorner.tickBox, style: .continuous))
            .accessibilityHidden(true)
    }
}
