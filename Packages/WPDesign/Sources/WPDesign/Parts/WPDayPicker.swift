import SwiftUI

/// Chooses one day from a month. Days before `earliest` are faint and cannot be chosen.
public struct WPDayPicker: View {
    @Environment(\.calendar) private var calendar
    @Environment(\.locale) private var locale

    private let title: Text
    private let today: Date
    private let earliest: Date?
    private let cancel: () -> Void
    private let set: (Date) -> Void
    @State private var chosen: Date?
    @State private var turned = 0

    public init(
        _ title: Text,
        chosen: Date? = nil,
        today: Date,
        earliest: Date? = nil,
        cancel: @escaping () -> Void,
        set: @escaping (Date) -> Void
    ) {
        self.title = title
        self.today = today
        self.earliest = earliest
        self.cancel = cancel
        self.set = set
        _chosen = State(initialValue: chosen)
    }

    private var month: WPMonth {
        WPMonth(containing: chosen ?? today, calendar: calendar).moved(by: turned)
    }

    public var body: some View {
        WPPickerCard(title: title, subtitle: subtitle, canSet: chosen != nil, cancel: cancel, set: apply) {
            VStack(spacing: WPSpace.small) {
                header
                grid
            }
            // Seven columns hold two digits only up to this size, as in the system calendar.
            .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
        }
        .sensoryFeedback(.selection, trigger: chosen)
    }

    private var subtitle: Text {
        guard let chosen else { return Text("Pick a day", bundle: .module) }
        return Text(chosen, format: style.weekday(.abbreviated).day().month(.wide).year())
    }

    private var style: Date.FormatStyle {
        Date.FormatStyle(locale: locale, calendar: calendar, timeZone: calendar.timeZone)
    }

    private func apply() {
        if let chosen { set(chosen) }
    }

    private var header: some View {
        HStack(spacing: WPSpace.small) {
            Text(month.first, format: style.month(.wide).year())
                .wpText(.bodyStrong)
                .foregroundStyle(WPColor.ink.color)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading, WPSpace.small)
            turn(Text("Previous month", bundle: .module), systemImage: "chevron.backward", by: -1)
                .disabled(isFirstMonth)
            turn(Text("Next month", bundle: .module), systemImage: "chevron.forward", by: 1)
        }
    }

    private var isFirstMonth: Bool {
        guard let earliest else { return false }
        return month.first <= earliest
    }

    /// The month shown follows the chosen day, so turning counts from it.
    private func turn(_ label: Text, systemImage: String, by months: Int) -> some View {
        Button {
            turned += months
        } label: {
            Image(systemName: systemImage)
                .wpText(.bodyStrong)
                .foregroundStyle(WPColor.ink.color)
                .frame(width: WPSize.touch, height: WPSize.touch)
        }
        .buttonStyle(WPPressStyle())
        .accessibilityLabel(label)
    }

    private var grid: some View {
        let columns = Array(repeating: GridItem(.flexible(), spacing: 0), count: 7)
        return LazyVGrid(columns: columns, spacing: 0) {
            ForEach(Array(month.weekdays.enumerated()), id: \.offset) { _, word in
                Text(verbatim: word)
                    .wpText(.captionStrong)
                    .foregroundStyle(WPColor.mutedInk.color)
                    .frame(minHeight: WPSize.smallButton)
                    .accessibilityHidden(true)
            }
            ForEach(0 ..< month.blanks, id: \.self) { _ in
                Color.clear.frame(height: WPSize.touch)
            }
            ForEach(month.days, id: \.self) { day in
                cell(day)
            }
        }
    }

    private func cell(_ day: Date) -> some View {
        let isChosen = chosen.map { calendar.isDate($0, inSameDayAs: day) } ?? false
        let isToday = calendar.isDate(today, inSameDayAs: day)
        let isPast = earliest.map { day < calendar.startOfDay(for: $0) } ?? false
        let shape = RoundedRectangle(cornerRadius: WPCorner.day, style: .continuous)
        return Button {
            // Keeps the shown month when the first tap moves the anchor from today.
            turned = 0
            chosen = day
        } label: {
            Text(verbatim: calendar.component(.day, from: day).formatted(.number.locale(locale)))
                .wpText(.secondary)
                .foregroundStyle(isChosen ? WPColor.onMain.color : WPColor.ink.color)
                .frame(maxWidth: .infinity, minHeight: WPSize.touch)
                .background(isChosen ? WPColor.main.color : .clear, in: shape)
                .overlay {
                    if isToday, !isChosen {
                        Circle().strokeBorder(WPColor.ink.color, lineWidth: WPSize.edge)
                    }
                }
        }
        .buttonStyle(WPPressStyle())
        .disabled(isPast)
        .accessibilityLabel(Text(day, format: style.weekday(.wide).day().month(.wide)))
        .accessibilityAddTraits(isChosen ? .isSelected : [])
    }
}
