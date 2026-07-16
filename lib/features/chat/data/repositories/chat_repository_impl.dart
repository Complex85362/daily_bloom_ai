import "package:dartz/dartz.dart";
import "../../../../core/error/exceptions.dart";
import "../../../../core/error/failures.dart";
import "../../domain/entities/message_entity.dart";
import "../../domain/repositories/chat_repository.dart";
import "../datasources/chat_remote_data_source.dart";

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remoteDataSource;
  ChatRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, MessageEntity>> sendMessage({
    required String prompt,
    required List<String> interests,
    required List<MessageEntity> history,
  }) async {
    try {
      final reply = await remoteDataSource.sendMessage(prompt: prompt, interests: interests, history: history);
      return Right(reply);
    } on AIServiceException catch (e) {
      return Left(AIServiceFailure(e.message));
    } catch (e) {
      return Left(AIServiceFailure(e.toString()));
    }
  }
}