import Foundation

struct PrayerDay: Identifiable, Equatable {
    let id = UUID()
    let date: Date
    var times: [Prayer: Date]

    var hijriDateString: String {
        let calendar = Calendar(identifier: .islamicUmmAlQura)
        let formatter = DateFormatter()
        formatter.calendar = calendar
        formatter.dateStyle = .long
        return formatter.string(from: date)
    }

    func time(for prayer: Prayer) -> Date? {
        times[prayer]
    }

    func nextPrayer(after now: Date) -> (prayer: Prayer, time: Date)? {
        let upcoming = Prayer.allCases.compactMap { prayer -> (Prayer, Date)? in
            guard let time = times[prayer], time > now else { return nil }
            return (prayer, time)
        }
        return upcoming.min(by: { $0.1 < $1.1 })
    }
}
