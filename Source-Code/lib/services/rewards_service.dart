import 'package:flutter/material.dart';
import '../models/game_models.dart';
import 'storage_service.dart';

/// Result returned when a puzzle is completed.
class RewardOutcome {
  final int pointsAwarded;
  final int basePoints;
  final int bonusPoints;
  final bool alreadyCompleted;
  final List<BadgeItem> newlyUnlockedBadges;

  const RewardOutcome({
    required this.pointsAwarded,
    required this.basePoints,
    required this.bonusPoints,
    required this.alreadyCompleted,
    required this.newlyUnlockedBadges,
  });
}

/// Central reactive state for profile, scores, hints, completions, and badges.
class AppState extends ChangeNotifier {
  final StorageService _storage;

  StudentProfile _profile;
  int _totalPoints;
  List<PuzzleCompletionRecord> _completions;
  Map<String, int> _dailyActivity;

  AppState(this._storage)
      : _profile = _storage.loadProfile(),
        _totalPoints = _storage.loadTotalPoints(),
        _completions = _storage.loadCompletions(),
        _dailyActivity = _storage.loadDailyActivity();

  StudentProfile get profile => _profile;
  int get totalPoints => _totalPoints;
  List<PuzzleCompletionRecord> get completions =>
      List.unmodifiable(_completions);
  Map<String, int> get dailyActivity => Map.unmodifiable(_dailyActivity);
  int get completedCount => _completions.length;

  static const List<BadgeItem> allBadges = [
    BadgeItem(
      id: 'first_step',
      title: 'First Spark',
      description: 'Complete your very first puzzle.',
      emoji: '🌟',
    ),
    BadgeItem(
      id: 'no_hint_hero',
      title: 'Pure Logic',
      description: 'Solve 3 puzzles without using any hints.',
      emoji: '🧠',
    ),
    BadgeItem(
      id: 'sudoku_solver',
      title: 'Grid Master',
      description: 'Complete at least 1 Sudoku puzzle.',
      emoji: '🔢',
    ),
    BadgeItem(
      id: 'pattern_pro',
      title: 'Pattern Detective',
      description: 'Solve 5 Pattern Recognition puzzles.',
      emoji: '🔷',
    ),
    BadgeItem(
      id: 'riddle_whiz',
      title: 'Riddle Scholar',
      description: 'Solve 5 Logical Riddles.',
      emoji: '💡',
    ),
    BadgeItem(
      id: 'maze_runner',
      title: 'Maze Pathfinder',
      description: 'Complete 3 Maze Challenge levels.',
      emoji: '🧭',
    ),
    BadgeItem(
      id: 'century_club',
      title: '100+ Club',
      description: 'Earn 100 or more total points.',
      emoji: '🏆',
    ),
    BadgeItem(
      id: 'champion_500',
      title: 'Logic Champion',
      description: 'Earn 500 or more total points.',
      emoji: '👑',
    ),
  ];

  bool isPuzzleCompleted(String puzzleId) {
    return _completions.any((r) => r.puzzleId == puzzleId);
  }

  int completedCountForGame(GameType type) {
    return _completions.where((r) => r.gameType == type).length;
  }

  int completedCountForDifficulty(Difficulty difficulty) {
    return _completions.where((r) => r.difficulty == difficulty).length;
  }

  int pointsForGame(GameType type) {
    return _completions
        .where((r) => r.gameType == type)
        .fold(0, (sum, r) => sum + r.pointsEarned);
  }

  Set<String> get unlockedBadgeIds {
    final unlocked = <String>{};
    if (_completions.isNotEmpty) unlocked.add('first_step');
    if (_completions.where((r) => !r.usedHint).length >= 3) {
      unlocked.add('no_hint_hero');
    }
    if (completedCountForGame(GameType.sudoku) >= 1) {
      unlocked.add('sudoku_solver');
    }
    if (completedCountForGame(GameType.pattern) >= 5) {
      unlocked.add('pattern_pro');
    }
    if (completedCountForGame(GameType.riddles) >= 5) {
      unlocked.add('riddle_whiz');
    }
    if (completedCountForGame(GameType.maze) >= 3) {
      unlocked.add('maze_runner');
    }
    if (_totalPoints >= 100) unlocked.add('century_club');
    if (_totalPoints >= 500) unlocked.add('champion_500');
    return unlocked;
  }

  List<BadgeItem> get unlockedBadges {
    final ids = unlockedBadgeIds;
    return allBadges.where((b) => ids.contains(b.id)).toList();
  }

