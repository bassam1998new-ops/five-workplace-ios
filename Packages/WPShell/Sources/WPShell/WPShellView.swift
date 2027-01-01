import SwiftUI
import WPDesign

/// The app around its pages: five places that each keep their own history, the bar under them,
/// the line of a running call or timer above them and the sign for no connection.
public struct WPShellView<Page: View>: View {
    @AppStorage("wp.tab") private var selection = WPTab.now

    private let badges: [WPTab: Int]
    private let isOffline: Bool
    private let line: WPLiveLine?
    private let openDina: () -> Void
    private let page: (WPTab) -> Page

    public init(
        badges: [WPTab: Int] = [:],
        isOffline: Bool = false,
        line: WPLiveLine? = nil,
        openDina: @escaping () -> Void,
        @ViewBuilder page: @escaping (WPTab) -> Page
    ) {
        self.badges = badges
        self.isOffline = isOffline
        self.line = line
        self.openDina = openDina
        self.page = page
    }

    public var body: some View {
        ZStack {
            // All five stay alive, so that each keeps its place while another is shown.
            ForEach(WPTab.allCases, id: \.self) { tab in
                stack(tab)
                    .opacity(tab == selection ? 1 : 0)
                    .allowsHitTesting(tab == selection)
                    .accessibilityHidden(tab != selection)
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            WPTabBar(selection: $selection, badges: badges, openDina: openDina)
        }
    }

    private func stack(_ tab: WPTab) -> some View {
        NavigationStack {
            page(tab)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(WPColor.page.color)
                .safeAreaInset(edge: .top, spacing: 0) { signs }
                .navigationTitle(tab.title)
                .navigationBarTitleDisplayMode(.large)
        }
    }

    @ViewBuilder
    private var signs: some View {
        VStack(spacing: WPSpace.small) {
            if isOffline {
                WPOfflineSign()
            }
            if let line {
                WPLiveLineView(line: line)
            }
        }
        .padding(.horizontal, WPSpace.large)
    }
}
