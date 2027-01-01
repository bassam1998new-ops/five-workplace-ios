import SwiftUI
import WPDesign

/// The floating bar of five icons, with Dina's round button beside it.
struct WPTabBar: View {
    @Binding var selection: WPTab
    /// How many new things wait in each place.
    let badges: [WPTab: Int]
    let openDina: () -> Void

    var body: some View {
        HStack(spacing: WPSpace.small) {
            HStack(spacing: 0) {
                ForEach(WPTab.allCases, id: \.self) { tab in
                    item(tab)
                }
            }
            .padding(WPSpace.tiny)
            .wpBarBackground(in: .capsule)
            dina
        }
        .padding(.horizontal, WPSpace.large)
        .sensoryFeedback(.selection, trigger: selection)
    }

    private func item(_ tab: WPTab) -> some View {
        let isSelected = tab == selection
        let count = badges[tab, default: 0]
        return Button {
            selection = tab
        } label: {
            tab.icon
                .resizable()
                .scaledToFit()
                .frame(width: WPSize.tabIcon, height: WPSize.tabIcon)
                .foregroundStyle(isSelected ? WPColor.accent.color : WPColor.ink.color)
                .frame(maxWidth: .infinity, minHeight: WPSize.tabItem)
                .background(isSelected ? WPColor.quiet.color : .clear, in: .capsule)
                .overlay(alignment: .topTrailing) { WPBadge(number: count) }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(tab.title)
        .accessibilityValue(count > 0 ? Text("New: \(count)", bundle: .module) : Text(verbatim: ""))
        .accessibilityAddTraits(isSelected ? .isSelected : [])
        .accessibilityShowsLargeContentViewer {
            Label { tab.title } icon: { tab.icon }
        }
    }

    private var dina: some View {
        Button(action: openDina) {
            Image("Dina", bundle: .module)
                .resizable()
                .scaledToFit()
                .frame(width: WPSize.dina, height: WPSize.dina)
                .frame(width: WPSize.tabBar, height: WPSize.tabBar)
                .wpBarBackground(in: .circle, isInteractive: true)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text("Dina", bundle: .module))
    }
}
