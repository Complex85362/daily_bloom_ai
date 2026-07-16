part of "gamification_bloc.dart";

class GamificationState extends Equatable {
  final UserStatsEntity? stats;
  final List<BadgeEntity> justEarned;

  const GamificationState({this.stats, this.justEarned = const []});

  GamificationState copyWith({UserStatsEntity? stats, List<BadgeEntity>? justEarned}) {
    return GamificationState(stats: stats ?? this.stats, justEarned: justEarned ?? const []);
  }

  @override
  List<Object?> get props => [stats, justEarned];
}