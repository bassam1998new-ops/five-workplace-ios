import SwiftUI

/// The content of one row of a list. The page wraps it in a `Button` or a `NavigationLink`.
public struct WPListRow<Leading: View, Trailing: View>: View {
    @Environment(\.dynamicTypeSize) private var textSize

    private let title: Text
    private let subtitle: Text?
    private let showsChevron: Bool
    private let isDone: Bool
    private let leading: Leading
    private let trailing: Trailing

    public init(
        _ title: Text,
        subtitle: Text? = nil,
        showsChevron: Bool = false,
        isDone: Bool = false,
        @ViewBuilder leading: () -> Leading,
        @ViewBuilder trailing: () -> Trailing
    ) {
        self.title = title
        self.subtitle = subtitle
        self.showsChevron = showsChevron
        self.isDone = isDone
        self.leading = leading()
        self.trailing = trailing()
    }

    public var body: some View {
        HStack(spacing: WPSpace.medium) {
            leading
            // Side by side, large text would squeeze the title into a column of single words.
            if textSize.isAccessibilitySize {
                VStack(alignment: .leading, spacing: WPSpace.small) {
                    texts
                    trailing
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            } else {
                texts.frame(maxWidth: .infinity, alignment: .leading)
                trailing
            }
            if showsChevron {
                chevron
            }
        }
        .padding(.vertical, WPSpace.small)
        .frame(minHeight: WPSize.row)
        .contentShape(.rect)
    }

    private var texts: some View {
        VStack(alignment: .leading, spacing: WPSpace.tiny) {
            title
                .strikethrough(isDone)
                .wpText(.bodyStrong)
                .foregroundStyle(WPColor.ink.color)
                .accessibilityValue(isDone ? Text("Done", bundle: .module) : Text(verbatim: ""))
            if let subtitle {
                subtitle
                    .wpText(.secondary)
                    .foregroundStyle(WPColor.mutedInk.color)
            }
        }
        .multilineTextAlignment(.leading)
        .fixedSize(horizontal: false, vertical: true)
    }

    private var chevron: some View {
        Image(systemName: "chevron.forward")
            .wpText(.captionStrong)
            .foregroundStyle(WPColor.mutedInk.color)
            .accessibilityHidden(true)
    }
}

public extension WPListRow where Leading == EmptyView {
    init(
        _ title: Text,
        subtitle: Text? = nil,
        showsChevron: Bool = false,
        isDone: Bool = false,
        @ViewBuilder trailing: () -> Trailing
    ) {
        self.init(
            title,
            subtitle: subtitle,
            showsChevron: showsChevron,
            isDone: isDone,
            leading: { EmptyView() },
            trailing: trailing
        )
    }
}

public extension WPListRow where Trailing == EmptyView {
    init(
        _ title: Text,
        subtitle: Text? = nil,
        showsChevron: Bool = false,
        isDone: Bool = false,
        @ViewBuilder leading: () -> Leading
    ) {
        self.init(
            title,
            subtitle: subtitle,
            showsChevron: showsChevron,
            isDone: isDone,
            leading: leading,
            trailing: { EmptyView() }
        )
    }
}

public extension WPListRow where Leading == EmptyView, Trailing == EmptyView {
    init(_ title: Text, subtitle: Text? = nil, showsChevron: Bool = false, isDone: Bool = false) {
        self.init(
            title,
            subtitle: subtitle,
            showsChevron: showsChevron,
            isDone: isDone,
            leading: { EmptyView() },
            trailing: { EmptyView() }
        )
    }
}

/// The small tinted square with an icon at the start of a row.
public struct WPRowIcon: View {
    private let systemImage: String
    private let tint: WPTint

    public init(systemImage: String, tint: WPTint) {
        self.systemImage = systemImage
        self.tint = tint
    }

    public var body: some View {
        Image(systemName: systemImage)
            .font(.system(size: 15, weight: .semibold))
            .foregroundStyle(WPColor.onTint.color)
            .frame(width: WPSize.rowIcon, height: WPSize.rowIcon)
            .background(tint.fill.color, in: .rect(cornerRadius: WPCorner.icon, style: .continuous))
            .accessibilityHidden(true)
    }
}
