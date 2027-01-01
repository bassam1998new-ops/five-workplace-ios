#if DEBUG
import SwiftUI

/// Every part of the app. The parts screen, the picture tests and the VoiceOver checks all walk this list.
public enum WPPart: String, CaseIterable, Identifiable, Sendable {
    case button
    case iconButton
    case segments
    case listRow
    case swipeRow
    case toggle
    case checkRow
    case pills
    case optionRow
    case field
    case codeBoxes
    case tag
    case confirm
    case notice
    case dropZone
    case faceStack
    case dayPicker
    case timePicker
    case face
    case ring
    case decisionCard
    case deck
    case bubble
    case sheetHeader
    case menu
    case toast
    case empty
    case problem

    public var id: String { rawValue }

    /// The part in each of its states, with made-up content in the language asked for.
    @MainActor
    public func samples(in language: WPSampleLanguage) -> [WPPartSample] {
        switch self {
        case .button: WPSamples.button(language)
        case .iconButton: WPSamples.iconButton(language)
        case .segments: WPSamples.segments(language)
        case .listRow: WPSamples.listRow(language)
        case .swipeRow: WPSamples.swipeRow(language)
        case .toggle: WPSamples.toggle(language)
        case .checkRow: WPSamples.checkRow(language)
        case .pills: WPSamples.pills(language)
        case .optionRow: WPSamples.optionRow(language)
        case .field: WPSamples.field(language)
        case .codeBoxes: WPSamples.codeBoxes(language)
        case .tag: WPSamples.tag(language)
        case .confirm: WPSamples.confirm(language)
        case .notice: WPSamples.notice(language)
        case .dropZone: WPSamples.dropZone(language)
        case .faceStack: WPSamples.faceStack(language)
        case .dayPicker: WPSamples.dayPicker(language)
        case .timePicker: WPSamples.timePicker(language)
        case .face: WPSamples.face(language)
        case .ring: WPSamples.ring(language)
        case .decisionCard: WPSamples.decisionCard(language)
        case .deck: WPSamples.deck(language)
        case .bubble: WPSamples.bubble(language)
        case .sheetHeader: WPSamples.sheetHeader(language)
        case .menu: WPSamples.menu(language)
        case .toast: WPSamples.toast(language)
        case .empty: WPSamples.empty(language)
        case .problem: WPSamples.problem(language)
        }
    }
}

/// One state of one part. `id` names the picture file, so it never changes without a new picture.
public struct WPPartSample: Identifiable {
    public let id: String
    public let content: AnyView

    @MainActor
    init(_ id: String, @ViewBuilder content: () -> some View) {
        self.id = id
        self.content = AnyView(content())
    }
}

/// Holds one function for each part. Each part adds its own in `Gallery/<Part>+Samples.swift`.
@MainActor
enum WPSamples {}

public enum WPSampleLanguage: String, CaseIterable, Sendable {
    case english
    case arabic

    public var locale: Locale {
        Locale(identifier: self == .arabic ? "ar_EG" : "en_US")
    }

    public var direction: LayoutDirection {
        self == .arabic ? .rightToLeft : .leftToRight
    }

    func text(_ english: String, _ arabic: String) -> Text {
        Text(verbatim: string(english, arabic))
    }

    func string(_ english: String, _ arabic: String) -> String {
        self == .arabic ? arabic : english
    }
}

/// Gives a sample a value it can really change, so parts work on the parts screen.
struct WPSampleState<Value, Content: View>: View {
    @State private var value: Value
    private let content: (Binding<Value>) -> Content

    init(_ initial: Value, @ViewBuilder content: @escaping (Binding<Value>) -> Content) {
        _value = State(initialValue: initial)
        self.content = content
    }

    var body: some View {
        content($value)
    }
}
#endif
