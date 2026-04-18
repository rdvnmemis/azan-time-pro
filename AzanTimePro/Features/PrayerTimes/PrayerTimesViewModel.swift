import Foundation
import CoreLocation

@Observable
final class PrayerTimesViewModel {
    var locationService: LocationService?
    var todayPrayers: PrayerDay?
    var nextPrayer: (prayer: Prayer, time: Date)?
    var isLoading = false

    private let prayerTimeService = PrayerTimeService()

    @ObservationIgnored
    private var calculationMethod: CalculationMethodOption {
        let raw = UserDefaults.standard.string(forKey: AppStorageKeys.calculationMethod) ?? ""
        return CalculationMethodOption(rawValue: raw) ?? .muslimWorldLeague
    }

    @ObservationIgnored
    private var madhab: MadhabOption {
        let raw = UserDefaults.standard.string(forKey: AppStorageKeys.madhab) ?? ""
        return MadhabOption(rawValue: raw) ?? .shafi
    }

    @ObservationIgnored
    private var preferOnline: Bool {
        UserDefaults.standard.bool(forKey: AppStorageKeys.preferOnline)
    }

    func loadPrayerTimes() async {
        guard let location = locationService?.currentLocation else {
            locationService?.requestPermission()
            locationService?.requestLocation()

            try? await Task.sleep(for: .seconds(2))
            guard let location = locationService?.currentLocation else { return }
            await calculateTimes(for: location.coordinate)
            return
        }
        await calculateTimes(for: location.coordinate)
    }

    private func calculateTimes(for coordinate: CLLocationCoordinate2D) async {
        isLoading = true
        let today = Date()

        todayPrayers = await prayerTimeService.getPrayerTimes(
            for: today,
            coordinate: coordinate,
            method: calculationMethod,
            madhab: madhab,
            preferOnline: preferOnline
        )

        nextPrayer = todayPrayers?.nextPrayer(after: today)

        if nextPrayer == nil, let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: today) {
            let tomorrowPrayers = await prayerTimeService.getPrayerTimes(
                for: tomorrow,
                coordinate: coordinate,
                method: calculationMethod,
                madhab: madhab,
                preferOnline: preferOnline
            )
            nextPrayer = tomorrowPrayers?.nextPrayer(after: today)
        }

        let athanEnabled = UserDefaults.standard.bool(forKey: AppStorageKeys.athanEnabled)
        if let todayPrayers {
            await NotificationService.shared.schedulePrayerNotifications(for: todayPrayers, athanEnabled: athanEnabled)
        }

        isLoading = false
    }
}
