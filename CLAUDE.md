# Azan Time Pro — Project Documentation

## Overview

Azan Time Pro is a native iOS prayer-times application built with **SwiftUI** targeting **iPhone 17 Pro Max** and **iOS 17+**. It provides accurate prayer times, Athan notifications, a Quran browser, a du'a collection, and a digital tasbih counter.

---

## Tech Stack

| Layer | Technology |
|---|---|
| UI Framework | SwiftUI (iOS 17+) |
| Architecture | MVVM with `@Observable` |
| Prayer Calculation | [Adhan Swift](https://github.com/batoulapps/adhan-swift) (offline) |
| Online Fallback | [Aladhan API](https://aladhan.com/prayer-times-api) |
| Persistence | SwiftData (tasbih sessions), UserDefaults (settings) |
| Notifications | UNUserNotificationCenter with calendar triggers |
| Audio | AVFoundation |
| Location | CoreLocation |
| Project Generation | [XcodeGen](https://github.com/yonaskolb/XcodeGen) |
| Package Manager | Swift Package Manager (SPM) |
| Minimum Deployment | iOS 17.0 |
| Language | Swift 5.9 |

---

## Project Structure

```
azan-time-pro/
├── project.yml                       # XcodeGen configuration
├── Package.swift                     # SPM manifest
├── README.md                         # Quick-start build instructions
├── CLAUDE.md                         # This file — full project docs
├── .gitignore
│
├── AzanTimePro/
│   ├── App/
│   │   ├── AzanTimeProApp.swift      # @main entry point
│   │   └── RootTabView.swift         # 5-tab navigation (Prayers, Quran, Duas, Tasbih, Settings)
│   │
│   ├── Features/
│   │   ├── PrayerTimes/
│   │   │   ├── PrayerTimesView.swift        # Main prayer times screen
│   │   │   ├── PrayerTimesViewModel.swift   # Business logic + scheduling
│   │   │   └── PrayerRowView.swift          # Individual prayer row component
│   │   │
│   │   ├── Quran/
│   │   │   ├── SurahListView.swift          # 114 surah list with search
│   │   │   ├── SurahReaderView.swift        # Surah detail / reader
│   │   │   └── QuranViewModel.swift         # Data loading
│   │   │
│   │   ├── Duas/
│   │   │   ├── DuaListView.swift            # Categorized du'a list
│   │   │   └── DuaDetailView.swift          # Full du'a display (Arabic + transliteration + translation)
│   │   │
│   │   ├── Tasbih/
│   │   │   ├── TasbihView.swift             # Counter UI with haptics
│   │   │   └── TasbihViewModel.swift        # Counter logic
│   │   │
│   │   └── Settings/
│   │       └── SettingsView.swift           # All user preferences
│   │
│   ├── Services/
│   │   ├── LocationService.swift            # CLLocationManager + reverse geocoding
│   │   ├── PrayerTimeService.swift          # Hybrid: Adhan offline + Aladhan API
│   │   ├── AladhanAPIClient.swift           # REST client for api.aladhan.com
│   │   ├── NotificationService.swift        # Prayer notification scheduling
│   │   ├── AudioService.swift               # Athan audio playback
│   │   ├── QuranService.swift               # Bundle JSON loader
│   │   └── PersistenceService.swift         # SwiftData container + UserDefaults keys
│   │
│   ├── Models/
│   │   ├── Prayer.swift                     # Prayer enum (fajr, sunrise, dhuhr, asr, maghrib, isha)
│   │   ├── PrayerDay.swift                  # One day's prayer schedule
│   │   ├── CalculationMethodOption.swift    # 12 calculation methods + madhab options
│   │   ├── Surah.swift                      # Surah metadata model
│   │   ├── Ayah.swift                       # Ayah model (for future full-text support)
│   │   ├── Dua.swift                        # Du'a model
│   │   └── TasbihSession.swift              # SwiftData @Model for saved sessions
│   │
│   ├── Resources/
│   │   ├── Assets.xcassets/                 # App icon + accent color
│   │   ├── Data/
│   │   │   ├── quran.json                   # 114 surah metadata
│   │   │   └── duas.json                    # 20 curated du'as across 7 categories
│   │   ├── Sounds/
│   │   │   └── athan_placeholder.txt        # Drop athan.mp3 here
│   │   └── Localizable.xcstrings            # EN + TR + AR translations
│   │
│   └── Supporting/
│       ├── Info.plist                       # Privacy usage descriptions
│       └── AzanTimePro.entitlements         # App capabilities
│
└── AzanTimeProTests/
    ├── PrayerTimeServiceTests.swift         # Offline calculation + chronology tests
    └── TasbihViewModelTests.swift           # Counter logic tests
```

---

## Features in Detail

### 1. Prayer Times (Main Tab)
- Displays **Fajr, Sunrise, Dhuhr, Asr, Maghrib, Isha** with times
- **Live countdown** to next prayer using `TimelineView`
- **Hijri date** displayed using `Calendar(identifier: .islamicUmmAlQura)`
- **Location-aware**: auto-detects city via reverse geocoding
- Pull-to-refresh to recalculate

### 2. Athan Notifications
- Schedules iOS local notifications for each prayer via `UNCalendarNotificationTrigger`
- Custom athan sound support (`athan.mp3` in bundle)
- Configurable: enable/disable per-app in Settings tab
- Schedules up to 14 days ahead, refreshes on app launch

### 3. Quran Browser
- Lists all **114 surahs** from bundled `quran.json`
- Search by English name, Arabic name, or transliteration
- Surah detail page with Bismillah, metadata, and font size control
- Full Arabic text placeholder for future data integration

### 4. Du'a Collection
- **20 authenticated du'as** across 7 categories:
  - Morning & Evening, Prayer, Daily Life, Protection, Forgiveness, Travel, Guidance, Gratitude
- Each du'a includes: Arabic text, transliteration, English translation, hadith reference
- Searchable list, categorized sections

### 5. Tasbih Counter
- **Tap-to-count** with animated number transition
- **Haptic feedback**: medium impact per tap, success notification at target
- **6 default phrases**: SubhanAllah, Alhamdulillah, Allahu Akbar, La ilaha illallah, Astaghfirullah, La hawla wa la quwwata illa billah
- **Adjustable target**: 33, 99, 100, 500, 1000
- **Session history**: saved to SwiftData on reset, viewable in sheet
- **Progress bar** showing completion toward target

### 6. Settings
- **Calculation method**: 12 methods (MWL, Egyptian, Karachi, Umm al-Qura, Dubai, Qatar, Kuwait, Moonsighting Committee, Singapore, Turkey/Diyanet, Tehran, ISNA)
- **Madhab**: Shafi'i/Maliki/Hanbali or Hanafi (affects Asr time)
- **Notification toggles**: enable/disable prayer alerts + athan sound
- **Athan preview**: play/stop button
- **Data source**: toggle between offline calculation and online API
- **Version info**

---

## Data Flow

### Prayer Times (Hybrid)
```
User opens app
  → LocationService requests GPS coordinate
  → PrayerTimesViewModel calls PrayerTimeService
    → Primary: Adhan library computes offline (no network needed)
    → Fallback: AladhanAPIClient fetches from api.aladhan.com
  → PrayerDay model populated
  → NotificationService schedules alerts
  → UI renders with live countdown
```

### Quran & Duas
```
Bundled JSON → QuranService / DuaListView → decoded into [Surah] / [Dua] → displayed in List
```

### Tasbih
```
User taps → TasbihViewModel.increment() → UI animates count
User resets → TasbihSession saved to SwiftData → counter zeroed
```

---

## Localization

The app ships with 3 languages:
- **English** (source)
- **Turkish** (tr)
- **Arabic** (ar)

String catalog: `AzanTimePro/Resources/Localizable.xcstrings`

---

## Build Instructions

### Prerequisites
- macOS 14+ (Sonoma or later)
- Xcode 16+
- XcodeGen (`brew install xcodegen`)

### Steps
```bash
git clone <repo-url>
cd azan-time-pro
xcodegen generate
open AzanTimePro.xcodeproj
```

Select **iPhone 17 Pro Max** simulator → **⌘R** to build and run.

### Running Tests
Press **⌘U** in Xcode, or:
```bash
xcodebuild test -scheme AzanTimePro -destination 'platform=iOS Simulator,name=iPhone 17 Pro Max'
```

---

## Dependencies

| Package | Version | Purpose |
|---|---|---|
| [adhan-swift](https://github.com/batoulapps/adhan-swift) | ≥ 1.4.0 | Offline Islamic prayer time calculations |

---

## Key Design Decisions

1. **Offline-first**: Prayer times are computed locally using the Adhan algorithm. The Aladhan API is a fallback, not a requirement.
2. **@Observable over ObservableObject**: Leverages iOS 17's modern observation framework for cleaner, more performant view updates.
3. **SwiftData over Core Data**: Simpler API, declarative schema, aligns with SwiftUI paradigm.
4. **XcodeGen over manual .xcodeproj**: The `.xcodeproj` is gitignored; `project.yml` is the source of truth. Eliminates merge conflicts on project files.
5. **Feature-first folder structure**: Each feature (PrayerTimes, Quran, etc.) is self-contained with its own views and view models.

---

## Future Roadmap (v2+)

- [ ] **Qibla Compass** — using Core Motion magnetometer + GPS
- [ ] **Hijri Calendar** — full month view with Islamic holidays
- [ ] **Full Quran Text** — Arabic mushaf + multiple translations
- [ ] **Widgets** — prayer countdown on home screen (WidgetKit)
- [ ] **Live Activities** — Dynamic Island countdown to next prayer
- [ ] **Apple Watch** — companion app with complications
- [ ] **Mosque Finder** — MapKit integration to find nearby mosques
- [ ] **CI/CD** — GitHub Actions + TestFlight distribution
