import 'package:flutter/material.dart';

/// Puzzle categories available in LogicGames.
enum GameType {
  sudoku,
  pattern,
  riddles,
  maze,
}

extension GameTypeMeta on GameType {
  String get label {
    switch (this) {
      case GameType.sudoku:
        return 'Sudoku';
      case GameType.pattern:
        return 'Pattern Puzzle';
      case GameType.riddles:
        return 'Logic Riddles';
      case GameType.maze:
        return 'Maze Challenge';
    }
  }

  String get subtitle {
    switch (this) {
      case GameType.sudoku:
        return 'Fill the 9x9 grid with logic';
      case GameType.pattern:
        return 'Spot shapes, colors & numbers';
      case GameType.riddles:
        return 'Solve clever brain teasers';
      case GameType.maze:
        return 'Find the path to the goal';
    }
  }

  IconData get icon {
    switch (this) {
      case GameType.sudoku:
        return Icons.grid_on_rounded;
      case GameType.pattern:
        return Icons.auto_awesome_mosaic_rounded;
      case GameType.riddles:
        return Icons.psychology_rounded;
      case GameType.maze:
        return Icons.route_rounded;
    }
  }
}

/// Difficulty tiers across all four puzzle modules.
enum Difficulty {
  easy,
  medium,
  hard,
}

extension DifficultyMeta on Difficulty {
  String get label {
    switch (this) {
      case Difficulty.easy:
        return 'Easy';
      case Difficulty.medium:
        return 'Medium';
      case Difficulty.hard:
        return 'Hard';
    }
  }

  int get basePoints {
    switch (this) {
      case Difficulty.easy:
        return 20;
      case Difficulty.medium:
        return 35;
      case Difficulty.hard:
        return 50;
    }
  }

  int get noHintBonus {
    switch (this) {
      case Difficulty.easy:
        return 5;
      case Difficulty.medium:
        return 10;
      case Difficulty.hard:
        return 15;
    }
  }

  int get maxHints {
    switch (this) {
      case Difficulty.easy:
        return 3;
      case Difficulty.medium:
        return 2;
      case Difficulty.hard:
        return 2;
    }
  }
}

/// Student profile and preferences persisted locally.
class StudentProfile {
  final String nickname;
  final String avatarEmoji;
  final String classroomName;
  final bool isDarkMode;

  const StudentProfile({
    required this.nickname,
    required this.avatarEmoji,
    required this.classroomName,
    required this.isDarkMode,
  });

  factory StudentProfile.defaults() => const StudentProfile(
        nickname: 'Alex Explorer',
        avatarEmoji: '🦊',
        classroomName: 'Grade 6 - Logic Stars',
        isDarkMode: false,
      );

  StudentProfile copyWith({
    String? nickname,
    String? avatarEmoji,
    String? classroomName,
    bool? isDarkMode,
  }) {
    return StudentProfile(
      nickname: nickname ?? this.nickname,
      avatarEmoji: avatarEmoji ?? this.avatarEmoji,
      classroomName: classroomName ?? this.classroomName,
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }

  Map<String, dynamic> toJson() => {
        'nickname': nickname,
        'avatarEmoji': avatarEmoji,
        'classroomName': classroomName,
        'isDarkMode': isDarkMode,
      };

  factory StudentProfile.fromJson(Map<String, dynamic> json) {
    return StudentProfile(
      nickname: (json['nickname'] as String?) ?? 'Alex Explorer',
      avatarEmoji: (json['avatarEmoji'] as String?) ?? '🦊',
      classroomName:
          (json['classroomName'] as String?) ?? 'Grade 6 - Logic Stars',
      isDarkMode: (json['isDarkMode'] as bool?) ?? false,
    );
  }
}

/// Record of a completed puzzle to prevent duplicate point rewards.
class PuzzleCompletionRecord {
  final String puzzleId;
  final GameType gameType;
  final Difficulty difficulty;
  final int pointsEarned;
  final bool usedHint;
  final String completedAtIso;

