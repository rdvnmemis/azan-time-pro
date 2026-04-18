import SwiftUI

struct PrayerRowView: View {
    let prayer: Prayer
    let time: Date?
    var isNext: Bool = false

    private var timeString: String {
        guard let time else { return "--:--" }
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: time)
    }

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: prayer.iconName)
                .font(.title2)
                .foregroundStyle(isNext ? .green : .secondary)
                .frame(width: 36)

            VStack(alignment: .leading, spacing: 2) {
                Text(prayer.displayName)
                    .font(.body.weight(isNext ? .bold : .regular))
                Text(prayer.arabicName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(timeString)
                .font(.system(.title3, design: .monospaced))
                .foregroundStyle(isNext ? .green : .primary)
        }
        .padding(.vertical, 8)
        .listRowBackground(isNext ? Color.green.opacity(0.08) : nil)
    }
}

#Preview {
    List {
        PrayerRowView(prayer: .fajr, time: Date(), isNext: true)
        PrayerRowView(prayer: .dhuhr, time: Date())
        PrayerRowView(prayer: .asr, time: Date())
    }
    .listStyle(.plain)
}
