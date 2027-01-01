import SwiftUI

/// The five places of the app, in the order of the bar.
public enum WPTab: String, CaseIterable, Sendable {
    case now
    case office
    case chat
    case work
    case agents

    /// Said by VoiceOver and shown as the page's large title. The bar itself shows only icons.
    public var title: Text {
        switch self {
        case .now: Text("Now", bundle: .module)
        case .office: Text("Office", bundle: .module)
        case .chat: Text("Chat", bundle: .module)
        case .work: Text("Work", bundle: .module)
        case .agents: Text("Agents", bundle: .module)
        }
    }

    var icon: Image {
        Image("Tab\(rawValue.capitalized)", bundle: .module)
    }
}
