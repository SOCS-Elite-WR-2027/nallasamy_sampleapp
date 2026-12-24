import 'package:flutter/material.dart';
import '../../data/maze_levels.dart';
import '../../models/game_models.dart';
import '../../services/rewards_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class MazeScreen extends StatefulWidget {
  const MazeScreen({super.key});

  @override
  State<MazeScreen> createState() => _MazeScreenState();
}

class _MazeScreenState extends State<MazeScreen> {
  Difficulty _difficulty = Difficulty.easy;
  int _levelIndex = 0;
  late int _playerRow;
  late int _playerCol;
  int _moves = 0;
  int _hintsUsed = 0;
  bool _wallHit = false;
  bool _won = false;

  List<MazeLevel> get _levels =>
      mazeLevelsData.where((m) => m.difficulty == _difficulty).toList();

  MazeLevel get _currentLevel => _levels[_levelIndex];

  @override
  void initState() {
    super.initState();
    _loadLevel(0);
  }

  void _changeDifficulty(Difficulty diff) {
    setState(() {
      _difficulty = diff;
      _levelIndex = 0;
    });
    _loadLevel(0);
  }

  void _loadLevel(int index) {
    final level = _levels[index];
    setState(() {
      _levelIndex = index;
      _playerRow = level.startRow;
      _playerCol = level.startCol;
      _moves = 0;
      _hintsUsed = 0;
      _wallHit = false;
      _won = false;
    });
  }

  void _move(int dRow, int dCol) {
    if (_won) return;
    final level = _currentLevel;
    final nextRow = _playerRow + dRow;
    final nextCol = _playerCol + dCol;
    final rows = level.grid.length;
    final cols = level.grid[0].length;

    if (nextRow < 0 ||
        nextRow >= rows ||
        nextCol < 0 ||
        nextCol >= cols ||
        level.grid[nextRow][nextCol] == 1) {
      setState(() => _wallHit = true);
      return;
    }

    setState(() {
      _playerRow = nextRow;
      _playerCol = nextCol;
      _moves++;
      _wallHit = false;
    });

    if (_playerRow == level.goalRow && _playerCol == level.goalCol) {
      _handleVictory();
    }
  }

  Future<void> _useHint() async {
    if (_hintsUsed >= _difficulty.maxHints) return;
    setState(() => _hintsUsed++);
    await showStrategyHintDialog(
      context,
      title: 'Maze Strategy Hint',
      strategyText: _currentLevel.strategyHint,
      hintsRemaining: _difficulty.maxHints - _hintsUsed,
    );
  }

  Future<void> _handleVictory() async {
    setState(() => _won = true);
    final level = _currentLevel;
    final appState = AppStateScope.of(context);
    final outcome = await appState.recordPuzzleCompletion(
      puzzleId: level.id,
      gameType: GameType.maze,
      difficulty: _difficulty,
      usedHint: _hintsUsed > 0,
    );
    if (!mounted) return;
    await showRewardSuccessDialog(
      context,
      title: 'Maze Cleared!',
      subtitle:
          '${level.title} completed in $_moves moves (Par: ${level.parMoves}).',
      outcome: outcome,
      onContinue: () {
        final nextIdx = (_levelIndex + 1) % _levels.length;
        _loadLevel(nextIdx);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final level = _currentLevel;
    final appState = AppStateScope.of(context);
    final maxHints = _difficulty.maxHints;
    final colorScheme = Theme.of(context).colorScheme;
    final rows = level.grid.length;
    final cols = level.grid[0].length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Maze Challenge'),
        actions: [
          IconButton(
            tooltip: 'Reset Maze',
            onPressed: () => _loadLevel(_levelIndex),
            icon: const Icon(Icons.restart_alt_rounded),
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
                accentColor: AppTheme.mazeColor,
                onSelected: _changeDifficulty,
              ),
              const SizedBox(height: 12),
              GameStatsHeader(
                accentColor: AppTheme.mazeColor,
                hintsRemaining: maxHints - _hintsUsed,
                maxHints: maxHints,
                statusLabel: 'Level ${level.levelNumber}: ${level.title}  •  Moves: $_moves',
                onHintPressed: _useHint,
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _levels.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, idx) {
                    final lv = _levels[idx];
                    final selected = idx == _levelIndex;
                    final solved = appState.isPuzzleCompleted(lv.id);
                    return ChoiceChip(
                      label: Text(
                        'Lv ${lv.levelNumber}${solved ? ' ✓' : ''}',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: selected ? Colors.white : null,
                        ),
                      ),
                      selected: selected,
                      selectedColor: AppTheme.mazeColor,
                      showCheckmark: false,
                      onSelected: (_) => _loadLevel(idx),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              if (_wallHit)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    'Blocked by a wall! Try another direction.',
                    style: TextStyle(
                      color: Colors.red.shade600,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              AspectRatio(
                aspectRatio: 1,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: AppTheme.mazeColor.withValues(alpha: 0.4),
                      width: 2,
                    ),
                  ),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: cols,
                      mainAxisSpacing: 3,
                      crossAxisSpacing: 3,
                    ),
                    itemCount: rows * cols,
                    itemBuilder: (context, index) {
                      final r = index ~/ cols;
                      final c = index % cols;
                      final isWall = level.grid[r][c] == 1;
                      final isPlayer = r == _playerRow && c == _playerCol;
                      final isGoal = r == level.goalRow && c == level.goalCol;
                      final isStart = r == level.startRow && c == level.startCol;

                      Color tileColor;
                      if (isWall) {
                        tileColor = const Color(0xFF334155);
                      } else if (isPlayer) {
                        tileColor = AppTheme.primarySeed;
                      } else if (isGoal) {
                        tileColor = AppTheme.goldAccent.withValues(alpha: 0.25);
                      } else if (isStart) {
                        tileColor = AppTheme.mazeColor.withValues(alpha: 0.16);
                      } else {
                        tileColor = colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.55);
                      }

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 140),
                        decoration: BoxDecoration(
                          color: tileColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: isPlayer
                              ? const Icon(
                                  Icons.directions_run_rounded,
                                  color: Colors.white,
                                  size: 24,
                                )
                              : isGoal
                                  ? const Icon(
                                      Icons.flag_rounded,
                                      color: AppTheme.goldAccent,
                                      size: 24,
                                    )
                                  : isStart
                                      ? const Icon(
                                          Icons.trip_origin_rounded,
                                          color: AppTheme.mazeColor,
                                          size: 16,
                                        )
                                      : null,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // Directional D-Pad controls
              Column(
                children: [
                  _DirButton(
                    icon: Icons.keyboard_arrow_up_rounded,
                    onPressed: () => _move(-1, 0),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _DirButton(
                        icon: Icons.keyboard_arrow_left_rounded,
                        onPressed: () => _move(0, -1),
                      ),
                      const SizedBox(width: 14),
                      FilledButton.tonalIcon(
                        onPressed: () => _loadLevel(_levelIndex),
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        label: const Text('Reset'),
                      ),
                      const SizedBox(width: 14),
                      _DirButton(
                        icon: Icons.keyboard_arrow_right_rounded,
                        onPressed: () => _move(0, 1),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  _DirButton(
                    icon: Icons.keyboard_arrow_down_rounded,
                    onPressed: () => _move(1, 0),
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

class _DirButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _DirButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      height: 48,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: AppTheme.mazeColor,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Icon(icon, size: 30, color: Colors.white),
      ),
    );
  }
}
