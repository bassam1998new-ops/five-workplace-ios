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

/// A few short choices side by side. The options stack at accessibility text sizes.
public struct WPSegments<Value: Hashable>: View {
    public enum Style: Sendable {
        /// A quiet track with a sliding piece under the chosen option.
        case track
        /// Separate pills, such as days. The chosen one is filled.
        case pills
    }

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Namespace private var namespace
    private let label: Text
    private let options: [WPSegment<Value>]
    @Binding private var selection: Value
    private let style: Style

    public init(_ label: Text, options: [WPSegment<Value>], selection: Binding<Value>, style: Style = .track) {
        self.style = style
        self.label = label
        self.options = options
        _selection = selection
    }

    public var body: some View {
        choices
            .sensoryFeedback(.selection, trigger: selection)
            .accessibilityElement(children: .contain)
            .accessibilityLabel(label)
    }

    @ViewBuilder
    private var choices: some View {
        switch style {
        case .track: track
        case .pills: pills
        }
    }

    private var pills: some View {
        let layout = dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 0))
            : AnyLayout(HStackLayout(spacing: WPSpace.pillGap))
        return layout {
            ForEach(options, id: \.value) { option in
                filledPill(option)
            }
        }
    }

    private var track: some View {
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

    private func filledPill(_ option: WPSegment<Value>) -> some View {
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
