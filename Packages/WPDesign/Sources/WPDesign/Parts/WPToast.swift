import Accessibility
import SwiftUI

/// A short message about something that just happened, with an optional way back.
public struct WPToast: Identifiable, Equatable {
    public let id: UUID
    public let text: String
    public let undo: (() -> Void)?

    public init(_ text: String, id: UUID = UUID(), undo: (() -> Void)? = nil) {
        self.id = id
        self.text = text
        self.undo = undo
    }

    public static func == (lhs: WPToast, rhs: WPToast) -> Bool {
        lhs.id == rhs.id
    }

    /// Undo needs time to be reached, and VoiceOver users also need time to hear the message.
    func lifetime(voiceOver: Bool) -> Duration {
        if voiceOver { return .seconds(10) }
        return undo == nil ? .milliseconds(3500) : .seconds(6)
    }
}

public extension View {
    /// Shows the toast at the bottom of this view and sets it back to nil when its time is up.
    func wpToast(_ toast: Binding<WPToast?>) -> some View {
        modifier(WPToastModifier(toast: toast))
    }
}

private struct WPToastModifier: ViewModifier {
    @Environment(\.accessibilityVoiceOverEnabled) private var voiceOver
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Binding var toast: WPToast?
    /// The share of the toast's time that is left, drawn as a line.
    @State private var remaining = 1.0

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .bottom) { shown }
            .task(id: toast?.id) { await runClock() }
    }

    private var shown: some View {
        ZStack {
            if let toast {
                WPToastView(toast: toast, remaining: remaining) { undo(toast) }
                    .id(toast.id)
                    .transition(.wpArrive(from: .bottom, reduceMotion: reduceMotion))
            }
        }
        .padding(.horizontal, WPSpace.page)
        .padding(.bottom, WPSpace.small)
        .wpAnimation(.arrive, value: toast?.id)
    }

    private func undo(_ shownToast: WPToast) {
        // Cleared first, so that the undo action can show a toast of its own.
        toast = nil
        shownToast.undo?()
    }

    private func runClock() async {
        guard let current = toast else { return }
        AccessibilityNotification.Announcement(current.text).post()
        remaining = 1
        withAnimation(.linear(duration: current.lifetime(voiceOver: voiceOver) / .seconds(1))) {
            remaining = 0
        }
        do {
            try await Task.sleep(for: current.lifetime(voiceOver: voiceOver))
        } catch {
            // Cancelled: a newer toast has its own clock.
            return
        }
        if toast == current {
            toast = nil
        }
    }
}

/// The look of a toast, without its clock. A toast that can be undone shows the time left for that.
struct WPToastView: View {
    @Environment(\.dynamicTypeSize) private var textSize
    let toast: WPToast
    var remaining = 0.7
    let onUndo: () -> Void

    var body: some View {
        let layout = textSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: WPSpace.small))
            : AnyLayout(HStackLayout(spacing: WPSpace.medium))
        VStack(spacing: WPSpace.small) {
            layout {
                Text(verbatim: toast.text)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
                if toast.undo != nil {
                    undoButton
                }
            }
            .frame(minHeight: WPSize.touch)
            if toast.undo != nil {
                timeLeft
            }
        }
        .wpText(.secondaryStrong)
        .foregroundStyle(WPColor.onToast.color)
        .padding(.horizontal, WPSpace.page)
        .padding(.vertical, WPSpace.small)
        .background(WPColor.toast.color, in: .rect(cornerRadius: WPCorner.toast, style: .continuous))
    }

    private var undoButton: some View {
        Button(action: onUndo) {
            Text("Undo", bundle: .module)
                .foregroundStyle(WPColor.tagInk.color)
                .padding(.horizontal, WPSpace.medium)
                .frame(minHeight: WPSize.smallButton)
                .background(WPColor.toastAction.color, in: .capsule)
                .frame(minWidth: WPSize.touch, minHeight: WPSize.touch)
        }
        .buttonStyle(WPPressStyle())
    }

    private var timeLeft: some View {
        Capsule()
            .fill(WPColor.onToast.color.opacity(0.26))
            .overlay {
                Capsule()
                    .fill(WPColor.onToast.color)
                    .scaleEffect(x: remaining, anchor: .leading)
            }
            .frame(height: WPSize.progress)
            .accessibilityHidden(true)
    }
}
