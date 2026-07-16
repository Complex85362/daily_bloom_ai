import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/constants/app_colors.dart";
import "../../../../core/constants/app_text_styles.dart";
import "../../../auth/presentation/bloc/auth_bloc.dart";
import "../../../gamification/presentation/bloc/gamification_bloc.dart";
import "../../../gamification/presentation/pages/profile_page.dart";
import "../../../gamification/presentation/widgets/streak_badge.dart";
import "../bloc/chat_bloc.dart";
import "../widgets/chat_input.dart";
import "../widgets/message_bubble.dart";

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _scrollController = ScrollController();

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.select((AuthBloc bloc) => bloc.state.user);

    return Scaffold(
      appBar: AppBar(
        title: Text("Hi, ${user?.displayName?.split(" ").first ?? "there"}", style: AppTextStyles.display(size: 20)),
        actions: [
          BlocBuilder<GamificationBloc, GamificationState>(
            builder: (context, state) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: StreakBadge(streak: state.stats?.currentStreak ?? 0),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProfilePage())),
          ),
        ],
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<ChatBloc, ChatState>(
            listenWhen: (prev, curr) => prev.messages.length != curr.messages.length,
            listener: (context, state) {
              _scrollToBottom();
              // A meaningful interaction = the AI just replied. Trigger
              // gamification here, decoupled from ChatBloc internals.
              final last = state.messages.isEmpty ? null : state.messages.last;
              if (last != null && last.sender.name == "ai" && user != null) {
                context.read<GamificationBloc>().add(
                  InteractionRecorded(uid: user.uid, displayName: user.displayName ?? "Bloom user"),
                );
              }
            },
          ),
          BlocListener<GamificationBloc, GamificationState>(
            listenWhen: (prev, curr) => curr.justEarned.isNotEmpty,
            listener: (context, state) {
              for (final badge in state.justEarned) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("${badge.emoji} Badge unlocked: ${badge.title}"),
                    backgroundColor: AppColors.moss,
                  ),
                );
              }
            },
          ),
        ],
        child: Column(
          children: [
            Expanded(
              child: BlocBuilder<ChatBloc, ChatState>(
                builder: (context, state) {
                  if (state.messages.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Text(
                          "Ask me anything -- I will tailor my answers to what you care about.",
                          textAlign: TextAlign.center,
                          style: AppTextStyles.body(color: AppColors.inkSoft),
                        ),
                      ),
                    );
                  }
                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: state.messages.length,
                    itemBuilder: (context, index) => MessageBubble(message: state.messages[index]),
                  );
                },
              ),
            ),
            BlocBuilder<ChatBloc, ChatState>(
              builder: (context, state) => ChatInput(
                sending: state.isSending,
                onSubmit: (text) => context.read<ChatBloc>().add(
                  ChatMessageSent(text: text, interests: user?.interests ?? const []),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}