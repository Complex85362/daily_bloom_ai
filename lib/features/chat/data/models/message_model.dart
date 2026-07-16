import "../../domain/entities/message_entity.dart";

class MessageModel extends MessageEntity {
  const MessageModel({
    required super.id,
    required super.text,
    required super.sender,
    required super.timestamp,
  });

  factory MessageModel.ai(String text) => MessageModel(
    id: DateTime.now().microsecondsSinceEpoch.toString(),
    text: text,
    sender: MessageSender.ai,
    timestamp: DateTime.now(),
  );
}