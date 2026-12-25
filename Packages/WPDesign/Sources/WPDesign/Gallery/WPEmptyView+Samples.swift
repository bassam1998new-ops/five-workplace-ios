#if DEBUG
import SwiftUI

extension WPSamples {
    static func empty(_ language: WPSampleLanguage) -> [WPPartSample] {
        let title = language.text("All clear", "لا يوجد شيء معلق")
        let message = language.text("New requests will show here.", "ستظهر الطلبات الجديدة هنا.")
        let long = language.text(
            "Nothing is waiting for you anywhere in the whole company this afternoon",
            "لا يوجد أي شيء في انتظارك في أي مكان بالشركة كلها بعد ظهر اليوم"
        )
        let add = WPEmptyAction(language.text("Add a task", "إضافة مهمة")) {}
        let full = WPEmptyView(title, message: message, action: add) {
            WPRowIcon(systemImage: "checkmark", tint: .mint)
        }
        return [
            WPPartSample("normal") { full },
            WPPartSample("titleOnly") { WPEmptyView(title) },
            WPPartSample("message") { WPEmptyView(title, message: message) },
            WPPartSample("pressed") { full.environment(\.wpShowsPressed, true) },
            WPPartSample("off") { full.disabled(true) },
            WPPartSample("long") { WPEmptyView(long, message: long, action: add) }
        ]
    }
}
#endif
