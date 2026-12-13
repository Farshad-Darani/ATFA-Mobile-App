import 'package:flutter/material.dart';
import '../config/app_theme.dart';

/// Navy gradient header that opens the info pages (guide, contact, about).
class NavyHeader extends StatelessWidget {
  const NavyHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon,
    this.logo,
  });

  final String title;
  final String subtitle;

  /// Icon in an orange circle, shown beside the text.
  final IconData? icon;

  /// Brand logo shown right of the text; used instead of [icon].
  final Widget? logo;

  @override
  Widget build(BuildContext context) {
    final titleText = Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
    final subtitleText = Text(
      subtitle,
      style: TextStyle(
        color: Colors.white.withValues(alpha: 0.8),
        fontSize: 14,
        height: 1.4,
      ),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: AppTheme.navyGradient,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [titleText, const SizedBox(height: 8), subtitleText],
            ),
          ),
          if (logo != null) ...[const SizedBox(width: 18), logo!],
          if (logo == null && icon != null) ...[
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.pageBackground.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppTheme.pageBackground, size: 32),
            ),
          ],
        ],
      ),
    );
  }
}
