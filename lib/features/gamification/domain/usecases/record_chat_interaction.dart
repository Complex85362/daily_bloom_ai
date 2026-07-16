import "package:dartz/dartz.dart";
import "package:equatable/equatable.dart";
import "../../../../core/error/failures.dart";
import "../../../../core/usecase/usecase.dart";
import "../entities/user_stats_entity.dart";
import "../repositories/gamification_repository.dart";

class RecordChatInteractionParams extends Equatable {
  final String uid;
  final String displayName;
  const RecordChatInteractionParams({required this.uid, required this.displayName});
  @override
  List<Object?> get props => [uid, displayName];
}


class RecordChatInteraction implements UseCase<(UserStatsEntity, List<String>), RecordChatInteractionParams> {
  final GamificationRepository repository;
  RecordChatInteraction(this.repository);

  @override
  Future<Either<Failure, (UserStatsEntity, List<String>)>> call(RecordChatInteractionParams params) {
    return repository.recordInteraction(uid: params.uid, displayName: params.displayName, pointsPerInteraction: 10);
  }
}