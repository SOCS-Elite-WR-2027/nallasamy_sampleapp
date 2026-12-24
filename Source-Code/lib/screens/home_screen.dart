import 'package:flutter/material.dart';
import '../games/maze/maze_screen.dart';
import '../games/pattern/pattern_screen.dart';
import '../games/riddles/riddles_screen.dart';
import '../games/sudoku/sudoku_screen.dart';
import '../models/game_models.dart';
import '../services/rewards_service.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'tournament_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openGame(BuildContext context, GameType type) {
    final Widget page = switch (type) {
      GameType.sudoku => const SudokuScreen(),
      GameType.pattern => const PatternScreen(),
      GameType.riddles => const RiddlesScreen(),
      GameType.maze => const MazeScreen(),
    };
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final profile = appState.profile;
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const LogicGamesLogo(size: 46),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'LogicGames',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      ),
                    ),
                    Text(
                      'Train your brain every day!',
                      style: TextStyle(
                        fontSize: 13,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton.filledTonal(
                  tooltip: 'Classroom Tournament',
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const TournamentScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.emoji_events_rounded),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor:
                          colorScheme.primary.withValues(alpha: 0.14),
                      child: Text(
                        profile.avatarEmoji,
                        style: const TextStyle(fontSize: 28),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome back, ${profile.nickname}!',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            profile.classroomName,
                            style: TextStyle(
                              fontSize: 13,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _StatTile(
                    icon: Icons.stars_rounded,
                    color: AppTheme.goldAccent,
                    label: 'Total Points',
                    value: '${appState.totalPoints}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatTile(
                    icon: Icons.check_circle_rounded,
                    color: AppTheme.mazeColor,
                    label: 'Puzzles Solved',
                    value: '${appState.completedCount}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Text(
              'Puzzle Categories',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.82,
              children: [
                CategoryCard(
                  gameType: GameType.sudoku,
                  color: AppTheme.sudokuColor,
                  solvedCount: appState.completedCountForGame(GameType.sudoku),
                  pointsEarned: appState.pointsForGame(GameType.sudoku),
                  onTap: () => _openGame(context, GameType.sudoku),
                ),
                CategoryCard(
                  gameType: GameType.pattern,
                  color: AppTheme.patternColor,
                  solvedCount: appState.completedCountForGame(GameType.pattern),
                  pointsEarned: appState.pointsForGame(GameType.pattern),
                  onTap: () => _openGame(context, GameType.pattern),
                ),
                CategoryCard(
                  gameType: GameType.riddles,
                  color: AppTheme.riddlesColor,
                  solvedCount: appState.completedCountForGame(GameType.riddles),
                  pointsEarned: appState.pointsForGame(GameType.riddles),
                  onTap: () => _openGame(context, GameType.riddles),
                ),
                CategoryCard(
                  gameType: GameType.maze,
                  color: AppTheme.mazeColor,
                  solvedCount: appState.completedCountForGame(GameType.maze),
                  pointsEarned: appState.pointsForGame(GameType.maze),
                  onTap: () => _openGame(context, GameType.maze),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.goldAccent.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.emoji_events_rounded,
                    color: AppTheme.goldAccent,
                  ),
                ),
                title: const Text(
                  'Classroom Tournament',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                subtitle: const Text(
                  'Check demo class rankings & weekly challenges',
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const TournamentScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  const _StatTile({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
