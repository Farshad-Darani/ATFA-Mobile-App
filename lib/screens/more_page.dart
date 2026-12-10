import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/app_theme.dart';
import '../services/supabase_service.dart';
import '../services/entitlement_service.dart';
import '../widgets/ai_access_widgets.dart';
import 'settings_page.dart';
import 'about_page.dart';
import 'how_it_works_page.dart';
import 'contact_support_page.dart';
import 'legal_page.dart';
import 'dongle_info_page.dart';

class MorePage extends StatefulWidget {
  final Function(int) onNavigateToTab;

  const MorePage({super.key, required this.onNavigateToTab});

  @override
  State<MorePage> createState() => _MorePageState();
}

class _MorePageState extends State<MorePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('More')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _PlanSection(),
            const SizedBox(height: 16),

            _buildMenuCard(
              context: context,
              icon: Icons.settings,
              title: 'Settings',
              subtitle: 'Customize your experience',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      SettingsPage(onNavigateToTab: widget.onNavigateToTab),
                ),
              ),
            ),
            const SizedBox(height: 16),

            _buildMenuCard(
              context: context,
              icon: Icons.info_outline,
              title: 'About ATFA',
              subtitle: 'Learn more about our company',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      AboutPage(onNavigateToTab: widget.onNavigateToTab),
                ),
              ),
            ),
            const SizedBox(height: 16),

            _buildMenuCard(
              context: context,
              icon: Icons.help_outline,
              title: 'How It Works',
              subtitle: 'Learn how to use the app',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      HowItWorksPage(onNavigateToTab: widget.onNavigateToTab),
                ),
              ),
            ),
            const SizedBox(height: 16),

            _buildMenuCard(
              context: context,
              icon: Icons.contact_support_outlined,
              title: 'Contact & Support',
              subtitle: 'Get help and reach out to us',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ContactSupportPage(
                    onNavigateToTab: widget.onNavigateToTab,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            _buildMenuCard(
              context: context,
              icon: Icons.gavel,
              title: 'Legal',
              subtitle: 'Privacy policy and terms',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      LegalPage(onNavigateToTab: widget.onNavigateToTab),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── App logo & title ──────────────────────────────────────────────
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Image.asset(
                        'assets/images/atfa-app-icon.png',
                        width: 140,
                        height: 140,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Intelligent Automobile Diagnostic System',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onLongPress: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DongleInfoPage(),
                        ),
                      ),
                      child: Text(
                        'Version 1.0.0',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white.withValues(alpha: 0.1)
                      : AppTheme.primarySlate.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : AppTheme.primarySlate,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey[400]),
            ],
          ),
        ),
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
                              : AppTheme.primarySlate.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isPro
                              ? Icons.workspace_premium
                              : Icons.verified_outlined,
                          color: isPro
                              ? AppTheme.accentOrange
                              : AppTheme.primarySlate,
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
