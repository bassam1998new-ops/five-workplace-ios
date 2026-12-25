#if DEBUG
import SwiftUI

extension WPSamples {
    static func swipeRow(_ language: WPSampleLanguage) -> [WPPartSample] {
        [WPPartSample("rows") { WPSwipeSampleList(language: language) }]
    }
}

private struct WPSwipeSampleList: View {
    /// Room for the three rows, which grow with the text.
    @ScaledMetric(relativeTo: .body) var height: CGFloat = 320
    let language: WPSampleLanguage

    var body: some View {
        List {
            WPListRow(language.text("Slide from the start", "اسحب من البداية"))
                .wpSwipeActions(leading: done)
            WPListRow(language.text("Slide from the end", "اسحب من النهاية"))
                .wpSwipeActions(trailing: [remove, later])
            WPListRow(language.text(
                "Slide either way, even when the title of a row is long",
                "اسحب من أي ناحية، حتى لو كان عنوان الصف طويلا"
            ))
            .wpSwipeActions(leading: done, trailing: [later])
        }
        .listStyle(.plain)
        .scrollDisabled(true)
        .frame(height: height)
    }

    private var done: WPSwipeAction {
        WPSwipeAction(
            id: "done",
            title: language.text("Done", "تم"),
            systemImage: "checkmark",
            tone: .positive
        ) {}
    }

    private var later: WPSwipeAction {
        WPSwipeAction(
            id: "later",
            title: language.text("Later", "لاحقا"),
            systemImage: "clock",
            tone: .neutral
        ) {}
    }

    private var remove: WPSwipeAction {
        WPSwipeAction(
            id: "remove",
            title: language.text("Delete", "حذف"),
            systemImage: "trash",
            tone: .danger
        ) {}
    }
}
#endif
