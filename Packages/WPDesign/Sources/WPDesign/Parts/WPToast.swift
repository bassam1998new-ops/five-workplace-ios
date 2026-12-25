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

    /// VoiceOver users need longer to hear the message and to reach Undo.
    static func lifetime(voiceOver: Bool) -> Duration {
        voiceOver ? .seconds(10) : .milliseconds(3500)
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

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .bottom) { shown }
            .task(id: toast?.id) { await runClock() }
    }

    private var shown: some View {
        ZStack {
            if let toast {
                WPToastView(toast: toast) { undo(toast) }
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
        do {
            try await Task.sleep(for: WPToast.lifetime(voiceOver: voiceOver))
        } catch {
            // Cancelled: a newer toast has its own clock.
            return
        }
        if toast == current {
            toast = nil
        }
    }
}

/// The look of a toast, without its clock.
struct WPToastView: View {
    @Environment(\.dynamicTypeSize) private var textSize
    private let toast: WPToast
    private let onUndo: () -> Void

    // Written out because the private environment value would hide the synthesised one from other files.
    init(toast: WPToast, onUndo: @escaping () -> Void) {
        self.toast = toast
        self.onUndo = onUndo
    }

    var body: some View {
        let layout = textSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(spacing: WPSpace.tiny))
            : AnyLayout(HStackLayout(spacing: WPSpace.medium))
        layout {
            Text(verbatim: toast.text)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            if toast.undo != nil {
                undoButton
            }
        }
        .wpText(.secondaryStrong)
        .foregroundStyle(WPColor.onToast.color)
        .padding(.horizontal, WPSpace.page)
        .padding(.vertical, WPSpace.tiny)
        .frame(minHeight: WPSize.toast)
        .background(WPColor.toast.color, in: .rect(cornerRadius: WPSize.toast / 2, style: .continuous))
    }

    private var undoButton: some View {
        Button(action: onUndo) {
            Text("Undo", bundle: .module)
                .foregroundStyle(WPColor.toastAction.color)
                .frame(minWidth: WPSize.touch, minHeight: WPSize.touch)
        }
        .buttonStyle(WPPressStyle())
    }
}
