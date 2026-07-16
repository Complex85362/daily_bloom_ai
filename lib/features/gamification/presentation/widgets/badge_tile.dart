import "package:flutter/material.dart";
import "../../../../core/constants/app_colors.dart";
import "../../../../core/constants/app_text_styles.dart";
import "../../domain/entities/badge_entity.dart";

class BadgeTile extends StatelessWidget {
  final BadgeEntity badge;
  final bool earned;
  const BadgeTile({super.key, required this.badge, required this.earned});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: earned ? 1 : 0.35,
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: earned ? AppColors.duskPale : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.line),
        ),
        child: Column(
          children: [
            Text(badge.emoji, style: const TextStyle(fontSize: 26)),
            const SizedBox(height: 6),
            Text(badge.title, textAlign: TextAlign.center, style: AppTextStyles.body(size: 11, weight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}