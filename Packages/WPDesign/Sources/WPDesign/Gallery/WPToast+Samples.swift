#if DEBUG
import SwiftUI

extension WPSamples {
    static func toast(_ language: WPSampleLanguage) -> [WPPartSample] {
        let sent = language.string("Approved", "تمت الموافقة")
        let long = language.string(
            "The welcome page went back to Pip with your notes and both languages",
            "أعيدت صفحة الترحيب إلى بيبو مع ملاحظاتك وباللغتين"
        )
        return [
            WPPartSample("plain") { WPToastView(toast: WPToast(sent)) {} },
            WPPartSample("undo") { WPToastView(toast: WPToast(sent, undo: {})) {} },
            WPPartSample("long") { WPToastView(toast: WPToast(long, undo: {})) {} },
            WPPartSample("live") {
                WPSampleState(WPToast?.none) { toast in
                    WPButton(language.text("Show toast", "عرض التنبيه"), kind: .quiet) {
                        toast.wrappedValue = WPToast(sent, undo: {})
                    }
                    .frame(maxWidth: .infinity, minHeight: 160, alignment: .top)
                    .wpToast(toast)
                }
            }
        ]
    }
}
#endif
