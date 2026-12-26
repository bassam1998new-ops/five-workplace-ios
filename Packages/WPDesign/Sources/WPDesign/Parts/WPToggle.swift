import SwiftUI

/// The system's switch in the app's colour and text style.
public struct WPToggle: View {
    private let title: Text
    @Binding private var isOn: Bool

    public init(_ title: Text, isOn: Binding<Bool>) {
        self.title = title
        _isOn = isOn
    }

    public var body: some View {
        Toggle(isOn: $isOn) {
            title
                .wpText(.body)
                .foregroundStyle(WPColor.ink.color)
                .fixedSize(horizontal: false, vertical: true)
        }
        .tint(WPColor.switchOn.color)
        .frame(minHeight: WPSize.touch)
        // The system's switch takes only touches on itself, so the rest of the row passes them on.
        .contentShape(.rect)
        .onTapGesture {
            withAnimation { isOn.toggle() }
        }
    }
}
