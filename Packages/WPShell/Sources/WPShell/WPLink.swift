import Foundation

/// One thing of Workplace named by a web address. The web, iPhone and Android apps share the form
/// `https://workplace.thefive.space/<kind>/<id>`, and every other address stays in the browser.
public struct WPLink: Hashable, Sendable {
    public enum Kind: String, CaseIterable, Sendable {
        case chat
        case task
        case project
        case report
        case person
        case room
        case agent
    }

    public static let host = "workplace.thefive.space"

    public let kind: Kind
    public let id: UUID

    public init(kind: Kind, id: UUID) {
        self.kind = kind
        self.id = id
    }

    /// Nil when the address is not one of ours. A last `/`, a `?` part and a `#` part change nothing.
    public init?(_ url: URL) {
        guard let parts = URLComponents(url: url, resolvingAgainstBaseURL: true),
              parts.scheme?.lowercased() == "https",
              parts.host?.lowercased() == Self.host,
              parts.port == nil,
              parts.user == nil,
              parts.password == nil
        else { return nil }
        var path = parts.percentEncodedPath.split(separator: "/", omittingEmptySubsequences: false)
        if path.last?.isEmpty == true { path.removeLast() }
        guard path.count == 3,
              path[0].isEmpty,
              let kind = Kind(rawValue: String(path[1])),
              let id = UUID(uuidString: String(path[2]))
        else { return nil }
        self.init(kind: kind, id: id)
    }
}
