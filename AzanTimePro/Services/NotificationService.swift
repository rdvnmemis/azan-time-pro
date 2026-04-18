import Foundation
import UserNotifications

final class NotificationService {
    static let shared = NotificationService()
    private let center = UNUserNotificationCenter.current()

    private init() {}

    func requestAuthorization() async -> Bool {
        do {
            return try await center.requestAuthorization(options: [.alert, .sound, .badge])
        } catch {
            return false
        }
    }

    func schedulePrayerNotifications(for prayerDay: PrayerDay, athanEnabled: Bool) async {
        let pending = await center.pendingNotificationRequests()
        let existingIds = Set(pending.map(\.identifier))

        for prayer in Prayer.allCases where prayer.notifiable {
            guard let time = prayerDay.time(for: prayer) else { continue }
            guard time > Date.now else { continue }

            let identifier = notificationId(prayer: prayer, date: prayerDay.date)
            if existingIds.contains(identifier) { continue }

            let content = UNMutableNotificationContent()
            content.title = "Azan Time Pro"
            content.body = "\(prayer.displayName) (\(prayer.arabicName)) prayer time has arrived."
            content.categoryIdentifier = "PRAYER_ALERT"

            if athanEnabled {
                content.sound = UNNotificationSound(named: UNNotificationSoundName("athan.mp3"))
            } else {
                content.sound = .default
            }

            let calendar = Calendar.current
            let components = calendar.dateComponents([.year, .month, .day, .hour, .minute], from: time)
            let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)

            let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)
            try? await center.add(request)
        }
    }

    func scheduleMultipleDays(
        days: [PrayerDay],
        athanEnabled: Bool
    ) async {
        for day in days {
            await schedulePrayerNotifications(for: day, athanEnabled: athanEnabled)
        }
    }

    func removeAllNotifications() {
        center.removeAllPendingNotificationRequests()
    }

    private func notificationId(prayer: Prayer, date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyyMMdd"
        return "prayer_\(prayer.rawValue)_\(formatter.string(from: date))"
    }
}
