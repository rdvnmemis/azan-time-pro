import SwiftUI

struct SettingsView: View {
    @AppStorage(AppStorageKeys.calculationMethod) private var calculationMethod = CalculationMethodOption.muslimWorldLeague.rawValue
    @AppStorage(AppStorageKeys.madhab) private var madhab = MadhabOption.shafi.rawValue
    @AppStorage(AppStorageKeys.athanEnabled) private var athanEnabled = true
    @AppStorage(AppStorageKeys.notificationsEnabled) private var notificationsEnabled = true
    @AppStorage(AppStorageKeys.preferOnline) private var preferOnline = false

    @Environment(AudioService.self) private var audioService
    @State private var notificationPermissionGranted = false

    var body: some View {
        NavigationStack {
            Form {
                prayerCalculationSection
                notificationSection
                dataSourceSection
                aboutSection
            }
            .navigationTitle("Settings")
            .task {
                let settings = await UNUserNotificationCenter.current().notificationSettings()
                notificationPermissionGranted = settings.authorizationStatus == .authorized
            }
        }
    }

    private var prayerCalculationSection: some View {
        Section("Prayer Calculation") {
            Picker("Method", selection: $calculationMethod) {
                ForEach(CalculationMethodOption.allCases) { method in
                    Text(method.displayName).tag(method.rawValue)
                }
            }
            .pickerStyle(.navigationLink)

            Picker("Madhab (Asr)", selection: $madhab) {
                ForEach(MadhabOption.allCases) { option in
                    Text(option.displayName).tag(option.rawValue)
                }
            }
            .pickerStyle(.navigationLink)
        }
    }

    private var notificationSection: some View {
        Section("Notifications") {
            Toggle("Prayer Notifications", isOn: $notificationsEnabled)
                .onChange(of: notificationsEnabled) { _, newValue in
                    if newValue {
                        Task {
                            notificationPermissionGranted = await NotificationService.shared.requestAuthorization()
                        }
                    } else {
                        NotificationService.shared.removeAllNotifications()
                    }
                }

            if notificationsEnabled {
                Toggle("Athan Sound", isOn: $athanEnabled)

                if athanEnabled {
                    HStack {
                        Text("Preview Athan")
                        Spacer()
                        Button {
                            if audioService.isPlaying {
                                audioService.stopAthan()
                            } else {
                                audioService.playAthan()
                            }
                        } label: {
                            Image(systemName: audioService.isPlaying ? "stop.circle.fill" : "play.circle.fill")
                                .font(.title2)
                                .foregroundStyle(.green)
                        }
                    }
                }

                if !notificationPermissionGranted {
                    HStack {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundStyle(.yellow)
                        Text("Notifications are disabled in Settings.")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
    }

    private var dataSourceSection: some View {
        Section("Data Source") {
            Toggle("Prefer Online API", isOn: $preferOnline)
            if preferOnline {
                Text("Prayer times will be fetched from Aladhan API when possible.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            } else {
                Text("Prayer times are calculated offline using the Adhan library.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var aboutSection: some View {
        Section("About") {
            HStack {
                Text("Version")
                Spacer()
                Text("1.0.0")
                    .foregroundStyle(.secondary)
            }
            HStack {
                Text("App")
                Spacer()
                Text("Azan Time Pro")
                    .foregroundStyle(.secondary)
            }
        }
    }
}

import UserNotifications

#Preview {
    SettingsView()
        .environment(AudioService())
}
