import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/app_info.dart';
import '../config/app_theme.dart';
import '../services/supabase_service.dart';
import '../services/entitlement_service.dart';
import '../widgets/ai_access_widgets.dart';
import '../widgets/menu_row.dart';
import 'settings_page.dart';
import 'about_page.dart';
import 'how_it_works_page.dart';
import 'contact_support_page.dart';
import 'dongle_info_page.dart';

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  void _open(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('More')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _PlanSection(),
          const SizedBox(height: 16),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                MenuRow(
                  icon: Icons.settings_outlined,
                  title: 'Settings',
                  subtitle: 'Customize your experience',
                  onTap: () => _open(context, const SettingsPage()),
                ),
                const Divider(height: 1, indent: 72),
                MenuRow(
                  icon: Icons.menu_book_outlined,
                  title: 'How it works',
                  subtitle: 'Setup guide and what the readings mean',
                  onTap: () => _open(context, const HowItWorksPage()),
                ),
                const Divider(height: 1, indent: 72),
                MenuRow(
                  icon: Icons.contact_support_outlined,
                  title: 'Contact & support',
                  subtitle: 'Get help or report a problem',
                  onTap: () => _open(context, const ContactSupportPage()),
                ),
                const Divider(height: 1, indent: 72),
                MenuRow(
                  icon: Icons.info_outline,
                  title: 'About & legal',
                  subtitle: 'Company, privacy policy, terms',
                  onTap: () => _open(context, const AboutPage()),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Long-press opens the dongle test screen used for support.
          GestureDetector(
            onLongPress: () => _open(context, const DongleInfoPage()),
            child: Center(
              child: Text(
                'ATFA \u00b7 v$appVersion',
                style: TextStyle(fontSize: 12, color: Colors.grey[500]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Plan section ──────────────────────────────────────────────────────────────
class _PlanSection extends StatelessWidget {
  const _PlanSection();

  @override
  Widget build(BuildContext context) {
    // The session can appear after launch, so rebuild when auth changes.
    return StreamBuilder(
      stream: SupabaseService.client.auth.onAuthStateChange,
      builder: (context, _) => ValueListenableBuilder<Entitlement?>(
        valueListenable: EntitlementService().current,
        builder: (context, entitlement, _) =>
            _buildCard(context, entitlement, SupabaseService.supportId),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context,
    Entitlement? entitlement,
    String? supportId,
  ) {
    final neutral = Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : AppTheme.primarySlate;
    final active = entitlement?.isActiveNow ?? false;
    final isPro = active && entitlement!.source == 'subscription';
    final ended = entitlement?.trialEnded ?? false;
    final end = entitlement?.endsAt;

    final String chipLabel;
    final Color chipColor;
    if (active) {
      chipLabel = 'Active';
      chipColor = AppTheme.successGreen;
    } else if (ended) {
      chipLabel = 'Ended';
      chipColor = Colors.grey;
    } else {
      chipLabel = 'Not activated';
      chipColor = AppTheme.accentOrange;
    }

    final String planLabel = isPro
        ? 'Pro'
        : active
        ? 'Included with your dongle'
        : 'Free';

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isPro
                        ? AppTheme.accentOrange.withValues(alpha: 0.12)
                        : neutral.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isPro ? Icons.workspace_premium : Icons.verified_outlined,
                    color: isPro ? AppTheme.accentOrange : neutral,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Your plan',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        planLabel,
                        style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: chipColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    chipLabel,
                    style: TextStyle(
                      color: chipColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              'AI DIAGNOSIS',
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 0.8,
                fontWeight: FontWeight.w700,
                color: Colors.grey[500],
              ),
            ),
            const SizedBox(height: 6),
            if (active) ...[
              Text(
                isPro
                    ? 'Included with your subscription'
                    : 'Included with your dongle',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (end != null && !isPro)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    'Until ${formatEndDate(end)} \u00b7 ${timeLeftLabel(end)}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.accentOrange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ] else if (ended) ...[
              Text(
                end == null
                    ? 'Your included AI period has ended'
                    : 'Your included AI period ended on ${formatEndDate(end)}',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  'Subscription options are coming soon.',
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
              ),
            ] else ...[
              const Text(
                'Connect your Atfa dongle and AI unlocks automatically.',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => showSerialEntryDialog(context),
                child: const Text('Enter dongle serial'),
              ),
            ],
            const SizedBox(height: 14),
            Row(
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: 16,
                  color: Colors.grey[500],
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Live data, fault codes and the health score are always free.',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ),
              ],
            ),
            if (supportId != null) ...[
              const Divider(height: 28),
              Row(
                children: [
                  Text(
                    'Support ID',
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                  const Spacer(),
                  SelectableText(
                    supportId,
                    style: const TextStyle(
                      fontFamily: 'Courier',
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Copy',
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(Icons.copy, size: 18),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: supportId));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Support ID copied')),
                      );
                    },
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
