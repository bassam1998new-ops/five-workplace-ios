import SwiftUI
import Testing
@testable import WPDesign

struct MotionTests {
    @Test(arguments: WPMotion.allCases)
    func lessMotionReplacesEverySpringWithAShortFade(motion: WPMotion) {
        #expect(motion.animation(reduceMotion: true) == .easeOut(duration: 0.15))
        #expect(motion.animation(reduceMotion: false) != motion.animation(reduceMotion: true))
    }
}
