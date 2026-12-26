import CoreGraphics

// Only plain values live here. The soft colours are the same in every app: checks/shared_colours.py compares them.

public extension WPColor {
    var day: WPColorValue {
        switch self {
        case .page: WPColorValue(hex: 0xF4F2ED)
        case .card: WPColorValue(hex: 0xFFFFFF)
        case .quiet: WPColorValue(hex: 0xEEECE6)
        case .quietOnTint: WPColorValue(hex: 0xFFFFFF, opacity: 0.6)
        case .ink, .main, .onTint, .toast: WPColorValue(hex: 0x111111)
        case .mutedInk: WPColorValue(hex: 0x6B6A63)
        case .line: WPColorValue(hex: 0x111111, opacity: 0.07)
        case .onMain, .onDanger, .onToast: WPColorValue(hex: 0xFFFFFF)
        case .danger: WPColorValue(hex: 0xC0372D)
        case .positive: WPColorValue(hex: 0x197A42)
        case .switchOn: WPColorValue(hex: 0x2FAE66)
        case .lilac: WPColorValue(hex: 0xD3CDF6)
        case .butter, .toastAction: WPColorValue(hex: 0xF6D06A)
        case .mint: WPColorValue(hex: 0xCBE9D3)
        case .peach: WPColorValue(hex: 0xF5CBB6)
        case .sky: WPColorValue(hex: 0xC3D9F1)
        }
    }

    var night: WPColorValue {
        switch self {
        case .page: WPColorValue(hex: 0x0E0E0F)
        case .card: WPColorValue(hex: 0x1D1D1F)
        case .quiet, .toast: WPColorValue(hex: 0x2A2A2D)
        case .ink, .onToast: WPColorValue(hex: 0xFFFFFF)
        case .mutedInk: WPColorValue(hex: 0xA3A39B)
        case .line: WPColorValue(hex: 0xFFFFFF, opacity: 0.13)
        case .main: WPColorValue(hex: 0xF6D06A)
        case .onMain, .onDanger: WPColorValue(hex: 0x111111)
        case .danger: WPColorValue(hex: 0xFF8577)
        case .positive: WPColorValue(hex: 0x6BD598)
        case .quietOnTint, .switchOn, .lilac, .butter, .mint, .peach, .sky, .onTint, .toastAction: day
        }
    }
}

public enum WPSpace {
    public static let tiny: CGFloat = 4
    public static let small: CGFloat = 8
    public static let medium: CGFloat = 12
    public static let large: CGFloat = 16
    /// Side margin of a page.
    public static let page: CGFloat = 20
    public static let section: CGFloat = 34
}

public enum WPCorner {
    public static let icon: CGFloat = 10
    public static let bubble: CGFloat = 21
    public static let group: CGFloat = 26
    public static let card: CGFloat = 38
}

public enum WPSize {
    /// Smallest area a finger can hit reliably, from Apple's Human Interface Guidelines.
    public static let touch: CGFloat = 44
    public static let button: CGFloat = 50
    public static let smallButton: CGFloat = 36
    public static let segments: CGFloat = 40
    public static let row: CGFloat = 62
    public static let rowIcon: CGFloat = 30
    public static let toast: CGFloat = 50
    public static let deck: CGFloat = 310
    public static let bubbleWidth: CGFloat = 284
}
