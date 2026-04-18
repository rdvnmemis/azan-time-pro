import Foundation
import CoreLocation
import Adhan

@Observable
final class PrayerTimeService {
    private let apiClient = AladhanAPIClient()

    func calculatePrayerTimes(
        for date: Date,
        coordinate: CLLocationCoordinate2D,
        method: CalculationMethodOption,
        madhab: MadhabOption
    ) -> PrayerDay? {
        let cal = Calendar.current
        let components = cal.dateComponents([.year, .month, .day], from: date)

        var params = method.adhanMethod.params
        params.madhab = madhab.adhanMadhab

        let coordinates = Coordinates(latitude: coordinate.latitude, longitude: coordinate.longitude)

        guard let prayerTimes = PrayerTimes(
            coordinates: coordinates,
            date: components,
            calculationParameters: params
        ) else {
            return nil
        }

        var times: [Prayer: Date] = [:]
        times[.fajr] = prayerTimes.fajr
        times[.sunrise] = prayerTimes.sunrise
        times[.dhuhr] = prayerTimes.dhuhr
        times[.asr] = prayerTimes.asr
        times[.maghrib] = prayerTimes.maghrib
        times[.isha] = prayerTimes.isha

        return PrayerDay(date: date, times: times)
    }

    func fetchOnlinePrayerTimes(
        for date: Date,
        coordinate: CLLocationCoordinate2D,
        method: CalculationMethodOption
    ) async throws -> PrayerDay {
        try await apiClient.fetchTimings(
            date: date,
            latitude: coordinate.latitude,
            longitude: coordinate.longitude,
            method: method.aladhanMethodId
        )
    }

    func getPrayerTimes(
        for date: Date,
        coordinate: CLLocationCoordinate2D,
        method: CalculationMethodOption,
        madhab: MadhabOption,
        preferOnline: Bool = false
    ) async -> PrayerDay? {
        if !preferOnline, let offline = calculatePrayerTimes(
            for: date,
            coordinate: coordinate,
            method: method,
            madhab: madhab
        ) {
            return offline
        }

        if let online = try? await fetchOnlinePrayerTimes(
            for: date,
            coordinate: coordinate,
            method: method
        ) {
            return online
        }

        return calculatePrayerTimes(for: date, coordinate: coordinate, method: method, madhab: madhab)
    }
}
