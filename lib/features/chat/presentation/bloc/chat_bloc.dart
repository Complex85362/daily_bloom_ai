import "package:equatable/equatable.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../domain/entities/message_entity.dart";
import "../../domain/usecases/send_message.dart";

part "chat_event.dart";
part "chat_state.dart";

/// [onMessageExchanged] is called after every successful AI reply so the
/// presentation layer can trigger gamification (points/streak/badges)
/// without ChatBloc needing to know GamificationBloc exists.
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final SendMessage sendMessage;
  final void Function()? onMessageExchanged;

  ChatBloc({required this.sendMessage, this.onMessageExchanged}) : super(const ChatState()) {
    on<ChatMessageSent>(_onMessageSent);
  }

  Future<void> _onMessageSent(ChatMessageSent event, Emitter<ChatState> emit) async {
    final userMessage = MessageEntity(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      text: event.text,
      sender: MessageSender.user,
      timestamp: DateTime.now(),
    );
    final updated = [...state.messages, userMessage];
    emit(state.copyWith(messages: updated, isSending: true, errorMessage: null));

    final result = await sendMessage(
      SendMessageParams(prompt: event.text, interests: event.interests, history: state.messages),
    );

    result.fold(
          (failure) => emit(state.copyWith(isSending: false, errorMessage: failure.message)),
          (reply) {
        emit(state.copyWith(messages: [...updated, reply], isSending: false));
        onMessageExchanged?.call();
      },
    );
  }
}