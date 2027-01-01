#if DEBUG
import SwiftUI

extension WPSamples {
    static func notice(_ language: WPSampleLanguage) -> [WPPartSample] {
        let message = language.text("Could not save.", "تعذّر الحفظ.")
        return [
            WPPartSample("shown") { WPNotice(message) {} },
            WPPartSample("retrying") { WPNotice(message, isRetrying: true) {} }
        ]
    }
}
#endif
