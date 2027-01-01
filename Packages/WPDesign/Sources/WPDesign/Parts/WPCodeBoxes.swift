import SwiftUI

/// The boxes of a code from an email. One hidden field takes the typing, so the phone can fill the code in.
public struct WPCodeBoxes: View {
    @FocusState private var isFocused: Bool

    private let label: Text
    @Binding private var code: String
    private let length: Int

    public init(_ label: Text, code: Binding<String>, length: Int = 6) {
        self.label = label
        _code = code
        self.length = length
    }

    public var body: some View {
        HStack(spacing: WPSpace.small) {
            ForEach(0 ..< length, id: \.self) { place in
                box(place)
            }
        }
        // A code reads from left to right in every language.
        .environment(\.layoutDirection, .leftToRight)
        .accessibilityHidden(true)
        .overlay { input }
        .onChange(of: code) { _, typed in
            let digits = String(typed.filter(\.isWholeNumber).prefix(length))
            if digits != typed { code = digits }
        }
    }

    private var input: some View {
        TextField(text: $code) { EmptyView() }
            .focused($isFocused)
            .keyboardType(.numberPad)
            .textContentType(.oneTimeCode)
            .foregroundStyle(.clear)
            .tint(.clear)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .contentShape(.rect)
            .accessibilityLabel(label)
    }

    private func box(_ place: Int) -> some View {
        let digits = Array(code)
        let digit = place < digits.count ? String(digits[place]) : ""
        let isNext = place == digits.count
        let shape = RoundedRectangle(cornerRadius: WPCorner.codeBox, style: .continuous)
        return Text(verbatim: digit)
            .wpText(.sectionTitle)
            .foregroundStyle(digit.isEmpty ? WPColor.ink.color : WPColor.onTint.color)
            .frame(maxWidth: WPSize.touch, minHeight: WPSize.codeBox)
            .frame(maxWidth: .infinity)
            .background(digit.isEmpty ? WPColor.cloud.color : WPColor.lilac.color, in: shape)
            .overlay {
                if isNext {
                    shape.strokeBorder(WPColor.ink.color, lineWidth: WPSize.focus)
                }
            }
    }
}
