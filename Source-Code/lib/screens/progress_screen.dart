import 'package:flutter/material.dart';
import '../models/game_models.dart';
import '../services/rewards_service.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final unlockedIds = appState.unlockedBadgeIds;

    final gameTargets = <(GameType, Color, int)>[
      (GameType.sudoku, AppTheme.sudokuColor, 10),
      (GameType.pattern, AppTheme.patternColor, 36),
      (GameType.riddles, AppTheme.riddlesColor, 36),
      (GameType.maze, AppTheme.mazeColor, 12),
    ];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Student Progress',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _SummaryMetric(
                      label: 'Total Points',
                      value: '${appState.totalPoints}',
                      color: AppTheme.goldAccent,
                    ),
                    _SummaryMetric(
                      label: 'Completed',
                      value: '${appState.completedCount}',
                      color: AppTheme.mazeColor,
                    ),
                    _SummaryMetric(
                      label: 'Badges',
                      value:
                          '${unlockedIds.length}/${AppState.allBadges.length}',
                      color: AppTheme.primarySeed,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Daily Activity (Last 7 Days)',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: ActivityBarChart(dailyActivity: appState.dailyActivity),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Game-Wise Performance',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: gameTargets.map((item) {
                    final (type, color, target) = item;
                    final solved = appState.completedCountForGame(type);
                    final pts = appState.pointsForGame(type);
                    final ratio = (solved / target).clamp(0.0, 1.0);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(type.icon, size: 18, color: color),
                              const SizedBox(width: 6),
                              Text(
                                type.label,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                '$solved solved • $pts pts',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          LinearProgressIndicator(
                            value: ratio,
                            minHeight: 8,
                            borderRadius: BorderRadius.circular(8),
                            color: color,
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Difficulty-Wise Statistics',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Row(
              children: Difficulty.values.map((diff) {
                final count = appState.completedCountForDifficulty(diff);
                return Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 8,
                      ),
                      child: Column(
                        children: [
                          Text(
                            '$count',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            diff.label,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            const Text(
              'Achievement Badges',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: AppState.allBadges.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.55,
              ),
              itemBuilder: (context, idx) {
                final badge = AppState.allBadges[idx];
                final unlocked = unlockedIds.contains(badge.id);
                return Card(
                  margin: EdgeInsets.zero,
                  color: unlocked
                      ? AppTheme.goldAccent.withValues(alpha: 0.14)
                      : null,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Text(
                              badge.emoji,
                              style: TextStyle(
                                fontSize: 22,
                                color: unlocked ? null : Colors.grey,
                              ),
                            ),
                            const Spacer(),
                            Icon(
                              unlocked
                                  ? Icons.verified_rounded
                                  : Icons.lock_outline_rounded,
                              size: 18,
                              color: unlocked
                                  ? AppTheme.goldAccent
                                  : Colors.grey,
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          badge.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          badge.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _SummaryMetric({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
