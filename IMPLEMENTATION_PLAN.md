# ThoughtDump — Implementation Plan

## 1. Goal
**ThoughtDump** is a private, offline-first voice-based venting app where users speak freely about their day. The app transcribes and privately stores each entry, identifies the dominant emotions, offers a short calming reflection, and lets users lock or delete any recording instantly — creating a safe, judgement-free release valve.

## 2. Screens & Bottom Navigation

| Tab | Screen | One-line Description |
|---|---|---|
| 1 | **Dump (Home)** (`dump_screen.dart`) | Primary voice-venting hub with a hold/tap-to-record mic button, live timer, waveform pulse, and quick transcript preview. |
| 2 | **Journal** (`journal_screen.dart`) | Private list of saved entries showing timestamp, emotion badge, lock indicator, search/filter by emotion, and quick lock/delete actions. |
| 3 | **Insights** (`insights_screen.dart`) | Calm visual summary of dominant emotions over time, streak of check-ins, and mood distribution chart. |
| 4 | **Safe** (`settings_screen.dart`) | Privacy controls (PIN/biometric lock toggle, instant "Clear All" vault wipe, theme toggle: light/dark/system, and offline-only status badge). |
| Modal / Detail | **Entry Detail** (`entry_detail_screen.dart`) | Full transcript, detected dominant emotions, short calming reflection card, audio playback placeholder/control, Lock toggle, and instant Delete confirmation. |

## 3. Data Model & Offline-First Persistence

- **`ThoughtEntry`** (`lib/models/thought_entry.dart`)
  - `id`: `String` (UUID or timestamp-based ID)
  - `createdAt`: `DateTime`
  - `durationSeconds`: `int`
  - `audioPath`: `String?` (local path, nullable on web/demo)
  - `transcript`: `String`
  - `dominantEmotions`: `List<String>` (e.g., `["Overwhelmed", "Tired", "Hopeful"]`)
  - `reflection`: `String` (short calming reflection matched to the dominant emotion)
  - `isLocked`: `bool` (requires unlock gate when viewing/deleting)
- **`EmotionType`** (`lib/models/emotion_type.dart`)
  - Enum/metadata mapping emotions (`Calm`, `Anxious`, `Frustrated`, `Sad`, `Tired`, `Overwhelmed`, `Grateful`, `Hopeful`) to soft Material 3 accent colors, icons, keywords, and calming reflection templates.
- **Persistence** (`lib/services/storage_service.dart`)
  - Offline-first local storage via `shared_preferences` (JSON-serialized list of `ThoughtEntry` records) so it works seamlessly on both **Android** and **Web (Chrome)** with zero backend or account required.
- **Emotion Analysis & Reflection** (`lib/services/emotion_service.dart`)
  - On-device keyword/sentiment scorer returning the top 1–2 dominant emotions and a supportive, non-judgemental calming reflection completely offline.
- **Voice / Transcription** (`lib/services/voice_service.dart`)
  - Clean abstraction for microphone recording and live transcription, with a built-in simulated venting mode on web/emulators where mic/speech plugins are unavailable.

## 4. Theme & Folder Structure (`Source-Code/lib/`)

- **Theme** (`lib/theme/app_theme.dart`): Material 3 with `ColorScheme.fromSeed` using a calming **sage-teal / soft lavender** palette. Supports both **Light** and **Dark** themes with generous spacing, rounded cards, and gentle contrast.
- **Folder layout**:
  ```text
  Source-Code/lib/
  ├── main.dart
  ├── app.dart
  ├── core/
  │   └── constants.dart
  ├── models/
  │   ├── emotion_type.dart
  │   └── thought_entry.dart
  ├── providers/
  │   └── thought_provider.dart
  ├── routes/
  │   └── app_routes.dart
  ├── screens/
  │   ├── dump_screen.dart
  │   ├── journal_screen.dart
  │   ├── insights_screen.dart
  │   ├── settings_screen.dart
  │   └── entry_detail_screen.dart
  ├── services/
  │   ├── emotion_service.dart
  │   ├── storage_service.dart
  │   └── voice_service.dart
  ├── theme/
  │   └── app_theme.dart
  ├── utils/
  │   └── formatters.dart
  └── widgets/
      ├── emotion_chip.dart
      ├── entry_card.dart
      ├── record_button.dart
      └── reflection_card.dart
  ```

## 5. Milestones & Screenshots

| Milestone | What It Delivers | Screenshot |
|---|---|---|
| **M1 — Foundation & Theme** | Rename template metadata to ThoughtDump, Material 3 light/dark `app_theme.dart`, bottom navigation shell (`app.dart`), and placeholder tabs. | `assets/screenshots/02-app-shell.png` |
| **M2 — Models & Local Services** | `ThoughtEntry`, `EmotionType`, `EmotionService` (offline keyword scoring + reflections), `StorageService` (`shared_preferences`), `ThoughtProvider` with sample seed data. | `assets/screenshots/03-models-journal.png` |
| **M3 — Dump (Voice Venting) Screen** | Animated record button, live timer, waveform indicator, transcript preview/editor, save-to-journal flow with instant emotion detection & calming reflection. | `assets/screenshots/04-dump-screen.png` |
| **M4 — Journal & Entry Detail** | Searchable/filterable entry list, `EntryCard` with emotion chips, `EntryDetailScreen` with calming reflection card, Lock toggle, and instant Delete. | `assets/screenshots/05-entry-detail.png` |
| **M5 — Insights Screen** | Emotion frequency breakdown bars, total entries/minutes vented, calm summary card, and check-in streak. | `assets/screenshots/06-insights.png` |
| **M6 — Privacy Lock & Safe Settings** | Passcode/lock gate for locked entries, theme mode switcher, offline-only badge, instant "Clear All Data" confirmation, and final polish/tests. | `assets/screenshots/07-settings-lock.png` |

## 6. Verification at Each Milestone
- `flutter analyze` → **0 errors**
- `flutter test` → all widget/unit tests pass
- Chrome screenshot captured via `flutter run -d chrome --web-port=8080` and saved to `assets/screenshots/NN-short-name.png`
- Two-commit checkpoint via `commit-progression-changelog-builder` (primary commit + `docs(changelog): record progression for <hash>`)

## 7. Risks & Open Questions
- **Missing local tools:** During Step 1 audit, `flutter`, `python`, and `adb` were not found on `PATH`. Flutter SDK must be installed/added to `PATH` before running `flutter analyze`, `flutter test`, Chrome screenshots, or APK/AAB builds.
- **Web microphone/speech support:** Browser permissions or missing speech plugins on web may block real audio recording; `VoiceService` includes a safe text/simulated voice fallback so the full flow can still be tested offline.
- **Lock mechanism:** Local 4-digit PIN lock works offline on both Android and Web; native biometrics (`local_auth`) can be added later for Android only.
