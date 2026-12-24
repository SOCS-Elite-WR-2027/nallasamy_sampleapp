import 'dart:math';
import '../../models/game_models.dart';

/// Generated Sudoku puzzle with solution and initial clues.
class SudokuPuzzle {
  final String id;
  final Difficulty difficulty;
  final List<List<int>> initialGrid; // 0 = empty
  final List<List<int>> solutionGrid;

  const SudokuPuzzle({
    required this.id,
    required this.difficulty,
    required this.initialGrid,
    required this.solutionGrid,
  });
}

/// Valid 9x9 Sudoku generator and strategy hint helper.
class SudokuGenerator {
  static final Random _rng = Random();

  static const List<List<int>> _baseSolved = [
    [1, 2, 3, 4, 5, 6, 7, 8, 9],
    [4, 5, 6, 7, 8, 9, 1, 2, 3],
    [7, 8, 9, 1, 2, 3, 4, 5, 6],
    [2, 3, 1, 5, 6, 4, 8, 9, 7],
    [5, 6, 4, 8, 9, 7, 2, 3, 1],
    [8, 9, 7, 2, 3, 1, 5, 6, 4],
    [3, 1, 2, 6, 4, 5, 9, 7, 8],
    [6, 4, 5, 9, 7, 8, 3, 1, 2],
    [9, 7, 8, 3, 1, 2, 6, 4, 5],
  ];

  /// Generates a valid 9x9 Sudoku puzzle for [difficulty].
  static SudokuPuzzle generate(Difficulty difficulty, {int? seed}) {
    final random = seed != null ? Random(seed) : _rng;
    final digits = [1, 2, 3, 4, 5, 6, 7, 8, 9]..shuffle(random);

    final grid = List.generate(
      9,
      (r) => List.generate(9, (c) => digits[_baseSolved[r][c] - 1]),
    );

    // Shuffle rows within each 3-row band
    for (int band = 0; band < 3; band++) {
      final rows = [band * 3, band * 3 + 1, band * 3 + 2]..shuffle(random);
      final bandCopy = rows.map((r) => List<int>.from(grid[r])).toList();
      for (int i = 0; i < 3; i++) {
        grid[band * 3 + i] = bandCopy[i];
      }
    }

    // Shuffle columns within each 3-col stack
    for (int stack = 0; stack < 3; stack++) {
      final cols = [stack * 3, stack * 3 + 1, stack * 3 + 2]..shuffle(random);
      for (int r = 0; r < 9; r++) {
        final colCopy = cols.map((c) => grid[r][c]).toList();
        for (int i = 0; i < 3; i++) {
          grid[r][stack * 3 + i] = colCopy[i];
        }
      }
    }

    final solution = grid.map((r) => List<int>.from(r)).toList();
    final puzzle = grid.map((r) => List<int>.from(r)).toList();

    final cluesTarget = switch (difficulty) {
      Difficulty.easy => 44,
      Difficulty.medium => 35,
      Difficulty.hard => 28,
    };

    final positions = List.generate(81, (i) => i)..shuffle(random);
    int remaining = 81;
    for (final pos in positions) {
      if (remaining <= cluesTarget) break;
      final r = pos ~/ 9;
      final c = pos % 9;
      puzzle[r][c] = 0;
      remaining--;
    }

    final uniqueId =
        'sudoku_${difficulty.name}_${DateTime.now().millisecondsSinceEpoch}_${random.nextInt(999)}';

    return SudokuPuzzle(
      id: uniqueId,
      difficulty: difficulty,
      initialGrid: puzzle,
      solutionGrid: solution,
    );
  }

  /// Checks whether placing [value] at ([row], [col]) conflicts with any peer.
  static bool hasConflict(
    List<List<int>> board,
    int row,
    int col,
    int value,
  ) {
    if (value == 0) return false;
    for (int i = 0; i < 9; i++) {
      if (i != col && board[row][i] == value) return true;
      if (i != row && board[i][col] == value) return true;
    }
    final boxRow = (row ~/ 3) * 3;
    final boxCol = (col ~/ 3) * 3;
    for (int r = boxRow; r < boxRow + 3; r++) {
      for (int c = boxCol; c < boxCol + 3; c++) {
        if ((r != row || c != col) && board[r][c] == value) return true;
      }
    }
    return false;
  }

  /// Checks if the entire 9x9 board is filled and valid according to Sudoku rules.
  static bool isBoardSolved(List<List<int>> board) {
    for (int r = 0; r < 9; r++) {
      for (int c = 0; c < 9; c++) {
        final v = board[r][c];
        if (v < 1 || v > 9 || hasConflict(board, r, c, v)) {
          return false;
        }
      }
    }
    return true;
  }

  /// Returns an educational strategy hint without revealing the exact answer.
  static String buildStrategyHint(
    List<List<int>> board, {
    int? selectedRow,
    int? selectedCol,
  }) {
    // Prefer the selected empty cell, otherwise find the most constrained empty cell.
    int? bestRow;
    int? bestCol;
    int bestCandidateCount = 10;

    if (selectedRow != null &&
        selectedCol != null &&
        board[selectedRow][selectedCol] == 0) {
      bestRow = selectedRow;
      bestCol = selectedCol;
      bestCandidateCount = _candidates(board, selectedRow, selectedCol).length;
    } else {
      for (int r = 0; r < 9; r++) {
        for (int c = 0; c < 9; c++) {
          if (board[r][c] != 0) continue;
          final count = _candidates(board, r, c).length;
          if (count < bestCandidateCount) {
            bestCandidateCount = count;
            bestRow = r;
            bestCol = c;
          }
        }
      }
    }

    if (bestRow == null || bestCol == null) {
      return 'Every cell is filled! Check highlighted red cells for duplicate numbers in a row, column, or 3x3 box.';
    }

    final boxNumber = (bestRow ~/ 3) * 3 + (bestCol ~/ 3) + 1;
    if (bestCandidateCount == 1) {
      return 'Strategy (Naked Single): Look at Row ${bestRow + 1}, Column ${bestCol + 1} (Box $boxNumber). Eight different digits already appear in its row, column, or box — only ONE digit from 1–9 can fit there!';
    }
    return 'Strategy (Elimination): Focus on Row ${bestRow + 1}, Column ${bestCol + 1} inside Box $boxNumber. List the numbers already in that row, column, and 3x3 box to narrow down the remaining $bestCandidateCount possibilities.';
  }

  static Set<int> _candidates(List<List<int>> board, int row, int col) {
    final used = <int>{};
    for (int i = 0; i < 9; i++) {
      if (board[row][i] != 0) used.add(board[row][i]);
      if (board[i][col] != 0) used.add(board[i][col]);
    }
    final br = (row ~/ 3) * 3;
    final bc = (col ~/ 3) * 3;
    for (int r = br; r < br + 3; r++) {
      for (int c = bc; c < bc + 3; c++) {
        if (board[r][c] != 0) used.add(board[r][c]);
      }
    }
    return {for (int d = 1; d <= 9; d++) if (!used.contains(d)) d};
  }
}
