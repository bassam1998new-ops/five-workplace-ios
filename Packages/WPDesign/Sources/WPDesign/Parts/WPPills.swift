import SwiftUI

/// A few short choices side by side, such as days. The chosen one is filled.
public struct WPPills<Value: Hashable>: View {
    @Environment(\.dynamicTypeSize) private var textSize

    private let label: Text
    private let options: [WPSegment<Value>]
    @Binding private var selection: Value

    public init(_ label: Text, options: [WPSegment<Value>], selection: Binding<Value>) {
        self.label = label
        self.options = options
        _selection = selection
    }

    public var body: some View {
        layout {
            ForEach(options, id: \.value) { option in
                pill(option)
            }
        }
        .sensoryFeedback(.selection, trigger: selection)
        .accessibilityElement(children: .contain)
        .accessibilityLabel(label)
    }

    private var layout: AnyLayout {
        textSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 0))
            : AnyLayout(HStackLayout(spacing: WPSpace.pillGap))
    }

    private func pill(_ option: WPSegment<Value>) -> some View {
        let isSelected = option.value == selection
        let shape = RoundedRectangle(cornerRadius: WPSize.pill / 2, style: .continuous)
        return Button {
            selection = option.value
        } label: {
            option.title
                .wpText(.secondaryStrong)
                .foregroundStyle(isSelected ? WPColor.onMain.color : WPColor.ink.color)
                .multilineTextAlignment(.center)
                .padding(.horizontal, WPSpace.large)
                .padding(.vertical, WPSpace.small)
                .frame(minHeight: WPSize.pill)
                .background(isSelected ? WPColor.main.color : WPColor.card.color, in: shape)
                .overlay {
                    if !isSelected {
                        shape.strokeBorder(WPColor.line.color, lineWidth: 1)
                    }
                }
                .frame(minHeight: WPSize.touch)
        }
        .buttonStyle(WPPressStyle())
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
