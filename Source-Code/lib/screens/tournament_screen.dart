import 'package:flutter/material.dart';
import '../services/rewards_service.dart';
import '../theme/app_theme.dart';

class TournamentScreen extends StatelessWidget {
  const TournamentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final profile = appState.profile;
    final leaderboard = appState.getDemoLeaderboard();

    return Scaffold(
      appBar: AppBar(title: const Text('Classroom Tournament')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.goldAccent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: AppTheme.goldAccent.withValues(alpha: 0.5),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline_rounded, color: AppTheme.goldAccent),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Demo Mode: Sample classroom leaderboard data is shown locally (no online multiplayer).',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Text(
                        profile.avatarEmoji,
                        style: const TextStyle(fontSize: 32),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              profile.classroomName,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              'Player: ${profile.nickname}  •  ${appState.totalPoints} pts',
                              style: TextStyle(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Sample Class Leaderboard',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              ...List.generate(leaderboard.length, (idx) {
                final entry = leaderboard[idx];
                final rank = idx + 1;
                return Card(
                  color: entry.isCurrentUser
                      ? AppTheme.primarySeed.withValues(alpha: 0.14)
                      : null,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: rank <= 3
                          ? AppTheme.goldAccent.withValues(alpha: 0.2)
                          : Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest,
                      child: Text(
                        '#$rank',
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                    title: Row(
                      children: [
                        Text(entry.avatarEmoji),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            entry.isCurrentUser
                                ? '${entry.nickname} (You)'
                                : entry.nickname,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                    subtitle: Text('${entry.puzzlesSolved} puzzles solved'),
                    trailing: Text(
                      '${entry.points} pts',
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 15,
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 16),
              const Text(
                'Weekly Challenges',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              ...AppState.weeklyChallenges.map((wc) {
                final currentCount = wc.targetGame != null
                    ? appState.completedCountForGame(wc.targetGame!)
                    : appState.completedCount;
                final progress =
                    (currentCount / wc.targetCount).clamp(0.0, 1.0);
                final done = currentCount >= wc.targetCount;
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                wc.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            Chip(
                              label: Text(
                                done ? 'Completed!' : '+${wc.rewardPoints} pts',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                        Text(wc.description),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: progress,
                          minHeight: 7,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
