import SwiftUI

/// A time of day, kept as plain numbers.
public struct WPTime: Equatable, Sendable {
    /// From 0 to 23.
    public var hour: Int
    /// From 0 to 59.
    public var minute: Int

    public init(hour: Int, minute: Int) {
        self.hour = hour
        self.minute = minute
    }

    /// The hour on a 12-hour clock, from 1 to 12.
    var clockHour: Int {
        get { (hour + 11) % 12 + 1 }
        set { hour = newValue % 12 + (isAfternoon ? 12 : 0) }
    }

    var isAfternoon: Bool {
        get { hour >= 12 }
        set { hour = hour % 12 + (newValue ? 12 : 0) }
    }
}

/// Chooses a time on wheels, in steps of five minutes.
public struct WPTimePicker: View {
    @Environment(\.calendar) private var calendar
    @Environment(\.locale) private var locale

    private let title: Text
    private let note: Text?
    private let cancel: () -> Void
    private let set: (WPTime) -> Void
    @State private var time: WPTime

    public init(
        _ title: Text,
        time: WPTime,
        note: Text? = nil,
        cancel: @escaping () -> Void,
        set: @escaping (WPTime) -> Void
    ) {
        self.title = title
        self.note = note
        self.cancel = cancel
        self.set = set
        _time = State(initialValue: time)
    }

    public var body: some View {
        WPPickerCard(title: title, subtitle: nil, canSet: true, cancel: cancel, set: { set(time) }, content: {
            VStack(alignment: .leading, spacing: WPSpace.small) {
                wheels
                if let note {
                    note
                        .wpText(.secondary)
                        .foregroundStyle(WPColor.mutedInk.color)
                        .padding(.horizontal, WPSpace.small)
                }
            }
        })
    }

    private var wheels: some View {
        HStack(spacing: 0) {
            wheel(Text("Hour", bundle: .module), selection: $time.clockHour, values: Array(1 ... 12)) {
                Text(verbatim: $0.formatted(.number.locale(locale)))
            }
            wheel(Text("Minute", bundle: .module), selection: $time.minute, values: minutes) {
                Text(verbatim: $0.formatted(.number.precision(.integerLength(2)).locale(locale)))
            }
            wheel(Text("Morning or afternoon", bundle: .module), selection: $time.isAfternoon, values: [false, true]) {
                Text(verbatim: $0 ? calendar.pmSymbol : calendar.amSymbol)
            }
        }
        // Hours come before minutes in every language.
        .environment(\.layoutDirection, .leftToRight)
    }

    /// Steps of five, and the minute it already has.
    private var minutes: [Int] {
        Set(stride(from: 0, to: 60, by: 5)).union([time.minute]).sorted()
    }

    private func wheel<Value: Hashable>(
        _ label: Text,
        selection: Binding<Value>,
        values: [Value],
        name: @escaping (Value) -> Text
    ) -> some View {
        Picker(selection: selection) {
            ForEach(values, id: \.self) { value in
                name(value).tag(value)
            }
        } label: {
            label
        }
        .pickerStyle(.wheel)
        .accessibilityLabel(label)
    }
}
