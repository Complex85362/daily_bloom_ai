part of "chat_bloc.dart";

class ChatState extends Equatable {
  final List<MessageEntity> messages;
  final bool isSending;
  final String? errorMessage;

  const ChatState({this.messages = const [], this.isSending = false, this.errorMessage});

  ChatState copyWith({List<MessageEntity>? messages, bool? isSending, String? errorMessage}) {
    return ChatState(
      messages: messages ?? this.messages,
      isSending: isSending ?? this.isSending,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [messages, isSending, errorMessage];
}