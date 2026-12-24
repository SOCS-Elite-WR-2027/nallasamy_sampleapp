import 'package:flutter/material.dart';
import '../../data/pattern_questions.dart';
import '../../models/game_models.dart';
import '../../services/rewards_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class PatternScreen extends StatefulWidget {
  const PatternScreen({super.key});

  @override
  State<PatternScreen> createState() => _PatternScreenState();
}

class _PatternScreenState extends State<PatternScreen> {
  Difficulty _difficulty = Difficulty.easy;
  int _questionIndex = 0;
  int? _selectedOption;
  bool _submitted = false;
  int _hintsUsed = 0;
  int _sessionScore = 0;

  List<PatternQuestion> get _questions => patternQuestionsData
      .where((q) => q.difficulty == _difficulty)
      .toList();

  PatternQuestion get _currentQuestion => _questions[_questionIndex];

  void _changeDifficulty(Difficulty diff) {
    setState(() {
      _difficulty = diff;
      _questionIndex = 0;
      _selectedOption = null;
      _submitted = false;
      _hintsUsed = 0;
    });
  }

  Future<void> _useHint() async {
    if (_hintsUsed >= _difficulty.maxHints) return;
    setState(() => _hintsUsed++);
    await showStrategyHintDialog(
      context,
      title: 'Pattern Strategy Hint',
      strategyText: _currentQuestion.strategyHint,
      hintsRemaining: _difficulty.maxHints - _hintsUsed,
    );
  }

  Future<void> _selectAnswer(int index) async {
    if (_submitted) return;
    setState(() {
      _selectedOption = index;
      _submitted = true;
    });

    final isCorrect = index == _currentQuestion.correctIndex;
    if (!isCorrect) return;

    final appState = AppStateScope.of(context);
    final outcome = await appState.recordPuzzleCompletion(
      puzzleId: _currentQuestion.id,
      gameType: GameType.pattern,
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
        title: 'Pattern Solved!',
        subtitle: _currentQuestion.explanation,
        outcome: outcome,
      );
    }
  }

  void _nextQuestion() {
    setState(() {
      _questionIndex = (_questionIndex + 1) % _questions.length;
      _selectedOption = null;
      _submitted = false;
      _hintsUsed = 0;
    });
  }

  Widget _buildTokenTile(PatternToken token, {bool isQuestion = false}) {
    final isMissing = token.label == '?';
    if (isMissing) {
      return Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: AppTheme.patternColor.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppTheme.patternColor,
            width: 2,
          ),
        ),
        child: const Center(
          child: Text(
            '?',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: AppTheme.patternColor,
            ),
          ),
        ),
      );
    }

    if (token.icon != null) {
      return Container(
        width: isQuestion ? 54 : 44,
        height: isQuestion ? 54 : 44,
        decoration: BoxDecoration(
          color: (token.color ?? AppTheme.patternColor).withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(
          token.icon,
          color: token.color ?? AppTheme.patternColor,
          size: isQuestion ? 30 : 26,
        ),
      );
    }

    if (token.color != null) {
      return Container(
        width: isQuestion ? 54 : 38,
        height: isQuestion ? 54 : 38,
        decoration: BoxDecoration(
          color: token.color,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.black12),
        ),
      );
    }

    return Container(
      constraints: const BoxConstraints(minWidth: 52, minHeight: 52),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.patternColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: Text(
          token.label,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = _currentQuestion;
    final appState = AppStateScope.of(context);
    final alreadySolved = appState.isPuzzleCompleted(q.id);
    final maxHints = _difficulty.maxHints;

    return Scaffold(
      appBar: AppBar(title: const Text('Pattern Puzzle')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DifficultySelector(
                selected: _difficulty,
                accentColor: AppTheme.patternColor,
                onSelected: _changeDifficulty,
              ),
              const SizedBox(height: 12),
              GameStatsHeader(
                accentColor: AppTheme.patternColor,
                hintsRemaining: maxHints - _hintsUsed,
                maxHints: maxHints,
                statusLabel:
                    'Q ${_questionIndex + 1}/${_questions.length}  •  Session: $_sessionScore pts',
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
                          Text(
                            q.visualType.name.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.patternColor,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const Spacer(),
                          if (alreadySolved)
                            const Chip(
                              label: Text('Solved'),
                              avatar: Icon(Icons.check_circle, size: 16),
                              visualDensity: VisualDensity.compact,
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        q.prompt,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        alignment: WrapAlignment.center,
                        children: q.sequence
                            .map((t) => _buildTokenTile(t, isQuestion: true))
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: q.options.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.85,
                ),
                itemBuilder: (context, idx) {
                  final opt = q.options[idx];
                  final isSelected = _selectedOption == idx;
                  final isCorrect = idx == q.correctIndex;

                  Color? cardColor;
                  if (_submitted) {
                    if (isCorrect) {
                      cardColor = Colors.green.withValues(alpha: 0.18);
                    } else if (isSelected) {
                      cardColor = Colors.red.withValues(alpha: 0.18);
                    }
                  }

                  return Card(
                    color: cardColor,
                    margin: EdgeInsets.zero,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: _submitted ? null : () => _selectAnswer(idx),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildTokenTile(opt),
                            if (opt.icon != null || opt.color != null) ...[
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  opt.label,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              if (_submitted) ...[
                const SizedBox(height: 16),
                Card(
                  color: _selectedOption == q.correctIndex
                      ? Colors.green.withValues(alpha: 0.12)
                      : Colors.orange.withValues(alpha: 0.14),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _selectedOption == q.correctIndex
                              ? 'Great job! Correct pattern!'
                              : 'Not quite — here is why:',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(q.explanation),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            if (_selectedOption != q.correctIndex)
                              OutlinedButton(
                                onPressed: () => setState(() {
                                  _selectedOption = null;
                                  _submitted = false;
                                }),
                                child: const Text('Try Again'),
                              ),
                            const Spacer(),
                            FilledButton.icon(
                              onPressed: _nextQuestion,
                              icon: const Icon(Icons.arrow_forward_rounded),
                              label: const Text('Next Question'),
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
