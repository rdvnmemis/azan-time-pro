import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            Tab("Prayers", systemImage: "clock") {
                PrayerTimesView()
            }

            Tab("Quran", systemImage: "book") {
                SurahListView()
            }

            Tab("Duas", systemImage: "hands.sparkles") {
                DuaListView()
            }

            Tab("Tasbih", systemImage: "circle.circle") {
                TasbihView()
            }

            Tab("Settings", systemImage: "gearshape") {
                SettingsView()
            }
        }
        .tint(.green)
    }
}

#Preview {
    RootTabView()
        .environment(LocationService())
        .environment(PrayerTimeService())
        .environment(QuranService())
        .environment(AudioService())
}
