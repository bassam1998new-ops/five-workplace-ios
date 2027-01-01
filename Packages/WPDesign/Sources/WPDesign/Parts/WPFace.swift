import SwiftUI

public enum WPFaceStatus: CaseIterable, Sendable {
    case available
    case busy
    case away
}

/// The round face of a person, an agent or a room.
public struct WPFace: View {
    public enum Kind {
        /// Shows a person symbol, never the letters of the name.
        case person
        case agent(Image)
        /// Shows an SF Symbol.
        case room(systemImage: String)
    }

    public enum Size: CaseIterable, Sendable {
        case small
        case regular
        case large
        case huge

        var diameter: CGFloat {
            switch self {
            case .small: WPSize.smallButton
            case .regular: WPSize.touch
            case .large: 84
            case .huge: 112
            }
        }

        var dot: CGFloat {
            switch self {
            case .small: 11
            case .regular: 13
            case .large: 18
            case .huge: 22
            }
        }
    }

    private let name: String
    private let kind: Kind
    private let tint: WPTint
    private let size: Size
    private let status: WPFaceStatus?

    public init(
        _ name: String,
        kind: Kind = .person,
        tint: WPTint = .lilac,
        size: Size = .regular,
        status: WPFaceStatus? = nil
    ) {
        self.name = name
        self.kind = kind
        self.tint = tint
        self.size = size
        self.status = status
    }

    public var body: some View {
        picture
            .foregroundStyle(WPColor.onTint.color)
            .frame(width: size.diameter, height: size.diameter)
            .background(tint.fill.color)
            .clipShape(.circle)
            .overlay(alignment: .bottomTrailing) {
                if let status { dot(status) }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityAddTraits(.isImage)
            .accessibilityLabel(Text(verbatim: name))
            .accessibilityValue(statusWord)
            // Without a name VoiceOver would stop here and say only "image".
            .accessibilityHidden(name.isEmpty)
    }

    @ViewBuilder
    private var picture: some View {
        switch kind {
        case .person:
            symbol("person.fill")
        case let .agent(image):
            // The margin keeps the corners of a picture inside the circle.
            image
                .resizable()
                .scaledToFit()
                .padding(size.diameter * 0.14)
        case let .room(systemImage):
            symbol(systemImage)
        }
    }

    private func symbol(_ systemImage: String) -> some View {
        Image(systemName: systemImage)
            .resizable()
            .scaledToFit()
            .frame(width: size.diameter * 0.45, height: size.diameter * 0.45)
            .accessibilityHidden(true)
    }

    private func dot(_ status: WPFaceStatus) -> some View {
        Image(systemName: dotSymbol(status))
            .resizable()
            .scaledToFit()
            .foregroundStyle(dotColor(status).color)
            .frame(width: size.dot, height: size.dot)
            .padding(2.5)
            .background(WPColor.page.color, in: .circle)
            .padding([.bottom, .trailing], -2)
            .accessibilityHidden(true)
    }

    /// Each status has its own shape, so that colour is not the only sign.
    private func dotSymbol(_ status: WPFaceStatus) -> String {
        switch status {
        case .available: "checkmark.circle.fill"
        case .busy: "minus.circle.fill"
        case .away: "moon.circle.fill"
        }
    }

    private func dotColor(_ status: WPFaceStatus) -> WPColor {
        switch status {
        case .available: .switchOn
        case .busy: .danger
        case .away: .mutedInk
        }
    }

    private var statusWord: Text {
        switch status {
        case .available?: Text("Available", bundle: .module)
        case .busy?: Text("Busy", bundle: .module)
        case .away?: Text("Away", bundle: .module)
        case nil: Text(verbatim: "")
        }
    }
}
