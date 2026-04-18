import XCTest
import CoreLocation
@testable import AzanTimePro

final class PrayerTimeServiceTests: XCTestCase {
    let service = PrayerTimeService()

    func testOfflineCalculationReturnsAllPrayers() {
        let istanbul = CLLocationCoordinate2D(latitude: 41.0082, longitude: 28.9784)
        let date = Date()

        let result = service.calculatePrayerTimes(
            for: date,
            coordinate: istanbul,
            method: .turkey,
            madhab: .hanafi
        )

        XCTAssertNotNil(result, "Should return a PrayerDay")
        guard let prayerDay = result else { return }

        for prayer in Prayer.allCases {
            XCTAssertNotNil(prayerDay.time(for: prayer), "\(prayer.displayName) time should not be nil")
        }
    }

    func testPrayerTimesAreChronological() {
        let mecca = CLLocationCoordinate2D(latitude: 21.4225, longitude: 39.8262)
        let date = Date()

        guard let prayerDay = service.calculatePrayerTimes(
            for: date,
            coordinate: mecca,
            method: .ummAlQura,
            madhab: .shafi
        ) else {
            XCTFail("Should calculate prayer times for Mecca")
            return
        }

        let orderedPrayers: [Prayer] = [.fajr, .sunrise, .dhuhr, .asr, .maghrib, .isha]
        var previousTime: Date?

        for prayer in orderedPrayers {
            guard let time = prayerDay.time(for: prayer) else {
                XCTFail("\(prayer.displayName) time should exist")
                continue
            }
            if let prev = previousTime {
                XCTAssertTrue(time > prev, "\(prayer.displayName) should be after the previous prayer")
            }
            previousTime = time
        }
    }

    func testNextPrayerReturnsCorrectPrayer() {
        let coords = CLLocationCoordinate2D(latitude: 41.0082, longitude: 28.9784)
        let date = Date()

        guard let prayerDay = service.calculatePrayerTimes(
            for: date,
            coordinate: coords,
            method: .turkey,
            madhab: .hanafi
        ) else {
            XCTFail("Should calculate prayer times")
            return
        }

        if let fajrTime = prayerDay.time(for: .fajr) {
            let beforeFajr = fajrTime.addingTimeInterval(-3600)
            let next = prayerDay.nextPrayer(after: beforeFajr)
            XCTAssertEqual(next?.prayer, .fajr, "Next prayer before Fajr should be Fajr")
        }
    }

    func testDifferentMethodsProduceDifferentTimes() {
        let coords = CLLocationCoordinate2D(latitude: 51.5074, longitude: -0.1278)
        let date = Date()

        let mwl = service.calculatePrayerTimes(for: date, coordinate: coords, method: .muslimWorldLeague, madhab: .shafi)
        let karachi = service.calculatePrayerTimes(for: date, coordinate: coords, method: .karachi, madhab: .shafi)

        XCTAssertNotNil(mwl)
        XCTAssertNotNil(karachi)

        let mwlFajr = mwl?.time(for: .fajr)
        let karachiFajr = karachi?.time(for: .fajr)

        if let t1 = mwlFajr, let t2 = karachiFajr {
            XCTAssertNotEqual(t1, t2, "Different methods should produce different Fajr times")
        }
    }
}
