import "package:dartz/dartz.dart";
import "package:equatable/equatable.dart";
import "../../../../core/error/failures.dart";
import "../../../../core/usecase/usecase.dart";
import "../entities/user_stats_entity.dart";
import "../repositories/gamification_repository.dart";

class GetLeaderboardParams extends Equatable {
  final int limit;
  const GetLeaderboardParams({this.limit = 20});
  @override
  List<Object?> get props => [limit];
}

class GetLeaderboard implements UseCase<List<UserStatsEntity>, GetLeaderboardParams> {
  final GamificationRepository repository;
  GetLeaderboard(this.repository);

  @override
  Future<Either<Failure, List<UserStatsEntity>>> call(GetLeaderboardParams params) {
    return repository.getLeaderboard(limit: params.limit);
  }
}