import "package:flutter/material.dart";
import "../../../../core/constants/app_colors.dart";
import "../../../../core/constants/app_text_styles.dart";

/// Small pill shown in the chat app bar, matching the prototype design.
class StreakBadge extends StatelessWidget {
  final int streak;
  const StreakBadge({super.key, required this.streak});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: AppColors.amber, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("\u{1F525}", style: TextStyle(fontSize: 12)),
          const SizedBox(width: 4),
          Text("$streak day${streak == 1 ? "" : "s"}",
              style: AppTextStyles.body(size: 12, weight: FontWeight.w700, color: AppColors.amberDark)),
        ],
      ),
    );
  }
}