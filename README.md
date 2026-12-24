# LogicGames (`nallasamy_sampleapp`)

## Name of the App
**LogicGames** — An educational logic-puzzle Android application for children aged **8–15** to improve critical thinking, logical reasoning, memory, and problem-solving skills.

---

## Parameters

| Parameter | Value |
| :--- | :--- |
| **App Name** | LogicGames |
| **Package Identifier** | `com.logicgames.logic_games` |
| **Platform** | Android (Release APK) & Web |
| **Domain** | Puzzle Path / Educational Logic Games |
| **Target Users** | Children aged 8–15 |
| **Difficulty Tiers** | Easy (`+20 pts`, `+5` no-hint bonus, `3` hints), Medium (`+35 pts`, `+10` no-hint bonus, `2` hints), Hard (`+50 pts`, `+15` no-hint bonus, `2` hints) |
| **Puzzle Content** | Dynamic 9×9 Sudoku generator, 36 Pattern Recognition questions, 36 Logical Riddles, 12 Maze levels |
| **Classroom Tournament** | Local **Demo Mode** leaderboard & weekly challenges (no online multiplayer) |

---

## Sequence of Coding

1. **Project Setup & Configuration**: Initialized Flutter project in `Source-Code/` (`com.logicgames.logic_games`), added `shared_preferences`, and configured `AndroidManifest.xml` (`android:label="LogicGames"`) and `android/gradle.properties` (`kotlin.incremental=false`).
2. **Theme, Models & Storage Services**: Built Material 3 light/dark themes (`lib/theme/app_theme.dart`), data models (`lib/models/game_models.dart`), `SharedPreferences` persistence (`lib/services/storage_service.dart`), and unified scoring/badge logic (`lib/services/rewards_service.dart`).
3. **Reusable UI Components**: Created shared widgets (`LogicGamesLogo`, `CategoryCard`, `DifficultySelector`, `GameStatsHeader`, `showStrategyHintDialog`, `showRewardSuccessDialog`, `ActivityBarChart`) in `lib/widgets/common_widgets.dart`.
4. **Sudoku & Pattern Puzzle Modules**: Implemented valid 9×9 Sudoku generation, peer/conflict highlighting, and elimination hints (`lib/games/sudoku/`), plus 36 visual number/shape/color pattern questions (`lib/data/pattern_questions.dart`, `lib/games/pattern/pattern_screen.dart`).
5. **Logical Riddles & Maze Modules**: Added 36 math/word/logic riddles with post-submission explanations (`lib/data/riddle_questions.dart`, `lib/games/riddles/riddles_screen.dart`) and 12 solvable mazes with D-pad movement and wall collision detection (`lib/data/maze_levels.dart`, `lib/games/maze/maze_screen.dart`).
6. **Screens & Navigation Shell**: Built `HomeScreen`, `GamesScreen`, `ProgressScreen`, `ProfileScreen`, and `TournamentScreen` (`lib/screens/`), wired into a 4-tab `NavigationBar` in `lib/app.dart` and `lib/main.dart`.
7. **Verification & APK Release Build**: Verified with `flutter analyze --no-fatal-infos`, 6 unit/widget tests (`flutter test`), and generated `Source-Code/build/app/outputs/flutter-apk/app-release.apk` (`47.8 MB`).

---

## Technical Aspects

- **Framework & Language**: Flutter `3.50.4` / Dart `3.14.4` with Material Design 3 (`useMaterial3: true`, light & dark `ColorScheme`).
- **State Management**: Reactive `AppState` (`ChangeNotifier`) exposed via `AppStateScope` (`InheritedNotifier`), preventing duplicate point rewards per `puzzleId`.
- **Offline-First Local Storage**: `StorageService` wraps `SharedPreferences` to persist student profile, completed puzzle records, total points, unlocked badges, and 7-day daily activity.
- **Algorithmic Verification**:
  - Sudoku generator permutes valid 9×9 grids and checks row/column/3×3-box constraints in real time.
  - Unit tests run Breadth-First Search (BFS) over all 12 maze grids to guarantee solvability.
- **Android Build**: `assembleRelease` targets `com.logicgames.logic_games` with minimal permissions and produces `app-release.apk` (`50,108,533` bytes).

---

## Running & Testing

```powershell
cd Source-Code
flutter pub get
flutter analyze --no-fatal-infos
flutter test
flutter build apk --release
```
