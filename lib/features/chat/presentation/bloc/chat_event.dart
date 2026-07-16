part of "chat_bloc.dart";

abstract class ChatEvent extends Equatable {
  const ChatEvent();
  @override
  List<Object?> get props => [];
}

class ChatMessageSent extends ChatEvent {
  final String text;
  final List<String> interests;
  const ChatMessageSent({required this.text, required this.interests});
  @override
  List<Object?> get props => [text, interests];
}