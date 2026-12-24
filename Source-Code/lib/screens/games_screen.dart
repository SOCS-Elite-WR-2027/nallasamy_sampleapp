import 'package:flutter/material.dart';
import '../games/maze/maze_screen.dart';
import '../games/pattern/pattern_screen.dart';
import '../games/riddles/riddles_screen.dart';
import '../games/sudoku/sudoku_screen.dart';
import '../models/game_models.dart';
import '../services/rewards_service.dart';
import '../theme/app_theme.dart';
import 'tournament_screen.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);

    final games = [
      (
        type: GameType.sudoku,
        color: AppTheme.sudokuColor,
        screen: const SudokuScreen(),
        details: '9x9 grid • Easy, Medium, Hard • Strategy hints',
      ),
      (
        type: GameType.pattern,
        color: AppTheme.patternColor,
        screen: const PatternScreen(),
        details: '36 visual sequences • Numbers, Shapes & Colors',
      ),
      (
        type: GameType.riddles,
        color: AppTheme.riddlesColor,
        screen: const RiddlesScreen(),
        details: '36 brain teasers • Math, Word & Logic challenges',
      ),
      (
        type: GameType.maze,
        color: AppTheme.mazeColor,
        screen: const MazeScreen(),
        details: '12 playable mazes • Wall collision & move counter',
      ),
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'All Puzzle Games',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          Text(
            'Choose a game to sharpen your logic and earn points!',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          ...games.map((g) {
            final solved = appState.completedCountForGame(g.type);
            final pts = appState.pointsForGame(g.type);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                margin: EdgeInsets.zero,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => g.screen),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: g.color.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(g.type.icon, color: g.color, size: 30),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                g.type.label,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                g.details,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '$solved solved  •  $pts pts',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: g.color,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.play_circle_fill_rounded, size: 34),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 6),
          FilledButton.tonalIcon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const TournamentScreen()),
              );
            },
            icon: const Icon(Icons.emoji_events_rounded),
            label: const Text('Open Classroom Tournament (Demo)'),
          ),
        ],
      ),
    );
  }
}
