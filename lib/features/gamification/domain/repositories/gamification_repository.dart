import "package:dartz/dartz.dart";
import "../../../../core/error/failures.dart";
import "../entities/user_stats_entity.dart";

abstract class GamificationRepository {

  Future<Either<Failure, (UserStatsEntity, List<String> newlyEarnedBadgeIds)>> recordInteraction({
    required String uid,
    required String displayName,
    int pointsPerInteraction,
  });

  Stream<UserStatsEntity> watchUserStats(String uid);

  Future<Either<Failure, List<UserStatsEntity>>> getLeaderboard({int limit});
}