  const PuzzleCompletionRecord({
    required this.puzzleId,
    required this.gameType,
    required this.difficulty,
    required this.pointsEarned,
    required this.usedHint,
    required this.completedAtIso,
  });

  Map<String, dynamic> toJson() => {
        'puzzleId': puzzleId,
        'gameType': gameType.name,
        'difficulty': difficulty.name,
        'pointsEarned': pointsEarned,
        'usedHint': usedHint,
        'completedAtIso': completedAtIso,
      };

  factory PuzzleCompletionRecord.fromJson(Map<String, dynamic> json) {
    return PuzzleCompletionRecord(
      puzzleId: json['puzzleId'] as String,
      gameType: GameType.values.firstWhere(
        (e) => e.name == json['gameType'],
        orElse: () => GameType.sudoku,
      ),
      difficulty: Difficulty.values.firstWhere(
        (e) => e.name == json['difficulty'],
        orElse: () => Difficulty.easy,
      ),
      pointsEarned: (json['pointsEarned'] as num).toInt(),
      usedHint: (json['usedHint'] as bool?) ?? false,
      completedAtIso: json['completedAtIso'] as String,
    );
  }
}

/// Achievement badge definition.
class BadgeItem {
  final String id;
  final String title;
  final String description;
  final String emoji;

  const BadgeItem({
    required this.id,
    required this.title,
    required this.description,
    required this.emoji,
  });
}

/// Pattern types supported in the Pattern Recognition module.
enum PatternVisualType {
  number,
  shape,
  color,
}

/// A single item in a pattern sequence.
class PatternToken {
  final String label;
  final Color? color;
  final IconData? icon;

  const PatternToken({
    required this.label,
    this.color,
    this.icon,
  });
}

/// Pattern Recognition question model.
class PatternQuestion {
  final String id;
  final Difficulty difficulty;
  final PatternVisualType visualType;
  final String prompt;
  final List<PatternToken> sequence; // Use '?' token for missing item
  final List<PatternToken> options;
  final int correctIndex;
  final String strategyHint;
  final String explanation;

  const PatternQuestion({
    required this.id,
    required this.difficulty,
    required this.visualType,
    required this.prompt,
    required this.sequence,
    required this.options,
    required this.correctIndex,
    required this.strategyHint,
    required this.explanation,
  });
}

/// Logical Riddle question model.
class LogicRiddle {
  final String id;
  final Difficulty difficulty;
  final String category;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String strategyHint;
  final String explanation;

  const LogicRiddle({
    required this.id,
    required this.difficulty,
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.strategyHint,
    required this.explanation,
  });
}

/// Maze level definition.
class MazeLevel {
  final String id;
  final int levelNumber;
  final String title;
  final Difficulty difficulty;
  final List<List<int>> grid; // 0 = open path, 1 = wall
  final int startRow;
  final int startCol;
  final int goalRow;
  final int goalCol;
  final int parMoves;
  final String strategyHint;

  const MazeLevel({
    required this.id,
    required this.levelNumber,
    required this.title,
    required this.difficulty,
    required this.grid,
    required this.startRow,
    required this.startCol,
    required this.goalRow,
    required this.goalCol,
    required this.parMoves,
    required this.strategyHint,
  });
}

/// Sample classroom tournament leaderboard entry.
class TournamentEntry {
  final String nickname;
  final String avatarEmoji;
  final int points;
  final int puzzlesSolved;
  final bool isCurrentUser;

  const TournamentEntry({
    required this.nickname,
    required this.avatarEmoji,
    required this.points,
    required this.puzzlesSolved,
    this.isCurrentUser = false,
  });
}

/// Weekly classroom challenge model.
class WeeklyChallenge {
  final String id;
  final String title;
  final String description;
  final GameType? targetGame;
  final int targetCount;
  final int rewardPoints;

  const WeeklyChallenge({
    required this.id,
    required this.title,
    required this.description,
    required this.targetGame,
    required this.targetCount,
    required this.rewardPoints,
  });
}
