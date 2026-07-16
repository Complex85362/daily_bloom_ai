import "package:dartz/dartz.dart";
import "../../../../core/error/failures.dart";

abstract class OnboardingRepository {
  Future<Either<Failure, void>> saveInterests({
    required String uid,
    required List<String> interestIds,
  });
}