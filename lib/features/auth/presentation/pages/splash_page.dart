import "package:flutter/material.dart";
import "../../../../core/constants/app_colors.dart";
import "../../../../core/constants/app_text_styles.dart";

/// Mirrors the "breathing dot" splash screen from the prototype.
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mossDark,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.85, end: 1.15),
              duration: const Duration(milliseconds: 1600),
              curve: Curves.easeInOut,
              builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
              child: Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0x33FFFFFF)),
                child: Center(
                  child: Container(
                    width: 54,
                    height: 54,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.amber),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text("Daily Bloom", style: AppTextStyles.display(size: 26, color: Colors.white)),
            const SizedBox(height: 6),
            Text("YOUR AI COMPANION", style: AppTextStyles.label(color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}