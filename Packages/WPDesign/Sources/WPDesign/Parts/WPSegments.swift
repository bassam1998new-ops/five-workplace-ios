import SwiftUI

/// One choice of a segmented control.
public struct WPSegment<Value: Hashable> {
    public let value: Value
    public let title: Text

    public init(value: Value, title: Text) {
        self.value = value
        self.title = title
    }
}

/// A quiet track with a sliding piece under the chosen option. The options stack at accessibility text sizes.
public struct WPSegments<Value: Hashable>: View {
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Namespace private var namespace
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
                segment(option)
            }
        }
        // Gives every option the height of the tallest one.
        .fixedSize(horizontal: false, vertical: true)
        .padding(.horizontal, pillGap)
        .background {
            shape
                .fill(WPColor.quiet.color)
                .padding(.vertical, trackInset)
        }
        .wpAnimation(.move, value: selection)
        .sensoryFeedback(.selection, trigger: selection)
        .accessibilityElement(children: .contain)
        .accessibilityLabel(label)
    }

    private var layout: AnyLayout {
        dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(spacing: 0))
            : AnyLayout(HStackLayout(spacing: 0))
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: WPCorner.group, style: .continuous)
    }

    /// The track is lower than the area a finger can hit.
    private var trackInset: CGFloat {
        (WPSize.touch - WPSize.segments) / 2
    }

    private var pillGap: CGFloat { 3 }

    private func segment(_ option: WPSegment<Value>) -> some View {
        let isSelected = option.value == selection
        return Button {
            selection = option.value
        } label: {
            option.title
                .wpText(.secondaryStrong)
                .foregroundStyle(WPColor.ink.color)
                .multilineTextAlignment(.center)
                .padding(.horizontal, WPSpace.small)
                .padding(.vertical, WPSpace.small)
                .frame(maxWidth: .infinity, minHeight: WPSize.touch, maxHeight: .infinity)
                .background {
                    if isSelected { pill }
                }
        }
        .buttonStyle(WPPressStyle())
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private var pill: some View {
        shape
            .fill(WPColor.card.color)
            .shadow(radius: 3, y: 1)
            .matchedGeometryEffect(id: "pill", in: namespace)
            .padding(.vertical, trackInset + pillGap)
    }
}
