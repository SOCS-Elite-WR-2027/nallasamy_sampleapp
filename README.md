# LogicGames (`nallasamy_sampleapp`)

## Name of the App
**LogicGames** — An educational logic-puzzle Android application for children aged **8–15** to improve critical thinking, logical reasoning, memory, and problem-solving skills.

---

## Overall View
LogicGames is an offline-first mobile puzzle suite built with Flutter and Material Design 3. Upon opening the app, students see their personalized dashboard (avatar, nickname, classroom name, total points, and solved puzzle count) along with four color-coded puzzle categories—**Sudoku**, **Pattern Puzzle**, **Logic Riddles**, and **Maze Challenge**—and a 4-tab bottom navigation bar (`Home`, `Games`, `Progress`, `Profile`), plus a **Demo Mode** Classroom Tournament leaderboard.

---

## Features
- **Sudoku Module**: Interactive 9×9 grid with dynamic puzzle generation across Easy (44 clues), Medium (35 clues), and Hard (28 clues), cell/peer highlighting, conflict detection, 1–9 keypad, Erase/Reset, live timer, and Naked Single / Elimination strategy hints.
- **Pattern Recognition Module**: 36 visual sequences (12 Easy, 12 Medium, 12 Hard) covering number, shape, and color patterns with 4 multiple-choice options, strategy hints, and post-answer explanations.
- **Logical Riddles Module**: 36 math, word, and logic brain teasers (12 Easy, 12 Medium, 12 Hard) with strategy hints that never spoil the answer and explanations revealed only after submission.
- **Maze Challenge Module**: 12 playable, BFS-verified solvable mazes (4 Easy, 4 Medium, 4 Hard) with D-pad directional controls, wall collision detection, move counter, and reset.
- **Unified Hints & Rewards**: Limited strategy hints per puzzle, no-hint bonus points, duplicate-reward prevention per `puzzleId`, and 8 unlockable achievement badges.
- **Progress Dashboard & Profile**: 7-day daily activity bar chart, game-wise progress bars, difficulty-wise statistics, avatar/nickname/classroom editor, and light/dark theme toggle.
- **Classroom Tournament (Demo Mode)**: Local sample leaderboard integrating the student's live score alongside weekly challenges.

---

## Outcome
- Improves critical thinking, deductive reasoning, and pattern recognition for ages 8–15.
- Encourages independent learning through strategy-teaching hints instead of direct answer reveals.
- Tracks measurable daily and per-game progress offline across app restarts.
- Promotes friendly classroom competition via weekly challenges and ranked demo leaderboards.

---

## Calculations

### 1. Puzzle Scoring & No-Hint Bonus (`DifficultyMeta` & `AppState`)
- **Total Points per New Completion:**
  $$\text{Points Earned} = \text{Base Points} + \text{No-Hint Bonus}$$
  - **Easy:** `20` base + `5` no-hint bonus = **`25 pts`** (max `3` hints)
  - **Medium:** `35` base + `10` no-hint bonus = **`45 pts`** (max `2` hints)
  - **Hard:** `50` base + `15` no-hint bonus = **`65 pts`** (max `2` hints)
- **Hint Penalty:** Using 1 or more hints sets `No-Hint Bonus = 0` (awards Base Points only).
- **Duplicate Prevention:** Re-solving an already completed `puzzleId` awards **`0 pts`**.

### 2. Progress & Chart Ratios (`ProgressScreen` & `ActivityBarChart`)
- **Game-Wise Completion Ratio:** `clamp(solvedCount / targetCount, 0.0, 1.0)` against targets: Sudoku (`10`), Pattern (`36`), Riddles (`36`), Maze (`12`).
- **7-Day Activity Bar Height:** `0` puzzles → `8 px`; otherwise `clamp((dayCount / maxDayCount) * 82, 14, 82) px`.
- **Sudoku Hint Constraint:** `candidates(r, c) = {1..9} \ (rowUsed ∪ colUsed ∪ boxUsed)` selects the empty cell with the fewest remaining candidates.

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
