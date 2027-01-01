#if DEBUG
import SwiftUI

extension WPSamples {
    static func dropZone(_ language: WPSampleLanguage) -> [WPPartSample] {
        [
            WPPartSample("allowed") {
                WPDropZone(language.text("Can drop here", "يمكن الإفلات هنا"), isAllowed: true)
            },
            WPPartSample("refused") {
                WPDropZone(language.text("Cannot drop here", "لا يمكن الإفلات هنا"), isAllowed: false)
            }
        ]
    }
}
#endif
