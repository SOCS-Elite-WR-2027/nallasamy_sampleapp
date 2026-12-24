import 'package:flutter/material.dart';
import '../../data/riddle_questions.dart';
import '../../models/game_models.dart';
import '../../services/rewards_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class RiddlesScreen extends StatefulWidget {
  const RiddlesScreen({super.key});

  @override
  State<RiddlesScreen> createState() => _RiddlesScreenState();
}

class _RiddlesScreenState extends State<RiddlesScreen> {
  Difficulty _difficulty = Difficulty.easy;
  int _index = 0;
  int? _selectedIndex;
  bool _submitted = false;
  int _hintsUsed = 0;
  int _sessionScore = 0;

  List<LogicRiddle> get _riddles =>
      riddleQuestionsData.where((r) => r.difficulty == _difficulty).toList();

  LogicRiddle get _current => _riddles[_index];

  void _changeDifficulty(Difficulty diff) {
    setState(() {
      _difficulty = diff;
      _index = 0;
      _selectedIndex = null;
      _submitted = false;
      _hintsUsed = 0;
    });
  }

  Future<void> _useHint() async {
    if (_hintsUsed >= _difficulty.maxHints) return;
    setState(() => _hintsUsed++);
    await showStrategyHintDialog(
      context,
      title: 'Riddle Strategy Hint',
      strategyText: _current.strategyHint,
      hintsRemaining: _difficulty.maxHints - _hintsUsed,
    );
  }

  Future<void> _submitAnswer(int optionIdx) async {
    if (_submitted) return;
    setState(() {
      _selectedIndex = optionIdx;
      _submitted = true;
    });

    if (optionIdx != _current.correctIndex) return;

    final appState = AppStateScope.of(context);
    final outcome = await appState.recordPuzzleCompletion(
      puzzleId: _current.id,
      gameType: GameType.riddles,
      difficulty: _difficulty,
      usedHint: _hintsUsed > 0,
    );
    if (!mounted) return;
    setState(() {
      _sessionScore += outcome.pointsAwarded;
    });

    if (outcome.newlyUnlockedBadges.isNotEmpty) {
      await showRewardSuccessDialog(
        context,
        title: 'Riddle Solved!',
        subtitle: _current.explanation,
        outcome: outcome,
      );
    }
  }

  void _nextRiddle() {
    setState(() {
      _index = (_index + 1) % _riddles.length;
      _selectedIndex = null;
      _submitted = false;
      _hintsUsed = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final riddle = _current;
    final appState = AppStateScope.of(context);
    final solvedEarlier = appState.isPuzzleCompleted(riddle.id);
    final maxHints = _difficulty.maxHints;

    return Scaffold(
      appBar: AppBar(title: const Text('Logic Riddles')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DifficultySelector(
                selected: _difficulty,
                accentColor: AppTheme.riddlesColor,
                onSelected: _changeDifficulty,
              ),
              const SizedBox(height: 12),
              GameStatsHeader(
                accentColor: AppTheme.riddlesColor,
                hintsRemaining: maxHints - _hintsUsed,
                maxHints: maxHints,
                statusLabel:
                    'Riddle ${_index + 1}/${_riddles.length}  •  Session: $_sessionScore pts',
                onHintPressed: _useHint,
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  AppTheme.riddlesColor.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              riddle.category,
                              style: const TextStyle(
                                color: AppTheme.riddlesColor,
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const Spacer(),
                          if (solvedEarlier)
                            const Chip(
                              label: Text('Solved'),
                              avatar: Icon(Icons.check_circle, size: 16),
                              visualDensity: VisualDensity.compact,
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        riddle.question,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              ...List.generate(riddle.options.length, (idx) {
                final isSelected = _selectedIndex == idx;
                final isCorrect = idx == riddle.correctIndex;

                Color? tileColor;
                if (_submitted) {
                  if (isCorrect) {
                    tileColor = Colors.green.withValues(alpha: 0.18);
                  } else if (isSelected) {
                    tileColor = Colors.red.withValues(alpha: 0.18);
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    color: tileColor,
                    margin: EdgeInsets.zero,
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      onTap: _submitted ? null : () => _submitAnswer(idx),
                      leading: CircleAvatar(
                        backgroundColor:
                            AppTheme.riddlesColor.withValues(alpha: 0.14),
                        child: Text(
                          String.fromCharCode(65 + idx),
                          style: const TextStyle(
                            color: AppTheme.riddlesColor,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      title: Text(
                        riddle.options[idx],
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                );
              }),
              if (_submitted) ...[
                const SizedBox(height: 6),
                Card(
                  color: _selectedIndex == riddle.correctIndex
                      ? Colors.green.withValues(alpha: 0.12)
                      : Colors.orange.withValues(alpha: 0.14),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _selectedIndex == riddle.correctIndex
                              ? 'Awesome reasoning!'
                              : 'Good try! Here is the explanation:',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          riddle.explanation,
                          style: const TextStyle(height: 1.4),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            if (_selectedIndex != riddle.correctIndex)
                              OutlinedButton(
                                onPressed: () => setState(() {
                                  _selectedIndex = null;
                                  _submitted = false;
                                }),
                                child: const Text('Try Again'),
                              ),
                            const Spacer(),
                            FilledButton.icon(
                              onPressed: _nextRiddle,
                              icon: const Icon(Icons.arrow_forward_rounded),
                              label: const Text('Next Riddle'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
