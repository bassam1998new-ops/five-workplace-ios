import Foundation

/// One fixed sRGB colour, kept as numbers so that tests can measure it.
public struct WPColorValue: Equatable, Sendable {
    public let red: Double
    public let green: Double
    public let blue: Double
    public let opacity: Double

    public init(hex: UInt32, opacity: Double = 1) {
        red = Double((hex >> 16) & 0xFF) / 255
        green = Double((hex >> 8) & 0xFF) / 255
        blue = Double(hex & 0xFF) / 255
        self.opacity = opacity
    }

    private init(red: Double, green: Double, blue: Double) {
        self.red = red
        self.green = green
        self.blue = blue
        opacity = 1
    }

    /// The colour a person sees when this one lies on top of a solid colour.
    public func over(_ base: WPColorValue) -> WPColorValue {
        func mix(_ top: Double, _ bottom: Double) -> Double {
            top * opacity + bottom * (1 - opacity)
        }
        return WPColorValue(
            red: mix(red, base.red),
            green: mix(green, base.green),
            blue: mix(blue, base.blue)
        )
    }

    /// WCAG 2 contrast ratio, from 1 (same colour) to 21 (black on white). Both colours must be solid.
    public func contrast(with other: WPColorValue) -> Double {
        let lighter = max(luminance, other.luminance)
        let darker = min(luminance, other.luminance)
        return (lighter + 0.05) / (darker + 0.05)
    }

    private var luminance: Double {
        func linear(_ part: Double) -> Double {
            part <= 0.04045 ? part / 12.92 : pow((part + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * linear(red) + 0.7152 * linear(green) + 0.0722 * linear(blue)
    }
}
