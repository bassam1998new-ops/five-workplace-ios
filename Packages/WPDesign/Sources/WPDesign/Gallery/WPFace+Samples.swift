#if DEBUG
import SwiftUI

extension WPSamples {
    static func face(_ language: WPSampleLanguage) -> [WPPartSample] {
        let person = language.string("Pip Marlow", "بدر النجمي")
        let long = language.string("Juniper Bartholomew Quillfeather", "لولو عبد القمر الفضائي")
        let agent = WPFace.Kind.agent(Image(systemName: "sparkles"))
        let agentName = language.string("Orbit", "مدار")
        let room = WPFace.Kind.room(systemImage: "cup.and.saucer.fill")
        let roomName = language.string("Cloud room", "غرفة الغيم")
        return [
            WPPartSample("personSizes") { faces(person, tint: .mint) },
            WPPartSample("agentSizes") { faces(agentName, kind: agent, tint: .peach) },
            WPPartSample("roomSizes") { faces(roomName, kind: room, tint: .sky) },
            WPPartSample("available") { faces(person, tint: .butter, status: .available) },
            WPPartSample("busy") { faces(person, tint: .lilac, status: .busy) },
            WPPartSample("away") { faces(person, tint: .sky, status: .away) },
            WPPartSample("oneName") { WPFace(language.string("Pip", "بدر")) },
            WPPartSample("noName") { WPFace("") },
            WPPartSample("long") { faces(long, tint: .mint, status: .available) }
        ]
    }

    private static func faces(
        _ name: String,
        kind: WPFace.Kind = .person,
        tint: WPTint,
        status: WPFaceStatus? = nil
    ) -> some View {
        HStack(spacing: WPSpace.small) {
            ForEach(WPFace.Size.allCases, id: \.self) { size in
                WPFace(name, kind: kind, tint: tint, size: size, status: status)
            }
        }
    }
}
#endif
