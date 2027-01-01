import SwiftUI

/// A line with a tick box. A locked line shows a lock and cannot be changed.
public struct WPCheckRow: View {
    @Environment(\.isEnabled) private var isEnabled

    private let title: Text
    @Binding private var isOn: Bool
    private let isLocked: Bool

    public init(_ title: Text, isOn: Binding<Bool>, isLocked: Bool = false) {
        self.title = title
        _isOn = isOn
        self.isLocked = isLocked
    }

    public var body: some View {
        Button {
            isOn.toggle()
        } label: {
            HStack(spacing: WPSpace.medium) {
                box
                title
                    .wpText(.secondary)
                    .foregroundStyle(WPColor.ink.color)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
                if isLocked {
                    Image(systemName: "lock")
                        .wpText(.secondary)
                        .foregroundStyle(WPColor.ink.color)
                        .accessibilityHidden(true)
                }
            }
            .padding(.vertical, WPSpace.small)
            .frame(minHeight: WPSize.row)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .disabled(isLocked)
        .accessibilityLabel(title)
        .accessibilityValue(value)
        .accessibilityHint(isLocked ? Text("Locked", bundle: .module) : Text(verbatim: ""))
        .accessibilityAddTraits(.isToggle)
        .sensoryFeedback(.selection, trigger: isOn)
    }

    private var value: Text {
        isOn ? Text("Ticked", bundle: .module) : Text("Not ticked", bundle: .module)
    }

    private var box: some View {
        let shape = RoundedRectangle(cornerRadius: WPCorner.tickBox, style: .continuous)
        return shape
            .fill(isOn ? WPColor.main.color : .clear)
            .overlay {
                if isOn {
                    Image(systemName: "checkmark")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(WPColor.onMain.color)
                } else {
                    shape.strokeBorder(WPColor.mutedInk.color, lineWidth: WPSize.mark)
                }
            }
            .frame(width: WPSize.tickBox, height: WPSize.tickBox)
            .opacity(isLocked || !isEnabled ? WPOpacity.off : 1)
            .accessibilityHidden(true)
    }
}
