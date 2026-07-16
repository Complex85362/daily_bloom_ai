import "package:equatable/equatable.dart";
import "badge_entity.dart";

enum UserLevel { beginner, explorer, pro }

extension UserLevelX on UserLevel {
  String get label => switch (this) {
    UserLevel.beginner => "Beginner",
    UserLevel.explorer => "Explorer",
    UserLevel.pro => "Pro",
  };

  /// Points required to REACH this level.
  int get threshold => switch (this) {
    UserLevel.beginner => 0,
    UserLevel.explorer => 100,
    UserLevel.pro => 300,
  };

  static UserLevel fromPoints(int points) {
    if (points >= UserLevel.pro.threshold) return UserLevel.pro;
    if (points >= UserLevel.explorer.threshold) return UserLevel.explorer;
    return UserLevel.beginner;
  }
}

class UserStatsEntity extends Equatable {
  final String uid;
  final String displayName;
  final int points;
  final int currentStreak;
  final int longestStreak;
  final int totalInteractions;
  final DateTime? lastInteractionDate;
  final List<String> earnedBadgeIds;

  const UserStatsEntity({
    required this.uid,
    this.displayName = "",
    this.points = 0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.totalInteractions = 0,
    this.lastInteractionDate,
    this.earnedBadgeIds = const [],
  });

  UserLevel get level => UserLevelX.fromPoints(points);

  List<BadgeEntity> get earnedBadges =>
      BadgeCatalogue.all.where((b) => earnedBadgeIds.contains(b.id)).toList();

  /// Progress (0.0-1.0) toward the next level, for a progress bar.
  double get levelProgress {
    final next = level == UserLevel.pro
        ? null
        : (level == UserLevel.beginner ? UserLevel.explorer : UserLevel.pro);
    if (next == null) return 1.0;
    final span = next.threshold - level.threshold;
    final progressed = points - level.threshold;
    return (progressed / span).clamp(0.0, 1.0);
  }

  UserStatsEntity copyWith({
    int? points,
    int? currentStreak,
    int? longestStreak,
    int? totalInteractions,
    DateTime? lastInteractionDate,
    List<String>? earnedBadgeIds,
  }) {
    return UserStatsEntity(
      uid: uid,
      displayName: displayName,
      points: points ?? this.points,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      totalInteractions: totalInteractions ?? this.totalInteractions,
      lastInteractionDate: lastInteractionDate ?? this.lastInteractionDate,
      earnedBadgeIds: earnedBadgeIds ?? this.earnedBadgeIds,
    );
  }

  @override
  List<Object?> get props =>
      [uid, displayName, points, currentStreak, longestStreak, totalInteractions, lastInteractionDate, earnedBadgeIds];
}