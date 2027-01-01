import CoreGraphics

// Only plain values live here. The soft colours are the same in every app: checks/shared_colours.py compares them.

public extension WPColor {
    var day: WPColorValue {
        switch self {
        case .page: WPColorValue(hex: 0xF4F2ED)
        case .card: WPColorValue(hex: 0xFFFFFF)
        case .quiet: WPColorValue(hex: 0x787880, opacity: 0.12)
        case .quietOnTint: WPColorValue(hex: 0xFFFFFF, opacity: 0.53)
        case .ink, .onTint: WPColorValue(hex: 0x1A1A17)
        case .mutedInk: WPColorValue(hex: 0x6B6A63)
        case .accent: WPColorValue(hex: 0x5146C7)
        case .line: WPColorValue(hex: 0x111111, opacity: 0.07)
        case .edge: WPColorValue(hex: 0x3C3C43, opacity: 0.15)
        case .main: WPColorValue(hex: 0x121211)
        case .toast: WPColorValue(hex: 0x2C2C29)
        case .onMain, .onDanger, .onToast: WPColorValue(hex: 0xFFFFFF)
        case .danger: WPColorValue(hex: 0xD03F34)
        case .dangerInk: WPColorValue(hex: 0xC4352B)
        case .positive: WPColorValue(hex: 0x1F7A49)
        case .switchOn: WPColorValue(hex: 0x2FA365)
        case .lilac: WPColorValue(hex: 0xD3CDF6)
        case .butter, .tagWaiting: WPColorValue(hex: 0xF6D06A)
        case .toastAction: WPColorValue(hex: 0xFFFFFF, opacity: 0.72)
        case .dangerSoft, .tagLate: WPColorValue(hex: 0xFBDDD8)
        case .onDangerSoft, .tagLateInk: WPColorValue(hex: 0x7A1A12)
        case .tagGood: WPColorValue(hex: 0xCBE9D3)
        case .tagUnmet: WPColorValue(hex: 0xDCD9D0)
        case .tagInk: WPColorValue(hex: 0x1A1A17)
        case .mint: WPColorValue(hex: 0xCBE9D3)
        case .peach: WPColorValue(hex: 0xF5CBB6)
        case .sky: WPColorValue(hex: 0xC3D9F1)
        case .lime: WPColorValue(hex: 0xD5E39C)
        case .cloud: WPColorValue(hex: 0xE6E5DF)
        }
    }

    var night: WPColorValue {
        switch self {
        case .page: WPColorValue(hex: 0x0E0E0F)
        case .card: WPColorValue(hex: 0x1D1D1F)
        case .quiet: WPColorValue(hex: 0x787880, opacity: 0.32)
        case .quietOnTint: WPColorValue(hex: 0x000000, opacity: 0.27)
        case .ink: WPColorValue(hex: 0xF1F0EA)
        case .mutedInk: WPColorValue(hex: 0xA3A19B)
        case .accent: WPColorValue(hex: 0xB4ABFF)
        case .line: WPColorValue(hex: 0xFFFFFF, opacity: 0.13)
        case .edge: WPColorValue(hex: 0x545458, opacity: 0.6)
        case .main: WPColorValue(hex: 0xF4F3EE)
        case .onMain: WPColorValue(hex: 0x121211)
        case .onDanger: WPColorValue(hex: 0x2A0D0A)
        case .danger: WPColorValue(hex: 0xF0766B)
        case .dangerInk: WPColorValue(hex: 0xFF8A80)
        case .positive, .switchOn: WPColorValue(hex: 0x5CCB8E)
        case .lilac: WPColorValue(hex: 0x4B4577)
        case .butter: WPColorValue(hex: 0x6A5216)
        case .mint: WPColorValue(hex: 0x2B5238)
        case .peach: WPColorValue(hex: 0x6B3E2A)
        case .sky: WPColorValue(hex: 0x2B4B6B)
        case .lime: WPColorValue(hex: 0x4C561F)
        case .cloud: WPColorValue(hex: 0x3B3A35)
        case .onTint: WPColorValue(hex: 0xF6F4EC)
        case .dangerSoft: WPColorValue(hex: 0x5A2620)
        case .onDangerSoft: WPColorValue(hex: 0xFFDAD4)
        // The message and the state words keep their day colours at night.
        case .toast, .onToast, .toastAction, .tagGood, .tagWaiting, .tagLate, .tagLateInk, .tagUnmet, .tagInk: day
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
    public static let pillGap: CGFloat = 6
}

public enum WPOpacity {
    /// A part that is off or still working.
    public static let off = 0.42
    public static let pressed = 0.75
}

public enum WPCorner {
    public static let icon: CGFloat = 10
    public static let tickBox: CGFloat = 9
    public static let day: CGFloat = 14
    public static let field: CGFloat = 16
    public static let codeBox: CGFloat = 20
    public static let notice: CGFloat = 20
    public static let zone: CGFloat = 22
    public static let toast: CGFloat = 24
    public static let bubble: CGFloat = 21
    public static let group: CGFloat = 26
    public static let card: CGFloat = 34
}

public enum WPSize {
    /// Smallest area a finger can hit reliably, from Apple's Human Interface Guidelines.
    public static let touch: CGFloat = 44
    public static let button: CGFloat = 50
    public static let bigButton: CGFloat = 52
    public static let smallButton: CGFloat = 34
    public static let quietIconButton: CGFloat = 40
    public static let segments: CGFloat = 40
    public static let row: CGFloat = 58
    public static let rowIcon: CGFloat = 40
    public static let deck: CGFloat = 376
    public static let logo: CGFloat = 34
    public static let edge: CGFloat = 1.5
    public static let tickBox: CGFloat = 26
    /// The line of an empty tick box or round mark.
    public static let mark: CGFloat = 2.5
    /// The ring of a chosen round mark.
    public static let chosenMark: CGFloat = 7
    public static let radio: CGFloat = 22
    public static let pill: CGFloat = 36
    public static let optionRow: CGFloat = 70
    public static let field: CGFloat = 50
    /// The edge of the field being written in, or of a wrong one.
    public static let focus: CGFloat = 2
    public static let codeBox: CGFloat = 54
    public static let tag: CGFloat = 24
    public static let tabIcon: CGFloat = 29
    public static let tabItem: CGFloat = 50
    public static let tabBar: CGFloat = 58
    public static let dina: CGFloat = 62
    public static let liveLine: CGFloat = 60
    public static let dropZone: CGFloat = 130
    public static let dropSlot: CGFloat = 74
    public static let progress: CGFloat = 14
    public static let bubbleWidth: CGFloat = 284
}
