#if DEBUG
import SwiftUI

extension WPSamples {
    static func bubble(_ language: WPSampleLanguage) -> [WPPartSample] {
        let name = language.string("Zuzu", "زوزو")
        let hello = language.string("Are we still on for two?", "هل ما زال موعدنا في الثانية؟")
        let yes = language.string("Yes, see you there", "نعم، أراك هناك")
        let long = language.string(
            "I moved the notes into the shared folder, fixed the dates and added the two questions we still have.",
            "نقلت الملاحظات إلى المجلد المشترك وصححت التواريخ وأضفت السؤالين اللذين ما زالا بلا إجابة."
        )
        let reply = WPReply(sender: name, text: hello)
        let reactions = [WPReaction("👍", count: 2), WPReaction("🎉", count: 1)]
        return [
            WPPartSample("own") { WPBubble(yes, isOwn: true) },
            WPPartSample("others") { WPBubble(hello, isOwn: false, sender: name) },
            WPPartSample("noName") { WPBubble(hello, isOwn: false) },
            WPPartSample("reply") { WPBubble(yes, isOwn: false, sender: name, reply: reply) },
            WPPartSample("ownReply") { WPBubble(yes, isOwn: true, reply: reply) },
            WPPartSample("reactions") { WPBubble(hello, isOwn: false, sender: name, reactions: reactions) },
            WPPartSample("ownReactions") { WPBubble(yes, isOwn: true, reactions: reactions) },
            WPPartSample("sending") { WPBubble(yes, isOwn: true, delivery: .sending) },
            WPPartSample("failed") { WPBubble(yes, isOwn: true, delivery: .failed(retry: {})) },
            WPPartSample("long") { WPBubble(long, isOwn: false, sender: name) },
            WPPartSample("arabicInEnglish") {
                WPBubble("الملف جاهز، راجعه مع Zuzu من فضلك.", isOwn: false, sender: name)
            },
            WPPartSample("englishInArabic") {
                WPBubble("The file is ready, please check it with زوزو.", isOwn: true)
            }
        ]
    }
}
#endif
