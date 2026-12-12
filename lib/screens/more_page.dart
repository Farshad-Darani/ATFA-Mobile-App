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
  final Function(int) onNavigateToTab;

  const MorePage({super.key, required this.onNavigateToTab});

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
                  onTap: () => _open(
                    context,
                    SettingsPage(onNavigateToTab: onNavigateToTab),
                  ),
                ),
                const Divider(height: 1, indent: 72),
                MenuRow(
                  icon: Icons.help_outline,
                  title: 'How it works',
                  subtitle: 'Setup guide and what the readings mean',
                  onTap: () => _open(context, const HowItWorksPage()),
                ),
                const Divider(height: 1, indent: 72),
                MenuRow(
                  icon: Icons.support_agent_outlined,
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

  Widget _aiAccess(BuildContext context, Entitlement? entitlement) {
    if (entitlement != null && entitlement.isActiveNow) {
      final end = entitlement.endsAt;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.check_circle, color: AppTheme.successGreen, size: 18),
              const SizedBox(width: 6),
              const Text('AI diagnosis active', style: TextStyle(fontSize: 14)),
            ],
          ),
          if (end != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                'Included with your dongle \u00b7 ${timeLeftLabel(end)} (until ${formatEndDate(end)})',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.accentOrange,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      );
    }

    if (entitlement != null && entitlement.trialEnded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lock_outline, color: Colors.grey[600], size: 18),
              const SizedBox(width: 6),
              const Text(
                'Included AI period ended',
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              'Subscription options are coming soon.',
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.lock_outline, color: Colors.grey[600], size: 18),
            const SizedBox(width: 6),
            const Expanded(
              child: Text(
                'AI diagnosis is included with your ATFA dongle',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            'Connect it and AI unlocks automatically.',
            style: TextStyle(fontSize: 12, color: Colors.grey[500]),
          ),
        ),
        TextButton(
          onPressed: () => showSerialEntryDialog(context),
          child: const Text('Enter dongle serial'),
        ),
      ],
    );
  }

  String _planLabel(Entitlement? entitlement) {
    if (entitlement == null || !entitlement.isActiveNow) return 'Free';
    return entitlement.source == 'subscription'
        ? 'Pro'
        : 'Included with your dongle';
  }

  @override
  Widget build(BuildContext context) {
    // The session can appear after launch, so rebuild when auth changes.
    return StreamBuilder(
      stream: SupabaseService.client.auth.onAuthStateChange,
      builder: (context, _) => ValueListenableBuilder<Entitlement?>(
        valueListenable: EntitlementService().current,
        builder: (context, entitlement, _) {
          final supportId = SupabaseService.supportId;
          final isPro =
              entitlement?.source == 'subscription' && entitlement!.isActiveNow;
          final neutral = Theme.of(context).brightness == Brightness.dark
              ? Colors.white
              : AppTheme.primarySlate;
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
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
                          isPro
                              ? Icons.workspace_premium
                              : Icons.verified_outlined,
                          color: isPro ? AppTheme.accentOrange : neutral,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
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
                            _planLabel(entitlement),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _aiAccess(context, entitlement),
                  if (supportId != null) ...[
                    const Divider(height: 28),
                    Row(
                      children: [
                        Text(
                          'Support ID',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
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
                              const SnackBar(
                                content: Text('Support ID copied'),
                              ),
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
        },
      ),
    );
  }
}
