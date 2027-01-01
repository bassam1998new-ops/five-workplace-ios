import SwiftUI
import WPDesign
import WPShell

struct RootView: View {
    var body: some View {
        #if DEBUG
        if let request = PartsRequest(defaults: .standard) {
            WPPartsGallery(opening: request.part)
        } else if UserDefaults.standard.bool(forKey: "WPShell") {
            // The tabs are for a person who is signed in, so until there is sign-in only tests open them.
            WPShellView(openDina: {}, page: { _ in Color.clear })
        } else {
            OpeningView()
        }
        #else
        OpeningView()
        #endif
    }
}

#if DEBUG
/// The "Parts" scheme and the UI tests ask for the parts screen with the launch argument `-WPParts <part>`.
struct PartsRequest: Equatable {
    let part: WPPart?

    init?(defaults: UserDefaults) {
        guard let value = defaults.string(forKey: "WPParts") else { return nil }
        part = WPPart(rawValue: value)
    }
}
#endif
