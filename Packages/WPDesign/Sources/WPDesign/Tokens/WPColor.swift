import SwiftUI
import UIKit

/// Every colour of the app by its job. Pages name a job and never a colour value.
public enum WPColor: String, CaseIterable, Sendable {
    /// Behind everything.
    case page
    /// Groups, incoming chat bubbles and the sliding piece of a segmented control.
    case card
    /// Quiet buttons and the empty part of a ring.
    case quiet
    /// A quiet button that lies on a tint.
    case quietOnTint
    case ink
    case mutedInk
    case line
    case main
    case onMain
    /// Red as a fill and as a text colour.
    case danger
    case onDanger
    case positive
    case switchOn
    case lilac
    case butter
    case mint
    case peach
    case sky
    /// Text and icons on any of the five tints.
    case onTint
    case toast
    case onToast
    case toastAction

    /// Follows day and night, and the `colorScheme` set on the view.
    public var color: Color {
        Color(uiColor: uiColor)
    }

    public var uiColor: UIColor {
        let day = UIColor(day)
        let night = UIColor(night)
        return UIColor { traits in
            traits.userInterfaceStyle == .dark ? night : day
        }
    }
}

/// The soft brand colours behind faces, icons and decision cards.
public enum WPTint: String, CaseIterable, Sendable {
    case lilac
    case butter
    case mint
    case peach
    case sky

    public var fill: WPColor {
        switch self {
        case .lilac: .lilac
        case .butter: .butter
        case .mint: .mint
        case .peach: .peach
        case .sky: .sky
        }
    }
}

private extension UIColor {
    convenience init(_ value: WPColorValue) {
        self.init(red: value.red, green: value.green, blue: value.blue, alpha: value.opacity)
    }
}
