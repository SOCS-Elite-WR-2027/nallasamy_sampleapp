# LogicGames (`nallasamy_sampleapp`)

An educational Flutter Android mobile application designed for children aged **8–15** to build critical thinking, logical reasoning, memory, and problem-solving skills.

## Features

- **Sudoku (`Source-Code/lib/games/sudoku/`)**: Interactive 9×9 grid with valid puzzle generation (Easy, Medium, Hard), peer & conflict highlighting, 1–9 keypad, Erase/Reset, live timer, and strategy hints.
- **Pattern Recognition (`Source-Code/lib/games/pattern/`)**: 36 visual sequences (number, shape, and color patterns) across Easy, Medium, and Hard with 4 multiple-choice options and explanations.
- **Logical Riddles (`Source-Code/lib/games/riddles/`)**: 36 math, word, and logic brain teasers with strategy hints (never revealing answers early) and post-submission explanations.
- **Maze Challenge (`Source-Code/lib/games/maze/`)**: 12 playable, BFS-verified solvable maze levels across Easy, Medium, and Hard with D-pad movement, wall collision detection, and move counter.
- **Hints, Rewards & Progress (`Source-Code/lib/services/`)**: Offline-first `SharedPreferences` persistence, limited strategy hints, no-hint bonus points, duplicate-reward prevention, 8 achievement badges, and a 7-day activity chart.
- **Demo Classroom Tournament (`Source-Code/lib/screens/tournament_screen.dart`)**: Sample classroom leaderboard (clearly labeled as local demo data) and weekly challenges.

## Folder Structure

| Folder | Purpose |
| :--- | :--- |
| `Source-Code/` | Complete Flutter application (`lib/`, `android/`, `test/`, `pubspec.yaml`). |
| `apk/` | Release APK output (`LogicGames-1.0.0.apk`, generated locally). |
| `assets/` | Screenshots and static assets. |
| `setup/` | Commit progression agent skill, `AGENTS.md`, `COMMIT_COMMAND.md`, and Windows keylogger. |

## Running & Testing

```powershell
cd Source-Code
flutter pub get
flutter analyze --no-fatal-infos
flutter test
flutter run
```

## Building the Release APK

```powershell
cd Source-Code
flutter build apk --release
```

The release APK is generated at `Source-Code/build/app/outputs/flutter-apk/app-release.apk`.
