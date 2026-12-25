#if DEBUG
import SwiftUI

extension WPSamples {
    static func ring(_ language: WPSampleLanguage) -> [WPPartSample] {
        let name = language.text("Orbit", "مدار")
        let long = language.text("Orbit, the very patient paperwork helper", "مدار، مساعد الأوراق الصبور جدا")
        return [
            WPPartSample("empty") { ringed(name, .progress(0)) },
            WPPartSample("part") { ringed(name, .progress(0.64)) },
            WPPartSample("nearly") { ringed(name, .progress(0.92)) },
            WPPartSample("done") { ringed(name, .progress(1)) },
            WPPartSample("needsYou") { ringed(name, .needsYou) },
            WPPartSample("long") { ringed(long, .progress(0.3)) }
        ]
    }

    private static func ringed(_ label: Text, _ state: WPRingState) -> some View {
        WPRing(label, state: state) {
            ZStack {
                WPColor.lilac.color
                Image(systemName: "sparkles")
                    .foregroundStyle(WPColor.onTint.color)
            }
        }
    }
}
#endif
