#if DEBUG
import SwiftUI

extension WPSamples {
    static func problem(_ language: WPSampleLanguage) -> [WPPartSample] {
        let title = language.text("The list did not load", "لم يتم تحميل القائمة")
        let message = language.text("Check your connection.", "تأكد من الاتصال بالإنترنت.")
        let long = language.text(
            "The list of requests for the spring stand could not be loaded from the office just now",
            "تعذر تحميل قائمة طلبات جناح الربيع من المكتب في الوقت الحالي"
        )
        let normal = WPProblemView(title, message: message) {}
        return [
            WPPartSample("normal") { normal },
            WPPartSample("titleOnly") { WPProblemView(title) {} },
            WPPartSample("pressed") { normal.environment(\.wpShowsPressed, true) },
            WPPartSample("off") { normal.disabled(true) },
            WPPartSample("loading", isMoving: true) { WPProblemView(title, message: message, isRetrying: true) {} },
            WPPartSample("long") { WPProblemView(long, message: long) {} }
        ]
    }
}
#endif
