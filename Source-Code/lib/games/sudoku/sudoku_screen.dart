import 'dart:async';
import 'package:flutter/material.dart';
import '../../models/game_models.dart';
import '../../services/rewards_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import 'sudoku_generator.dart';

class SudokuScreen extends StatefulWidget {
  const SudokuScreen({super.key});

  @override
  State<SudokuScreen> createState() => _SudokuScreenState();
}

class _SudokuScreenState extends State<SudokuScreen> {
  Difficulty _difficulty = Difficulty.easy;
  late SudokuPuzzle _puzzle;
  late List<List<int>> _board;
  int? _selectedRow;
  int? _selectedCol;
  int _hintsUsed = 0;
  int _elapsedSeconds = 0;
  bool _completed = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startNewPuzzle(_difficulty);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startNewPuzzle(Difficulty diff) {
    _timer?.cancel();
    final puzzle = SudokuGenerator.generate(diff);
    setState(() {
      _difficulty = diff;
      _puzzle = puzzle;
      _board = puzzle.initialGrid.map((r) => List<int>.from(r)).toList();
      _selectedRow = null;
      _selectedCol = null;
      _hintsUsed = 0;
      _elapsedSeconds = 0;
      _completed = false;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_completed && mounted) {
        setState(() => _elapsedSeconds++);
      }
    });
  }

  void _resetCurrentPuzzle() {
    setState(() {
      _board = _puzzle.initialGrid.map((r) => List<int>.from(r)).toList();
      _selectedRow = null;
      _selectedCol = null;
      _completed = false;
    });
  }

  bool _isFixed(int row, int col) => _puzzle.initialGrid[row][col] != 0;

  void _onNumberTap(int number) {
    if (_completed || _selectedRow == null || _selectedCol == null) return;
    final r = _selectedRow!;
    final c = _selectedCol!;
    if (_isFixed(r, c)) return;

    setState(() {
      _board[r][c] = number;
    });

    if (SudokuGenerator.isBoardSolved(_board)) {
      _handleVictory();
    }
  }

  void _onEraseTap() {
    if (_completed || _selectedRow == null || _selectedCol == null) return;
    final r = _selectedRow!;
    final c = _selectedCol!;
    if (_isFixed(r, c)) return;
    setState(() => _board[r][c] = 0);
  }

  Future<void> _handleHint() async {
    final maxHints = _difficulty.maxHints;
    if (_hintsUsed >= maxHints) return;
    final strategy = SudokuGenerator.buildStrategyHint(
      _board,
      selectedRow: _selectedRow,
      selectedCol: _selectedCol,
    );
    setState(() => _hintsUsed++);
    await showStrategyHintDialog(
      context,
      title: 'Sudoku Strategy Hint',
      strategyText: strategy,
      hintsRemaining: maxHints - _hintsUsed,
    );
  }

  Future<void> _handleVictory() async {
    _timer?.cancel();
    setState(() => _completed = true);
    final appState = AppStateScope.of(context);
    final outcome = await appState.recordPuzzleCompletion(
      puzzleId: _puzzle.id,
      gameType: GameType.sudoku,
      difficulty: _difficulty,
      usedHint: _hintsUsed > 0,
    );
    if (!mounted) return;
    await showRewardSuccessDialog(
      context,
      title: 'Sudoku Solved!',
      subtitle: 'Completed in ${_formatTime(_elapsedSeconds)}',
      outcome: outcome,
      onContinue: () => _startNewPuzzle(_difficulty),
    );
  }

  String _formatTime(int totalSeconds) {
    final mins = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final maxHints = _difficulty.maxHints;
    final hintsRemaining = maxHints - _hintsUsed;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sudoku'),
        actions: [
          IconButton(
            tooltip: 'New Puzzle',
            onPressed: () => _startNewPuzzle(_difficulty),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              DifficultySelector(
                selected: _difficulty,
                accentColor: AppTheme.sudokuColor,
                onSelected: _startNewPuzzle,
              ),
              const SizedBox(height: 12),
              GameStatsHeader(
                accentColor: AppTheme.sudokuColor,
                hintsRemaining: hintsRemaining,
                maxHints: maxHints,
                statusLabel: '⏱ ${_formatTime(_elapsedSeconds)}',
                onHintPressed: _handleHint,
              ),
              const SizedBox(height: 14),
              AspectRatio(
                aspectRatio: 1,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: colorScheme.onSurface,
                      width: 2.2,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    color: colorScheme.surface,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 9,
                      ),
                      itemCount: 81,
                      itemBuilder: (context, index) {
                        final r = index ~/ 9;
                        final c = index % 9;
                        final val = _board[r][c];
                        final fixed = _isFixed(r, c);
                        final isSelected =
                            _selectedRow == r && _selectedCol == c;
                        final isPeer = _selectedRow != null &&
                            _selectedCol != null &&
                            (r == _selectedRow ||
                                c == _selectedCol ||
                                (r ~/ 3 == _selectedRow! ~/ 3 &&
                                    c ~/ 3 == _selectedCol! ~/ 3));
                        final hasError = val != 0 &&
                            SudokuGenerator.hasConflict(_board, r, c, val);

                        Color cellColor;
                        if (isSelected) {
                          cellColor =
                              AppTheme.sudokuColor.withValues(alpha: 0.25);
                        } else if (hasError) {
                          cellColor = Colors.red.withValues(alpha: 0.2);
                        } else if (isPeer) {
                          cellColor =
                              AppTheme.sudokuColor.withValues(alpha: 0.08);
                        } else {
                          cellColor = Colors.transparent;
                        }

                        return GestureDetector(
                          onTap: () => setState(() {
                            _selectedRow = r;
                            _selectedCol = c;
                          }),
                          child: Container(
                            decoration: BoxDecoration(
                              color: cellColor,
                              border: Border(
                                right: BorderSide(
                                  width: (c + 1) % 3 == 0 && c != 8 ? 2 : 0.6,
                                  color: (c + 1) % 3 == 0 && c != 8
                                      ? colorScheme.onSurface
                                      : colorScheme.outlineVariant,
                                ),
                                bottom: BorderSide(
                                  width: (r + 1) % 3 == 0 && r != 8 ? 2 : 0.6,
                                  color: (r + 1) % 3 == 0 && r != 8
                                      ? colorScheme.onSurface
                                      : colorScheme.outlineVariant,
                                ),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                val == 0 ? '' : '$val',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: fixed
                                      ? FontWeight.w800
                                      : FontWeight.w600,
                                  color: hasError
                                      ? Colors.red.shade700
                                      : fixed
                                          ? colorScheme.onSurface
                                          : AppTheme.sudokuColor,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: List.generate(9, (idx) {
                  final num = idx + 1;
                  return SizedBox(
                    width: 52,
                    height: 48,
                    child: FilledButton.tonal(
                      onPressed: () => _onNumberTap(num),
                      style: FilledButton.styleFrom(
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        '$num',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _onEraseTap,
                      icon: const Icon(Icons.backspace_outlined),
                      label: const Text('Erase'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _resetCurrentPuzzle,
                      icon: const Icon(Icons.restart_alt_rounded),
                      label: const Text('Reset'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
