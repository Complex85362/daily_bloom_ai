part of "gamification_bloc.dart";

abstract class GamificationEvent extends Equatable {
  const GamificationEvent();
  @override
  List<Object?> get props => [];
}

class GamificationStarted extends GamificationEvent {
  final String uid;
  const GamificationStarted(this.uid);
  @override
  List<Object?> get props => [uid];
}

class InteractionRecorded extends GamificationEvent {
  final String uid;
  final String displayName;
  const InteractionRecorded({required this.uid, required this.displayName});
  @override
  List<Object?> get props => [uid, displayName];
}

class _StatsUpdated extends GamificationEvent {
  final UserStatsEntity stats;
  const _StatsUpdated(this.stats);
  @override
  List<Object?> get props => [stats];
}