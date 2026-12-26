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
                // Inside the toggle, because a height around it does not make its touch area larger.
                .frame(minHeight: WPSize.touch)
        }
        .tint(WPColor.switchOn.color)
    }
}
