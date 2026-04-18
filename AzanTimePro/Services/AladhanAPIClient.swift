import Foundation

struct AladhanAPIClient {
    private let baseURL = "https://api.aladhan.com/v1"

    func fetchTimings(
        date: Date,
        latitude: Double,
        longitude: Double,
        method: Int
    ) async throws -> PrayerDay {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy"
        let dateString = formatter.string(from: date)

        let urlString = "\(baseURL)/timings/\(dateString)?latitude=\(latitude)&longitude=\(longitude)&method=\(method)"
        guard let url = URL(string: urlString) else {
            throw AladhanError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw AladhanError.requestFailed
        }

        let decoded = try JSONDecoder().decode(AladhanResponse.self, from: data)
        return decoded.toPrayerDay(date: date)
    }
}

enum AladhanError: Error {
    case invalidURL
    case requestFailed
    case decodingFailed
}

private struct AladhanResponse: Decodable {
    let data: AladhanData

    struct AladhanData: Decodable {
        let timings: AladhanTimings
    }

    struct AladhanTimings: Decodable {
        let Fajr: String
        let Sunrise: String
        let Dhuhr: String
        let Asr: String
        let Maghrib: String
        let Isha: String
    }

    func toPrayerDay(date: Date) -> PrayerDay {
        let cal = Calendar.current
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"

        func parseTime(_ timeString: String) -> Date? {
            let cleaned = timeString.components(separatedBy: " ").first ?? timeString
            guard let time = formatter.date(from: cleaned) else { return nil }
            let timeComponents = cal.dateComponents([.hour, .minute], from: time)
            return cal.date(bySettingHour: timeComponents.hour ?? 0,
                           minute: timeComponents.minute ?? 0,
                           second: 0,
                           of: date)
        }

        var times: [Prayer: Date] = [:]
        times[.fajr] = parseTime(data.timings.Fajr)
        times[.sunrise] = parseTime(data.timings.Sunrise)
        times[.dhuhr] = parseTime(data.timings.Dhuhr)
        times[.asr] = parseTime(data.timings.Asr)
        times[.maghrib] = parseTime(data.timings.Maghrib)
        times[.isha] = parseTime(data.timings.Isha)

        return PrayerDay(date: date, times: times)
    }
}
