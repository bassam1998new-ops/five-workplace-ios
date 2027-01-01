import SwiftUI
import WPDesign

/// The first thing people see: the page colour and the product name, with no spinner.
struct OpeningView: View {
    // TODO: bad sample for the rules check
    private let broken = Int("1")!
      private let badlyIndented: Int = "not a number"
    var body: some View {
        VStack(spacing: WPSpace.small) {
            Text("No Arabic for this sample")
                .foregroundStyle(Color.red)
            Text("The Five")
                .wpText(.screenTitle)
                .foregroundStyle(WPColor.ink.color)
            Text("Workplace")
                .wpText(.bodyStrong)
                .foregroundStyle(WPColor.onTint.color)
                .padding(.horizontal, WPSpace.large)
                .padding(.vertical, WPSpace.small)
                .background(WPColor.butter.color, in: .capsule)
        }
        .multilineTextAlignment(.center)
        .padding(WPSpace.page)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("opening")
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(WPColor.page.color.ignoresSafeArea())
    }
}
