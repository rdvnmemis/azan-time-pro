import SwiftUI
import SwiftData

@main
struct AzanTimeProApp: App {
    @State private var locationService = LocationService()
    @State private var prayerTimeService = PrayerTimeService()
    @State private var quranService = QuranService()
    @State private var audioService = AudioService()

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environment(locationService)
                .environment(prayerTimeService)
                .environment(quranService)
                .environment(audioService)
        }
        .modelContainer(PersistenceService.sharedModelContainer)
    }
}
