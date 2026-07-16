import "package:dartz/dartz.dart";
import "package:equatable/equatable.dart";
import "../../../../core/error/failures.dart";
import "../../../../core/usecase/usecase.dart";
import "../entities/message_entity.dart";
import "../repositories/chat_repository.dart";

class SendMessageParams extends Equatable {
  final String prompt;
  final List<String> interests;
  final List<MessageEntity> history;
  const SendMessageParams({required this.prompt, required this.interests, required this.history});
  @override
  List<Object?> get props => [prompt, interests, history];
}

class SendMessage implements UseCase<MessageEntity, SendMessageParams> {
  final ChatRepository repository;
  SendMessage(this.repository);

  @override
  Future<Either<Failure, MessageEntity>> call(SendMessageParams params) {
    return repository.sendMessage(prompt: params.prompt, interests: params.interests, history: params.history);
  }
}