import SwiftUI

/// Where a lifted card can or cannot be put down: a green or red dashed edge.
public struct WPDropZone: View {
    private let title: Text
    private let isAllowed: Bool

    public init(_ title: Text, isAllowed: Bool) {
        self.title = title
        self.isAllowed = isAllowed
    }

    public var body: some View {
        let shape = RoundedRectangle(cornerRadius: WPCorner.zone, style: .continuous)
        VStack(alignment: .leading, spacing: WPSpace.medium) {
            title
                .wpText(.bodyStrong)
                .foregroundStyle(isAllowed ? WPColor.ink.color : WPColor.mutedInk.color)
                .multilineTextAlignment(.leading)
            if isAllowed {
                shape
                    .strokeBorder(WPColor.line.color, style: dashes)
                    .frame(height: WPSize.dropSlot)
                    .accessibilityHidden(true)
            }
        }
        .padding(WPSpace.medium)
        .frame(maxWidth: .infinity, minHeight: WPSize.dropZone, alignment: .topLeading)
        .overlay {
            shape.strokeBorder(isAllowed ? WPColor.positive.color : WPColor.danger.color, style: dashes)
        }
    }

    private var dashes: StrokeStyle {
        StrokeStyle(lineWidth: WPSize.mark, dash: [WPSpace.small, WPSpace.tiny])
    }
}
