import SwiftUI

/// Something a person can do to a row by sliding it.
public struct WPSwipeAction: Identifiable {
    public enum Tone: CaseIterable, Sendable {
        case positive
        case neutral
        case danger

        /// The system writes in white on it by day and by night, so the night colours are too light here.
        var fill: WPColorValue {
            switch self {
            case .positive: WPColor.positive.day
            case .neutral: WPColor.mutedInk.day
            case .danger: WPColor.danger.day
            }
        }
    }

    public let id: String
    let title: Text
    let systemImage: String
    let tone: Tone
    let action: () -> Void

    public init(id: String, title: Text, systemImage: String, tone: Tone, action: @escaping () -> Void) {
        self.id = id
        self.title = title
        self.systemImage = systemImage
        self.tone = tone
        self.action = action
    }
}

public extension View {
    /// For a row in a `List`. A full swipe does the leading action or the first trailing one.
    func wpSwipeActions(leading: WPSwipeAction? = nil, trailing: [WPSwipeAction] = []) -> some View {
        swipeActions(edge: .leading) {
            if let leading {
                WPSwipeButton(item: leading)
            }
        }
        .swipeActions(edge: .trailing) {
            ForEach(trailing) { item in
                WPSwipeButton(item: item)
            }
        }
    }
}

private struct WPSwipeButton: View {
    let item: WPSwipeAction

    var body: some View {
        // No destructive role: with it the system removes the row even when the action keeps it.
        Button {
            item.action()
        } label: {
            Label {
                item.title
            } icon: {
                Image(systemName: item.systemImage)
            }
        }
        .tint(fill)
    }

    private var fill: Color {
        let value = item.tone.fill
        return Color(.sRGB, red: value.red, green: value.green, blue: value.blue, opacity: value.opacity)
    }
}
