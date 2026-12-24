import 'dart:collection';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:logic_games/app.dart';
import 'package:logic_games/data/maze_levels.dart';
import 'package:logic_games/data/pattern_questions.dart';
import 'package:logic_games/data/riddle_questions.dart';
import 'package:logic_games/games/sudoku/sudoku_generator.dart';
import 'package:logic_games/models/game_models.dart';
import 'package:logic_games/services/rewards_service.dart';
import 'package:logic_games/services/storage_service.dart';

bool _isMazeSolvable(MazeLevel level) {
  final rows = level.grid.length;
  final cols = level.grid[0].length;
  final visited = List.generate(rows, (_) => List.filled(cols, false));
  final queue = Queue<(int, int)>();

  if (level.grid[level.startRow][level.startCol] == 1) return false;
  queue.add((level.startRow, level.startCol));
  visited[level.startRow][level.startCol] = true;

  const dirs = [(-1, 0), (1, 0), (0, -1), (0, 1)];
  while (queue.isNotEmpty) {
    final (r, c) = queue.removeFirst();
    if (r == level.goalRow && c == level.goalCol) return true;
    for (final (dr, dc) in dirs) {
      final nr = r + dr;
      final nc = c + dc;
      if (nr >= 0 &&
          nr < rows &&
          nc >= 0 &&
          nc < cols &&
          !visited[nr][nc] &&
          level.grid[nr][nc] == 0) {
        visited[nr][nc] = true;
        queue.add((nr, nc));
      }
    }
  }
  return false;
}

void main() {
  test('Sudoku generator produces valid 9x9 puzzles across difficulties', () {
    for (final diff in Difficulty.values) {
      final puzzle = SudokuGenerator.generate(diff, seed: 42);
      expect(puzzle.initialGrid.length, 9);
      expect(puzzle.solutionGrid.length, 9);
      expect(SudokuGenerator.isBoardSolved(puzzle.solutionGrid), isTrue);
      expect(SudokuGenerator.isBoardSolved(puzzle.initialGrid), isFalse);
    }
  });

  test('Pattern questions have at least 30 valid items', () {
    expect(patternQuestionsData.length, greaterThanOrEqualTo(30));
    for (final q in patternQuestionsData) {
      expect(q.options.length, 4);
      expect(q.correctIndex, inInclusiveRange(0, 3));
      expect(q.strategyHint, isNotEmpty);
    }
  });

  test('Logical riddles have at least 30 valid items', () {
    expect(riddleQuestionsData.length, greaterThanOrEqualTo(30));
    for (final r in riddleQuestionsData) {
      expect(r.options.length, 4);
      expect(r.correctIndex, inInclusiveRange(0, 3));
      expect(r.strategyHint, isNotEmpty);
      expect(r.explanation, isNotEmpty);
    }
  });

  test('Maze levels have at least 10 solvable levels', () {
    expect(mazeLevelsData.length, greaterThanOrEqualTo(10));
    for (final maze in mazeLevelsData) {
      expect(
        _isMazeSolvable(maze),
        isTrue,
        reason: 'Maze ${maze.levelNumber} (${maze.title}) should be solvable',
      );
    }
  });

  test('Rewards prevent duplicate points and persist progress', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.init();
    final state = AppState(storage);

    final first = await state.recordPuzzleCompletion(
      puzzleId: 'pat_e1',
      gameType: GameType.pattern,
      difficulty: Difficulty.easy,
      usedHint: false,
    );
    expect(first.alreadyCompleted, isFalse);
    expect(first.pointsAwarded, 25); // 20 base + 5 no-hint bonus
    expect(state.totalPoints, 25);

    final duplicate = await state.recordPuzzleCompletion(
      puzzleId: 'pat_e1',
      gameType: GameType.pattern,
      difficulty: Difficulty.easy,
      usedHint: false,
    );
    expect(duplicate.alreadyCompleted, isTrue);
    expect(duplicate.pointsAwarded, 0);
    expect(state.totalPoints, 25);

    // Verify persistence across AppState reload
    final reloadedState = AppState(await StorageService.init());
    expect(reloadedState.totalPoints, 25);
    expect(reloadedState.completedCount, 1);
  });

  testWidgets('LogicGamesApp renders Home and bottom navigation tabs',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.init();
    final state = AppState(storage);

    await tester.pumpWidget(LogicGamesApp(appState: state));
    await tester.pumpAndSettle();

    expect(find.text('LogicGames'), findsOneWidget);
    expect(find.text('Sudoku'), findsOneWidget);
    expect(find.text('Pattern Puzzle'), findsOneWidget);
    expect(find.text('Logic Riddles'), findsOneWidget);
    expect(find.text('Maze Challenge'), findsOneWidget);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('Student Progress'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Student Profile'), findsOneWidget);
  });
}
