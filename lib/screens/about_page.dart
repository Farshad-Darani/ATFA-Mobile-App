import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config/app_info.dart';
import '../config/app_theme.dart';
import '../widgets/menu_row.dart';
import 'legal_page.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  Future<void> _openWebsite() async {
    await launchUrl(
      Uri.parse('https://atfa.app'),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final grey = Colors.grey[600];

    return Scaffold(
      appBar: AppBar(title: const Text('About & legal')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // The transparent logo is navy, so dark mode uses the icon tile instead.
                  if (isDark)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(26),
                      child: Image.asset(
                        'assets/images/atfa-app-icon.png',
                        width: 110,
                        height: 110,
                        cacheWidth: 330,
                      ),
                    )
                  else
                    Image.asset(
                      'assets/images/atfa-icon.png',
                      width: 130,
                      height: 130,
                      cacheWidth: 390,
                    ),
                  const SizedBox(height: 16),
                  Text(
                    'ATFA GILDAR DIAGNOSTICS INC.',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Vancouver, Canada',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: grey),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Version $appVersion',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: grey),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          _TextCard(
            icon: Icons.flag_outlined,
            title: 'Our mission',
            text:
                'To make professional-grade vehicle diagnostics accessible to everyone, with clear, real-time insight into the health of your car.',
          ),
          const SizedBox(height: 16),
          _TextCard(
            icon: Icons.engineering_outlined,
            title: 'What we do',
            text:
                'We make the ATFA OBD-II dongle and this app. Together they show live engine data, read and explain fault codes, score your vehicle\'s health, and offer AI-assisted diagnosis that is included with your dongle.',
          ),
          const SizedBox(height: 16),

          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                MenuRow(
                  icon: Icons.language,
                  title: 'Website',
                  subtitle: 'atfa.app',
                  external: true,
                  onTap: _openWebsite,
                ),
                const Divider(height: 1, indent: 72),
                MenuRow(
                  icon: Icons.privacy_tip_outlined,
                  title: 'Privacy Policy',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PrivacyPolicyPage(),
                    ),
                  ),
                ),
                const Divider(height: 1, indent: 72),
                MenuRow(
                  icon: Icons.description_outlined,
                  title: 'Terms of Service',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const TermsOfServicePage(),
                    ),
                  ),
                ),
                const Divider(height: 1, indent: 72),
                MenuRow(
                  icon: Icons.code,
                  title: 'Open source licenses',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LicensePage(
                        applicationName: 'ATFA',
                        applicationVersion: appVersion,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Text(
            '\u00a9 2023\u2013${DateTime.now().year} ATFA GILDAR DIAGNOSTICS INC.\nAll rights reserved.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: isDark ? Colors.grey[500] : grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _TextCard extends StatelessWidget {
  const _TextCard({
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconColor = isDark ? Colors.white : AppTheme.primarySlate;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: iconColor, size: 22),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              text,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
