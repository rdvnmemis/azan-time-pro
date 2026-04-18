# Azan Time Pro

A native iOS prayer-times app built with SwiftUI, targeting iPhone 17 Pro Max and iOS 17+.

## Features

- **Prayer Times** — Daily 5 prayer times with live countdown, offline Adhan algorithm + Aladhan API fallback
- **Athan Notifications** — Scheduled local notifications with custom athan sound for each prayer
- **Quran** — Browse 114 surahs with metadata
- **Duas** — Categorized collection of daily du'as (Arabic + transliteration + translation)
- **Tasbih Counter** — Digital tasbih with haptic feedback and session history

## Requirements

- macOS 14+ with Xcode 16+
- [XcodeGen](https://github.com/yonaskolb/XcodeGen)

## Quick Start

```bash
# 1. Install XcodeGen
brew install xcodegen

# 2. Generate the Xcode project
cd azan-time-pro
xcodegen generate

# 3. Open in Xcode
open AzanTimePro.xcodeproj

# 4. Select "iPhone 17 Pro Max" simulator and press ⌘R
```

## Architecture

- **Pattern:** MVVM with `@Observable` view models
- **UI:** SwiftUI with NavigationStack, TabView
- **Prayer Calculation:** [Adhan Swift](https://github.com/batoulapps/adhan-swift) (offline) + [Aladhan API](https://aladhan.com/prayer-times-api) (fallback)
- **Persistence:** SwiftData for tasbih sessions, UserDefaults for settings
- **Concurrency:** Swift async/await

## Project Structure

```
AzanTimePro/
├── App/            # @main entry, root TabView
├── Features/       # Feature modules (PrayerTimes, Quran, Duas, Tasbih, Settings)
├── Services/       # Shared services (Location, PrayerTime, Notification, Audio, etc.)
├── Models/         # Data models
├── Resources/      # Assets, JSON data, sounds, localization
└── Supporting/     # Info.plist, entitlements
```

## Adding Athan Sound

Drop your athan audio file (`.mp3` or `.caf`) into `AzanTimePro/Resources/Sounds/` and update the filename reference in `AudioService.swift` and `NotificationService.swift`.
