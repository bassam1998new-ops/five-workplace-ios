#if DEBUG
import SwiftUI

/// Shows every part in every state, by day and night, in English and Arabic, at any text size.
/// Only debug builds have it, so its own few words stay in English.
public struct WPPartsGallery: View {
    @State private var path: [WPPart]
    @State private var look = WPGalleryLook()

    public init(opening part: WPPart? = nil) {
        _path = State(initialValue: part.map { [$0] } ?? [])
    }

    public var body: some View {
        NavigationStack(path: $path) {
            List(WPPart.allCases) { part in
                NavigationLink(value: part) {
                    Text(verbatim: part.rawValue)
                }
            }
            .navigationTitle(Text(verbatim: "Parts"))
            .navigationDestination(for: WPPart.self) { part in
                WPPartPage(part: part, look: $look)
            }
        }
    }
}

private struct WPGalleryLook {
    var language = Locale.current.language.languageCode == .arabic ? WPSampleLanguage.arabic : .english
    var isNight = false
    var usesLargestText = false
    var bars = WPBarLook.automatic
}

private struct WPPartPage: View {
    @Environment(\.dynamicTypeSize) private var phoneTextSize
    let part: WPPart
    @Binding var look: WPGalleryLook

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: WPSpace.page) {
                ForEach(part.samples(in: look.language)) { sample in
                    VStack(alignment: .leading, spacing: WPSpace.small) {
                        Text(verbatim: sample.id)
                            .wpText(.caption)
                            .foregroundStyle(WPColor.mutedInk.color)
                        sample.content
                    }
                    .accessibilityElement(children: .contain)
                    .accessibilityIdentifier("sample.\(sample.id)")
                }
            }
            .padding(WPSpace.page)
            .frame(maxWidth: .infinity, alignment: .leading)
            .environment(\.locale, look.language.locale)
            .environment(\.layoutDirection, look.language.direction)
            .environment(\.dynamicTypeSize, look.usesLargestText ? .accessibility5 : phoneTextSize)
            .environment(\.wpBarLook, look.bars)
        }
        .background(WPColor.page.color)
        .navigationTitle(Text(verbatim: part.rawValue))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) { options }
        }
        .preferredColorScheme(look.isNight ? .dark : .light)
    }

    private var options: some View {
        Menu {
            Toggle(isOn: $look.isNight) { Text(verbatim: "Night") }
            Toggle(isOn: $look.usesLargestText) { Text(verbatim: "Largest text") }
            Picker(selection: $look.language) {
                Text(verbatim: "English").tag(WPSampleLanguage.english)
                Text(verbatim: "Arabic").tag(WPSampleLanguage.arabic)
            } label: {
                Text(verbatim: "Language")
            }
            Picker(selection: $look.bars) {
                ForEach(WPBarLook.allCases, id: \.self) { bars in
                    Text(verbatim: bars.rawValue).tag(bars)
                }
            } label: {
                Text(verbatim: "Bars")
            }
        } label: {
            Label {
                Text(verbatim: "Look")
            } icon: {
                Image(systemName: "slider.horizontal.3")
            }
        }
    }
}
#endif
