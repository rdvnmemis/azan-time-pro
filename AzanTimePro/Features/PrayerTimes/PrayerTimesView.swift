import SwiftUI

struct PrayerTimesView: View {
    @Environment(LocationService.self) private var locationService
    @State private var viewModel = PrayerTimesViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                headerSection
                prayerListSection
            }
            .navigationTitle("Prayer Times")
            .task {
                viewModel.locationService = locationService
                await viewModel.loadPrayerTimes()
            }
            .refreshable {
                await viewModel.loadPrayerTimes()
            }
        }
    }

    private var headerSection: some View {
        VStack(spacing: 8) {
            if let prayerDay = viewModel.todayPrayers {
                Text(prayerDay.hijriDateString)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            HStack {
                Image(systemName: "location.fill")
                    .foregroundStyle(.green)
                Text(locationService.locationName)
                    .font(.headline)
            }

            if let next = viewModel.nextPrayer {
                NextPrayerCountdown(prayer: next.prayer, time: next.time)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.ultraThinMaterial)
    }

    private var prayerListSection: some View {
        List {
            if let prayerDay = viewModel.todayPrayers {
                ForEach(Prayer.allCases) { prayer in
                    PrayerRowView(
                        prayer: prayer,
                        time: prayerDay.time(for: prayer),
                        isNext: viewModel.nextPrayer?.prayer == prayer
                    )
                }
            } else if viewModel.isLoading {
                ProgressView("Calculating prayer times...")
                    .frame(maxWidth: .infinity, alignment: .center)
                    .listRowSeparator(.hidden)
            } else {
                ContentUnavailableView(
                    "Location Required",
                    systemImage: "location.slash",
                    description: Text("Enable location services to calculate prayer times.")
                )
                .listRowSeparator(.hidden)
            }
        }
        .listStyle(.plain)
    }
}

private struct NextPrayerCountdown: View {
    let prayer: Prayer
    let time: Date

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            let remaining = time.timeIntervalSince(context.date)
            if remaining > 0 {
                VStack(spacing: 4) {
                    Text("Next: \(prayer.displayName)")
                        .font(.title3.bold())
                    Text(formatTimeRemaining(remaining))
                        .font(.system(.largeTitle, design: .monospaced, weight: .bold))
                        .foregroundStyle(.green)
                }
            } else {
                Text("\(prayer.displayName) time has arrived")
                    .font(.title3.bold())
                    .foregroundStyle(.green)
            }
        }
        .padding(.vertical, 8)
    }

    private func formatTimeRemaining(_ interval: TimeInterval) -> String {
        let hours = Int(interval) / 3600
        let minutes = (Int(interval) % 3600) / 60
        let seconds = Int(interval) % 60
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }
}

#Preview {
    PrayerTimesView()
        .environment(LocationService())
        .environment(PrayerTimeService())
}
