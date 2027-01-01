import SwiftUI
import WPDesign

/// The first thing people see: the page colour and the logo, with no spinner.
struct OpeningView: View {
    var body: some View {
        Image("Logo")
            .resizable()
            .scaledToFit()
            .frame(height: WPSize.logo)
            .foregroundStyle(WPColor.ink.color)
            .padding(WPSpace.page)
            .accessibilityLabel(Text("The Five"))
            .accessibilityAddTraits(.isImage)
            .accessibilityIdentifier("opening")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(WPColor.page.color.ignoresSafeArea())
    }
}
