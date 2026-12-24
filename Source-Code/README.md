# LogicGames — Source-Code

## Name of the App
**LogicGames** — An educational Flutter Android puzzle application for children aged **8–15**.

## Parameters

| Parameter | Value |
| :--- | :--- |
| **App Name** | LogicGames |
| **Package Identifier** | `com.logicgames.logic_games` |
| **Platform** | Android & Web |
| **Target Users** | Children aged 8–15 |
| **Game Modules** | Sudoku (9×9), Pattern Recognition (36), Logical Riddles (36), Maze Challenge (12) |
| **Difficulty Tiers** | Easy (`20+5 pts`), Medium (`35+10 pts`), Hard (`50+15 pts`) |

## Sequence of Coding

1. **Setup**: `flutter create . --project-name logic_games --org com.logicgames --platforms=android,web`, `flutter pub add shared_preferences`, Android label & Gradle config.
2. **Core Layer**: `lib/theme/app_theme.dart`, `lib/models/game_models.dart`, `lib/services/storage_service.dart`, `lib/services/rewards_service.dart`, `lib/widgets/common_widgets.dart`.
3. **Games & Data**: `lib/games/sudoku/`, `lib/games/pattern/` + `lib/data/pattern_questions.dart`, `lib/games/riddles/` + `lib/data/riddle_questions.dart`, `lib/games/maze/` + `lib/data/maze_levels.dart`.
4. **App Screens**: `lib/screens/home_screen.dart`, `games_screen.dart`, `progress_screen.dart`, `profile_screen.dart`, `tournament_screen.dart`, wired via `lib/app.dart` and `lib/main.dart`.
5. **Testing & APK Build**: `flutter analyze --no-fatal-infos`, `flutter test` (6/6 passing), `flutter build apk --release`.

## Technical Aspects

- **UI**: Material Design 3 (`useMaterial3: true`), light & dark themes, responsive grid/card layouts.
- **State & Persistence**: `AppState` (`ChangeNotifier`) + `AppStateScope` (`InheritedNotifier`) backed by `SharedPreferences` for offline-first storage and duplicate-reward prevention.
- **Verification**: BFS solvability tests for all 12 maze levels, 9×9 Sudoku conflict validation, and widget navigation tests.

## Commands

```powershell
cd Source-Code
flutter pub get
flutter analyze --no-fatal-infos
flutter test
flutter run -d chrome --web-port=8080
flutter build apk --release
```
