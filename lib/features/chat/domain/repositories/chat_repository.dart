import "package:dartz/dartz.dart";
import "../../../../core/error/failures.dart";
import "../entities/message_entity.dart";

abstract class ChatRepository {
  /// Sends [prompt] to the AI model, with [interests] injected into the
  /// system prompt so the reply is personalized, and [history] providing
  /// conversational context. Returns the AI reply as a MessageEntity.
  Future<Either<Failure, MessageEntity>> sendMessage({
    required String prompt,
    required List<String> interests,
    required List<MessageEntity> history,
  });
}