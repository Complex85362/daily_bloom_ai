import "package:flutter/material.dart";
import "../../../../core/constants/app_colors.dart";

class ChatInput extends StatefulWidget {
  final bool sending;
  final ValueChanged<String> onSubmit;
  const ChatInput({super.key, required this.sending, required this.onSubmit});

  @override
  State<ChatInput> createState() => _ChatInputState();
}

class _ChatInputState extends State<ChatInput> {
  final _controller = TextEditingController();

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty || widget.sending) return;
    widget.onSubmit(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        decoration: const BoxDecoration(
          color: AppColors.paper,
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                minLines: 1,
                maxLines: 4,
                onSubmitted: (_) => _submit(),
                decoration: const InputDecoration(hintText: "Ask Bloom anything..."),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              onPressed: widget.sending ? null : _submit,
              style: IconButton.styleFrom(backgroundColor: AppColors.moss),
              icon: widget.sending
                  ? const SizedBox(
                  height: 16, width: 16,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.arrow_upward, color: Colors.white, size: 18),
            ),
          ],
        ),
      ),
    );
  }
}