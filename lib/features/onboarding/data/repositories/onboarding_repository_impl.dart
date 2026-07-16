import "package:dartz/dartz.dart";
import "../../../../core/error/exceptions.dart";
import "../../../../core/error/failures.dart";
import "../../domain/repositories/onboarding_repository.dart";
import "../datasources/onboarding_remote_data_source.dart";

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingRemoteDataSource remoteDataSource;
  OnboardingRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, void>> saveInterests({required String uid, required List<String> interestIds}) async {
    try {
      await remoteDataSource.saveInterests(uid: uid, interestIds: interestIds);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}