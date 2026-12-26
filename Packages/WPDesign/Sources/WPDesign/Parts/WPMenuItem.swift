import Observation
import SwiftUI

/// One line of a menu or of a long-press menu.
public struct WPMenuItem: Identifiable {
    public let id: String
    let title: Text
    let systemImage: String?
    let isSelected: Bool
    let isOff: Bool
    let role: ButtonRole?
    let action: @MainActor () -> Void

    public init(
        id: String,
        title: Text,
        systemImage: String? = nil,
        isSelected: Bool = false,
        isOff: Bool = false,
        role: ButtonRole? = nil,
        action: @escaping @MainActor () -> Void
    ) {
        self.id = id
        self.title = title
        self.systemImage = systemImage
        self.isSelected = isSelected
        self.isOff = isOff
        self.role = role
        self.action = action
    }
}

/// The system's menu, opened by a tap on its label.
public struct WPMenu<Label: View>: View {
    private let items: [WPMenuItem]
    private let label: Label

    public init(_ items: [WPMenuItem], @ViewBuilder label: () -> Label) {
        self.items = items
        self.label = label()
    }

    public var body: some View {
        Menu {
            WPMenuLines(items: items)
        } label: {
            label
        }
        .menuStyle(.button)
        .buttonStyle(WPPressStyle())
    }
}

public extension View {
    /// The system's menu, opened by a long press.
    func wpContextMenu(_ items: [WPMenuItem]) -> some View {
        contextMenu {
            WPMenuLines(items: items)
        }
    }
}

private struct WPMenuLines: View {
    let items: [WPMenuItem]

    var body: some View {
        ForEach(items) { item in
            WPMenuLine(item: item)
                .disabled(item.isOff)
        }
    }
}

private struct WPMenuLine: View {
    let item: WPMenuItem

    var body: some View {
        // Only a toggle gets the system's tick, which VoiceOver also reads.
        if item.isSelected {
            Toggle(isOn: Bindable(WPMenuTick(action: item.action)).isOn) { name }
        } else {
            Button(role: item.role) {
                item.action()
            } label: {
                name
            }
        }
    }

    @ViewBuilder
    private var name: some View {
        if let systemImage = item.systemImage {
            Label {
                item.title
            } icon: {
                Image(systemName: systemImage)
            }
        } else {
            item.title
        }
    }
}

/// The tick of a selected line. A tap runs the line's action, and the tick stays until the owner changes the choice.
///
/// `Binding(get:set:)` with a `Bool` stops the Swift 6.3 compiler in release builds,
/// so the toggle binds to this object.
@MainActor
@Observable
private final class WPMenuTick {
    var isOn = true {
        didSet {
            action()
        }
    }

    private let action: @MainActor () -> Void

    init(action: @escaping @MainActor () -> Void) {
        self.action = action
    }
}
