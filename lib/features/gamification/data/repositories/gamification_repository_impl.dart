import "package:dartz/dartz.dart";
import "../../../../core/error/exceptions.dart";
import "../../../../core/error/failures.dart";
import "../../domain/entities/user_stats_entity.dart";
import "../../domain/repositories/gamification_repository.dart";
import "../datasources/gamification_remote_data_source.dart";

class GamificationRepositoryImpl implements GamificationRepository {
  final GamificationRemoteDataSource remoteDataSource;
  GamificationRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, (UserStatsEntity, List<String>)>> recordInteraction({
    required String uid,
    required String displayName,
    int pointsPerInteraction = 10,
  }) async {
    try {
      final result = await remoteDataSource.recordInteraction(
        uid: uid,
        displayName: displayName,
        pointsPerInteraction: pointsPerInteraction,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<UserStatsEntity> watchUserStats(String uid) => remoteDataSource.watchUserStats(uid);

  @override
  Future<Either<Failure, List<UserStatsEntity>>> getLeaderboard({int limit = 20}) async {
    try {
      final list = await remoteDataSource.getLeaderboard(limit: limit);
      return Right(list);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}