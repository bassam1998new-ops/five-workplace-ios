import Foundation
import Testing
import WPShell

struct LinkTests {
    private static let id = "3f2b8c1e-5d47-4a90-8e6b-1c9f0a7d2e34"

    @Test(arguments: WPLink.Kind.allCases)
    func everyKindOpensByItsWord(kind: WPLink.Kind) throws {
        let link = try read("https://workplace.thefive.space/\(kind.rawValue)/\(Self.id)")
        let id = try #require(UUID(uuidString: Self.id))
        #expect(link == WPLink(kind: kind, id: id))
    }

    @Test(arguments: [
        "https://workplace.thefive.space/task/\(id)/",
        "https://workplace.thefive.space/task/\(id)?from=mail",
        "https://workplace.thefive.space/task/\(id)#top",
        "https://workplace.thefive.space/task/\(id.uppercased())",
        "https://Workplace.TheFive.space/task/\(id)"
    ])
    func theSameThingHoweverItIsWritten(address: String) throws {
        #expect(try read(address).kind == .task)
    }

    @Test(arguments: [
        "https://workplace.thefive.space/chat",
        "https://workplace.thefive.space/agent/",
        "https://workplace.thefive.space/Task/\(id)",
        "https://workplace.thefive.space/tasks/\(id)",
        "https://workplace.thefive.space/task/42",
        "https://workplace.thefive.space/task/\(id)/edit",
        "https://workplace.thefive.space//task/\(id)",
        "http://workplace.thefive.space/task/\(id)",
        "https://thefive.space/task/\(id)",
        "https://workplace.thefive.space.example.com/task/\(id)",
        "https://someone@workplace.thefive.space/task/\(id)",
        "https://workplace.thefive.space:8443/task/\(id)"
    ])
    func everyOtherAddressStaysInTheBrowser(address: String) throws {
        let url = try #require(URL(string: address))
        #expect(WPLink(url) == nil)
    }

    private func read(_ address: String) throws -> WPLink {
        let url = try #require(URL(string: address))
        return try #require(WPLink(url))
    }
}
