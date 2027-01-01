import SwiftUI

/// Every text style of the app. All of them grow and shrink with the person's text size.
///
/// Letter spacing stays with the system font: a typed value would break the joins of Arabic letters.
public enum WPTextStyle: String, CaseIterable, Sendable {
    case screenTitle
    case cardTitle
    case sectionTitle
    case body
    case bodyStrong
    /// The words of a button.
    case button
    case secondary
    case secondaryStrong
    case caption
    case captionStrong
    case badge

    var size: CGFloat {
        switch self {
        case .screenTitle: 36
        case .cardTitle: 25
        case .sectionTitle: 22
        case .body, .bodyStrong: 17
        case .button: 16
        case .secondary, .secondaryStrong: 15
        case .caption, .captionStrong: 13
        case .badge: 12
        }
    }

    var weight: Font.Weight {
        switch self {
        case .screenTitle, .cardTitle, .sectionTitle, .badge: .bold
        case .bodyStrong, .button, .secondaryStrong, .captionStrong: .semibold
        case .body, .secondary, .caption: .regular
        }
    }

    var growsLike: Font.TextStyle {
        switch self {
        case .screenTitle: .largeTitle
        case .cardTitle: .title
        case .sectionTitle: .title2
        case .body, .bodyStrong, .button: .body
        case .secondary, .secondaryStrong: .subheadline
        case .caption, .captionStrong: .footnote
        case .badge: .caption
        }
    }
}

public extension View {
    func wpText(_ style: WPTextStyle) -> some View {
        modifier(WPTextModifier(style: style))
    }
}

private struct WPTextModifier: ViewModifier {
    @Environment(\.locale) private var locale
    @ScaledMetric private var size: CGFloat
    private let weight: Font.Weight

    init(style: WPTextStyle) {
        _size = ScaledMetric(wrappedValue: style.size, relativeTo: style.growsLike)
        weight = style.weight
    }

    func body(content: Content) -> some View {
        content.font(font)
    }

    private var font: Font {
        if locale.language.languageCode == .arabic, WPArabicFont.isRegistered {
            return .custom(WPArabicFont.family, fixedSize: size).weight(weight)
        }
        return .system(size: size, weight: weight)
    }
}
