import SwiftUI
import WPDesign

struct RootView: View {
    var body: some View {
        #if DEBUG
        if let request = PartsRequest(defaults: .standard) {
            WPPartsGallery(opening: request.part)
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