  Future<void> updateProfile({
    String? nickname,
    String? avatarEmoji,
    String? classroomName,
    bool? isDarkMode,
  }) async {
    _profile = _profile.copyWith(
      nickname: nickname,
      avatarEmoji: avatarEmoji,
      classroomName: classroomName,
      isDarkMode: isDarkMode,
    );
    await _storage.saveProfile(_profile);
    notifyListeners();
  }

  /// Records puzzle completion, preventing duplicate points for already-solved puzzles.
  Future<RewardOutcome> recordPuzzleCompletion({
    required String puzzleId,
    required GameType gameType,
    required Difficulty difficulty,
    required bool usedHint,
  }) async {
    if (isPuzzleCompleted(puzzleId)) {
      return const RewardOutcome(
        pointsAwarded: 0,
        basePoints: 0,
        bonusPoints: 0,
        alreadyCompleted: true,
        newlyUnlockedBadges: [],
      );
    }

    final beforeBadges = unlockedBadgeIds;
    final base = difficulty.basePoints;
    final bonus = usedHint ? 0 : difficulty.noHintBonus;
    final totalEarned = base + bonus;

    final now = DateTime.now();
    final dateKey =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    final record = PuzzleCompletionRecord(
      puzzleId: puzzleId,
      gameType: gameType,
      difficulty: difficulty,
      pointsEarned: totalEarned,
      usedHint: usedHint,
      completedAtIso: now.toIso8601String(),
    );

    _completions = [..._completions, record];
    _totalPoints += totalEarned;
    _dailyActivity = {
      ..._dailyActivity,
      dateKey: (_dailyActivity[dateKey] ?? 0) + 1,
    };

    await Future.wait([
      _storage.saveCompletions(_completions),
      _storage.saveTotalPoints(_totalPoints),
      _storage.saveDailyActivity(_dailyActivity),
    ]);

    final afterBadges = unlockedBadgeIds;
    final newIds = afterBadges.difference(beforeBadges);
    final newBadges =
        allBadges.where((b) => newIds.contains(b.id)).toList();

    notifyListeners();

    return RewardOutcome(
      pointsAwarded: totalEarned,
      basePoints: base,
      bonusPoints: bonus,
      alreadyCompleted: false,
      newlyUnlockedBadges: newBadges,
    );
  }

  /// Demo leaderboard combining sample classroom peers with the student's live score.
  List<TournamentEntry> getDemoLeaderboard() {
    final peers = <TournamentEntry>[
      const TournamentEntry(
        nickname: 'Maya Spark',
        avatarEmoji: '🦉',
        points: 245,
        puzzlesSolved: 9,
      ),
      const TournamentEntry(
        nickname: 'Leo Logic',
        avatarEmoji: '🦁',
        points: 190,
        puzzlesSolved: 7,
      ),
      const TournamentEntry(
        nickname: 'Zara Cube',
        avatarEmoji: '🐼',
        points: 140,
        puzzlesSolved: 5,
      ),
      const TournamentEntry(
        nickname: 'Sam Maze',
        avatarEmoji: '🐸',
        points: 85,
        puzzlesSolved: 3,
      ),
      TournamentEntry(
        nickname: _profile.nickname,
        avatarEmoji: _profile.avatarEmoji,
        points: _totalPoints,
        puzzlesSolved: _completions.length,
        isCurrentUser: true,
      ),
    ];

    peers.sort((a, b) {
      final pCmp = b.points.compareTo(a.points);
      if (pCmp != 0) return pCmp;
      return b.puzzlesSolved.compareTo(a.puzzlesSolved);
    });
    return peers;
  }

  static const List<WeeklyChallenge> weeklyChallenges = [
    WeeklyChallenge(
      id: 'wc_sudoku',
      title: 'Sudoku Sprinter',
      description: 'Complete 2 Sudoku puzzles this week.',
      targetGame: GameType.sudoku,
      targetCount: 2,
      rewardPoints: 40,
    ),
    WeeklyChallenge(
      id: 'wc_pattern',
      title: 'Pattern Spotter',
      description: 'Solve 5 Pattern Recognition puzzles.',
      targetGame: GameType.pattern,
      targetCount: 5,
      rewardPoints: 35,
    ),
    WeeklyChallenge(
      id: 'wc_maze',
      title: 'Maze Navigator',
      description: 'Clear 3 Maze Challenge levels.',
      targetGame: GameType.maze,
      targetCount: 3,
      rewardPoints: 35,
    ),
  ];

  Future<void> resetProgress() async {
    _completions = [];
    _totalPoints = 0;
    _dailyActivity = {};
    await _storage.clearAllProgress();
    notifyListeners();
  }
}

/// InheritedNotifier scope to access [AppState] cleanly across the widget tree.
class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState notifier,
    required super.child,
  }) : super(notifier: notifier);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in widget tree');
    return scope!.notifier!;
  }
}
