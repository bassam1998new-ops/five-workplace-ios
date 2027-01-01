#if DEBUG
import SwiftUI

extension WPSamples {
    static func faceStack(_ language: WPSampleLanguage) -> [WPPartSample] {
        let first = WPFace(language.string("Pip Marlow", "بدر النجمي"), tint: .lilac, size: .small)
        let second = WPFace(language.string("Nia Rowan", "نيا روان"), tint: .sky, size: .small)
        let third = WPFace(language.string("Sol Avery", "سول أفيري"), tint: .mint, size: .small)
        return [
            WPPartSample("all") { WPFaceStack([first, second, third]) },
            WPPartSample("more") { WPFaceStack([first, second, third], more: 4) }
        ]
    }
}
#endif
