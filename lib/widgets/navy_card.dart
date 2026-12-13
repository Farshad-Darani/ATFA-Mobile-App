import 'package:flutter/material.dart';
import '../config/app_theme.dart';

/// Navy gradient card for instruments (gauges, stat tiles). [highlight] draws a status border.
class NavyCard extends StatelessWidget {
  const NavyCard({super.key, required this.child, this.highlight});

  final Widget child;
  final Color? highlight;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: AppTheme.primarySlate,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: highlight ?? Colors.white.withValues(alpha: 0.08),
          width: highlight != null ? 2 : 1,
        ),
      ),
      // Ink keeps tap ripples visible above the gradient.
      child: Ink(
        decoration: const BoxDecoration(gradient: AppTheme.navyGradient),
        child: child,
      ),
    );
  }
}
