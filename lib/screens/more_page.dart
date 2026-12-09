import 'package:flutter/material.dart';
import '../config/app_theme.dart';
import '../services/auth_service.dart';
import '../services/supabase_service.dart';
import '../services/entitlement_service.dart';
import '../widgets/ai_access_widgets.dart';
import 'settings_page.dart';
import 'about_page.dart';
import 'how_it_works_page.dart';
import 'contact_support_page.dart';
import 'legal_page.dart';
import 'dongle_info_page.dart';
import 'auth/sign_in_page.dart';
import 'auth/sign_up_page.dart';

class MorePage extends StatefulWidget {
  final Function(int) onNavigateToTab;

  const MorePage({super.key, required this.onNavigateToTab});

  @override
  State<MorePage> createState() => _MorePageState();
}

class _MorePageState extends State<MorePage> {
  final _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('More')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Account section (reactive to auth state) ──────────────────────
            StreamBuilder(
              stream: SupabaseService.client.auth.onAuthStateChange,
              builder: (context, _) => _AccountSection(auth: _auth),
            ),
            const SizedBox(height: 16),

            _buildMenuCard(
              context: context,
              icon: Icons.settings,
              title: 'Settings',
              subtitle: 'Customize your experience',
              onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => SettingsPage(onNavigateToTab: widget.onNavigateToTab))),
            ),
            const SizedBox(height: 16),

            _buildMenuCard(
              context: context,
              icon: Icons.info_outline,
              title: 'About ATFA',
              subtitle: 'Learn more about our company',
              onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => AboutPage(onNavigateToTab: widget.onNavigateToTab))),
            ),
            const SizedBox(height: 16),

            _buildMenuCard(
              context: context,
              icon: Icons.help_outline,
              title: 'How It Works',
              subtitle: 'Learn how to use the app',
              onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => HowItWorksPage(onNavigateToTab: widget.onNavigateToTab))),
            ),
            const SizedBox(height: 16),

            _buildMenuCard(
              context: context,
              icon: Icons.contact_support_outlined,
              title: 'Contact & Support',
              subtitle: 'Get help and reach out to us',
              onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => ContactSupportPage(onNavigateToTab: widget.onNavigateToTab))),
            ),
            const SizedBox(height: 16),

            _buildMenuCard(
              context: context,
              icon: Icons.gavel,
              title: 'Legal',
              subtitle: 'Privacy policy and terms',
              onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => LegalPage(onNavigateToTab: widget.onNavigateToTab))),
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
                      child: Image.asset('assets/images/atfa-app-icon.png', width: 140, height: 140),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Intelligent Automobile Diagnostic System',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onLongPress: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const DongleInfoPage()),
                      ),
                      child: Text(
                        'Version 1.0.0',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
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

// ── Account section widget ────────────────────────────────────────────────────
class _AccountSection extends StatefulWidget {
  final AuthService auth;
  const _AccountSection({required this.auth});

  @override
  State<_AccountSection> createState() => _AccountSectionState();
}

class _AccountSectionState extends State<_AccountSection> {
  final _entitlements = EntitlementService();

  Widget _aiAccess(Entitlement? entitlement) {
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
              const Text('Included AI period ended', style: TextStyle(fontSize: 14)),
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

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Entitlement?>(
      valueListenable: _entitlements.current,
      builder: (context, entitlement, _) => _buildCard(context, entitlement),
    );
  }

  Widget _buildCard(BuildContext context, Entitlement? entitlement) {
    final isPro = entitlement?.source == 'subscription' && entitlement!.isActiveNow;
    final isAnon = widget.auth.isAnonymous;
    final isSignedIn = widget.auth.isSignedIn && !isAnon;

    // ── Not signed in (anonymous) ─────────────────────────────────────────────
    if (!isSignedIn) {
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
                      color: AppTheme.accentOrange.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person_outline, color: AppTheme.accentOrange, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('No Account', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text('Optional \u2014 keeps your access if you change phone',
                          style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _aiAccess(entitlement),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpPage())),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accentOrange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Create Free Account', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignInPage())),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.primarySlate,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    side: BorderSide(color: Colors.grey[300]!),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Sign In'),
                ),
              ),
            ],
          ),
        ),
      );
    }

    // ── Signed in ─────────────────────────────────────────────────────────────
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
                        : AppTheme.primarySlate.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isPro ? Icons.workspace_premium : Icons.person,
                    color: isPro ? AppTheme.accentOrange : AppTheme.primarySlate,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.auth.currentUser?.email ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        isPro ? 'Pro Plan' : 'Free Plan',
                        style: TextStyle(
                          fontSize: 12,
                          color: isPro ? AppTheme.accentOrange : Colors.grey[500],
                          fontWeight: isPro ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            _aiAccess(entitlement),

            const Divider(height: 28),
            InkWell(
              onTap: () async {
                await widget.auth.signOut();
                await SupabaseService.ensureSession();
                if (mounted) setState(() {});
              },
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Icon(Icons.logout, size: 18, color: Colors.grey[600]),
                    const SizedBox(width: 8),
                    Text('Sign Out', style: TextStyle(fontSize: 14, color: Colors.grey[700])),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
