import 'package:flutter/material.dart';
import '../config/app_theme.dart';

/// One tappable row in a grouped menu card.
class MenuRow extends StatelessWidget {
  const MenuRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.external = false,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;

  /// Opens something outside the app (website, email).
  final bool external;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconColor = isDark ? Colors.white : AppTheme.primarySlate;

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: iconColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: iconColor, size: 22),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle!,
              style: TextStyle(color: Colors.grey[600], fontSize: 12.5),
            ),
      trailing: Icon(
        external ? Icons.open_in_new : Icons.chevron_right,
        color: Colors.grey[400],
        size: external ? 20 : 24,
      ),
    );
  }
}
