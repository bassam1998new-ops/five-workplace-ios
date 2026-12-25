import SwiftUI

/// The top of a sheet: its title, something of the page's own, and the close button.
public struct WPSheetHeader<Accessory: View>: View {
    @Environment(\.dynamicTypeSize) private var textSize

    private let title: Text
    private let accessory: Accessory
    private let close: () -> Void

    public init(_ title: Text, @ViewBuilder accessory: () -> Accessory, close: @escaping () -> Void) {
        self.title = title
        self.accessory = accessory()
        self.close = close
    }

    public var body: some View {
        HStack(alignment: .top, spacing: WPSpace.small) {
            // At large text sizes the title needs the width that the accessory would take.
            if textSize.isAccessibilitySize {
                VStack(alignment: .leading, spacing: WPSpace.small) {
                    heading
                    accessory
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            } else {
                heading.frame(maxWidth: .infinity, alignment: .leading)
                accessory
            }
            WPIconButton(Text("Close", bundle: .module), systemImage: "xmark", surface: .quiet, action: close)
        }
        .padding(.leading, WPSpace.page)
        .padding(.trailing, WPSpace.large)
        .padding(.top, WPSpace.large)
        .padding(.bottom, WPSpace.small)
    }

    private var heading: some View {
        title
            .wpText(.sectionTitle)
            .foregroundStyle(WPColor.ink.color)
            .multilineTextAlignment(.leading)
            .fixedSize(horizontal: false, vertical: true)
            .frame(minHeight: WPSize.touch)
            .accessibilityAddTraits(.isHeader)
    }
}

public extension WPSheetHeader where Accessory == EmptyView {
    init(_ title: Text, close: @escaping () -> Void) {
        self.init(title, accessory: { EmptyView() }, close: close)
    }
}
