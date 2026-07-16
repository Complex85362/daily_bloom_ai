import "dart:async";
import "package:equatable/equatable.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../domain/entities/badge_entity.dart";
import "../../domain/entities/user_stats_entity.dart";
import "../../domain/repositories/gamification_repository.dart";
import "../../domain/usecases/record_chat_interaction.dart";

part "gamification_event.dart";
part "gamification_state.dart";

/// Owns the live view of the current user is points/streak/level/badges,
/// and is the single place `RecordChatInteraction` gets triggered from
/// (called by the UI right after ChatBloc reports a successful exchange).
class GamificationBloc extends Bloc<GamificationEvent, GamificationState> {
  final RecordChatInteraction recordChatInteraction;
  final GamificationRepository repository;
  StreamSubscription<UserStatsEntity>? _statsSub;

  GamificationBloc({required this.recordChatInteraction, required this.repository})
      : super(const GamificationState()) {
    on<GamificationStarted>(_onStarted);
    on<InteractionRecorded>(_onInteractionRecorded);
    on<_StatsUpdated>((event, emit) => emit(state.copyWith(stats: event.stats, justEarned: const [])));
  }

  void _onStarted(GamificationStarted event, Emitter<GamificationState> emit) {
    _statsSub?.cancel();
    _statsSub = repository.watchUserStats(event.uid).listen((stats) => add(_StatsUpdated(stats)));
  }

  Future<void> _onInteractionRecorded(InteractionRecorded event, Emitter<GamificationState> emit) async {
    final result = await recordChatInteraction(
      RecordChatInteractionParams(uid: event.uid, displayName: event.displayName),
    );
    result.fold(
          (failure) {}, // Silently ignore -- gamification must never block chat.
          (data) {
        final (stats, newBadgeIds) = data;
        final badges = BadgeCatalogue.all.where((b) => newBadgeIds.contains(b.id)).toList();
        emit(state.copyWith(stats: stats, justEarned: badges));
      },
    );
  }

  @override
  Future<void> close() {
    _statsSub?.cancel();
    return super.close();
  }
}