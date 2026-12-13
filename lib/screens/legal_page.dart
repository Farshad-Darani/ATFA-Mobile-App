import 'package:flutter/material.dart';
import '../config/app_info.dart';

// Privacy Policy Page
class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              context: context,
              title: 'Effective Date',
              content: 'December 12, 2026',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Introduction',
              content:
                  'Atfa, operated by $legalEntityName ("Atfa," "we," "us," or "our"), respects your privacy and is committed to protecting your personal information. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our Atfa mobile application (the "App").',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Information We Collect',
              content:
                  'Device and app information: your device type, operating system and app version, used to keep the App working and to help with support requests.\n\nAnonymous identifier: the App creates an anonymous identifier for your installation. We do not ask you to create an account, so we do not collect your name, email address or password in the App.\n\nDongle serial number: when you connect an Atfa dongle, the App reads its serial number and sends it to our servers to activate the AI diagnosis period included with the dongle.\n\nVehicle diagnostic data: the App reads live data from your vehicle through the dongle, such as RPM, speed, temperatures, battery voltage, fuel trims and fault codes. This data is shown on your device. When you use AI diagnosis, a summary of your current readings and fault codes is sent to our servers and to our AI provider to produce the analysis (see below).\n\nPurchases: if you subscribe, the purchase is handled by Apple or Google. We receive confirmation of your subscription status, not your payment details.\n\nBluetooth: the App uses Bluetooth to find and connect to your dongle. On some Android versions the system links Bluetooth scanning to the location permission; the App does not collect or store your location.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'How We Use Your Information',
              content:
                  'We use the information we collect to:\n\n• Provide and maintain the App\'s functionality\n• Display real-time vehicle diagnostics and health information\n• Activate and manage your AI diagnosis access and subscription status\n• Generate AI analyses of your vehicle data when you request them\n• Analyze and improve App performance\n• Provide customer support\n• Detect and prevent misuse and technical issues\n• Comply with legal obligations',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Data Storage and Processing',
              content:
                  'Live readings are processed on your device. Our servers store your anonymous identifier, the serial numbers of dongles you have activated, and your AI access status.\n\nWhen you use AI diagnosis, a summary of your readings and fault codes is sent through our servers to Google\'s Gemini API, which generates the response. We do not store the contents of these AI requests in our database, and Google processes them under its own API terms.\n\nAny information you send to our support team is stored securely and is accessible only to authorized personnel.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Information Sharing',
              content:
                  'We do not sell, trade, or rent your personal information to third parties. We may share information only in the following circumstances:\n\n• With your explicit consent\n• To comply with legal obligations or respond to lawful requests\n• To protect our rights, privacy, safety, or property\n• With service providers who help us operate the App: Supabase (hosting and database), Google (AI processing), and Apple and Google (app stores and payments)',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Data Security',
              content:
                  'We implement appropriate technical and organizational measures to protect your information against unauthorized access, alteration, disclosure, or destruction. However, no method of transmission over the internet or electronic storage is 100% secure.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Your Rights',
              content:
                  'You have the right to:\n\n• Access your personal information\n• Request correction of inaccurate data\n• Request deletion of your data\n• Withdraw consent for data processing\n• Object to certain data processing activities\n\nTo make a request, email us and include the Support ID shown in the App under More, so we can find the data linked to your installation.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Children\'s Privacy',
              content:
                  'The App is not intended for children under the age of 13. We do not knowingly collect personal information from children under 13. If you are a parent or guardian and believe your child has provided us with personal information, please contact us.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Changes to This Policy',
              content:
                  'We may update this Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy in the App and updating the "Effective Date" at the top.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Contact Us',
              content:
                  'If you have questions about this Privacy Policy, please contact us:\n\nEmail: privacy@atfa.app\nWebsite: atfa.app\n\nATFA\nVancouver, British Columbia, Canada',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required BuildContext context,
    required String title,
    required String content,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              content,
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

// Terms of Service Page
class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Terms of Service')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              context: context,
              title: 'Effective Date',
              content: 'December 13, 2026',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Acceptance of Terms',
              content:
                  'By downloading, installing, or using the Atfa mobile application (the "App"), you agree to be bound by these Terms of Service ("Terms"). If you do not agree to these Terms, do not use the App.\n\nATFA, operated by $legalEntityName ("Atfa," "we," "us," or "our"), reserves the right to modify these Terms at any time. Continued use of the App after changes constitutes acceptance of the modified Terms.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'License to Use',
              content:
                  'We grant you a limited, non-exclusive, non-transferable, revocable license to use the App for personal, non-commercial purposes in accordance with these Terms. You may not:\n\n• Modify, reverse engineer, or decompile the App\n• Use the App for any illegal or unauthorized purpose\n• Interfere with or disrupt the App\'s functionality\n• Attempt to gain unauthorized access to any systems or data',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Hardware Requirements',
              content:
                  'The App is designed to work with the Atfa OBD-II Bluetooth dongle. Other OBD-II adapters may connect but are not supported, and AI diagnosis is available only with an activated Atfa dongle. You are responsible for the proper installation and use of the hardware.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Vehicle Compatibility',
              content:
                  'The App is designed for use with OBD-II compliant vehicles (typically manufactured after 1996). Compatibility may vary by vehicle make, model, and year. Some features may not be available for all vehicles.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Diagnostic Information',
              content:
                  'The App provides diagnostic information for informational purposes only. It is not a substitute for professional automotive diagnosis and repair. You should:\n\n• Consult qualified automotive professionals for critical vehicle issues\n• Not rely solely on the App for safety-critical decisions\n• Understand that diagnostic codes require professional interpretation\n• Understand that AI-generated analysis can contain errors\n• Use the App as a supplementary tool, not a replacement for professional service',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'AI Diagnosis and Subscriptions',
              content:
                  'AI diagnosis is included free with each new Atfa dongle for 3 months. The 3 months start when the dongle is first activated in the App and run only once per dongle: reinstalling the App, using another phone, or passing the dongle to someone else does not restart them.\n\nAfter the included period, AI diagnosis requires an Atfa subscription, offered monthly or annually through the Apple App Store or Google Play. The price, billing period and applicable taxes are shown in the App, in your local currency, before you confirm a purchase. Prices can differ by country and may change; a change applies to your subscription only as the store\'s rules allow, and the store will notify you where required.\n\nSubscriptions renew automatically until you cancel. To avoid being charged for the next period, cancel at least 24 hours before the current period ends in your App Store or Google Play account settings. Payment, renewal, cancellation and refunds are handled by Apple or Google under their rules, and Atfa does not receive your payment details.\n\nLive data, fault codes and the vehicle health score remain available without a subscription. Atfa may change AI diagnosis features, and AI-generated analysis can contain errors (see Diagnostic Information).',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Limitation of Liability',
              content:
                  'TO THE MAXIMUM EXTENT PERMITTED BY LAW, ATFA SHALL NOT BE LIABLE FOR ANY INDIRECT, INCIDENTAL, SPECIAL, CONSEQUENTIAL, OR PUNITIVE DAMAGES, OR ANY LOSS OF PROFITS OR REVENUES, WHETHER INCURRED DIRECTLY OR INDIRECTLY, OR ANY LOSS OF DATA, USE, GOODWILL, OR OTHER INTANGIBLE LOSSES RESULTING FROM:\n\n• Your use or inability to use the App\n• Any unauthorized access to or use of our servers\n• Any errors or omissions in diagnostic information\n• Vehicle damage or malfunction\n• Any other matter relating to the App',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Disclaimer of Warranties',
              content:
                  'THE APP IS PROVIDED "AS IS" AND "AS AVAILABLE" WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, OR NON-INFRINGEMENT.\n\nWe do not warrant that the App will be uninterrupted, error-free, or free of viruses or other harmful components.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'User Responsibilities',
              content:
                  'You are responsible for:\n\n• Maintaining the security of your device\n• Ensuring safe use of the App while operating a vehicle\n• Complying with all applicable laws and regulations\n• Proper installation and use of OBD-II hardware\n• Any consequences of relying on diagnostic information',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Intellectual Property',
              content:
                  'All content, features, and functionality of the App, including but not limited to text, graphics, logos, icons, images, and software, are the exclusive property of Atfa or its licensors and are protected by copyright, trademark, and other intellectual property laws.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Termination',
              content:
                  'We reserve the right to terminate or suspend your access to the App at any time, without notice, for any reason, including violation of these Terms.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Governing Law',
              content:
                  'These Terms shall be governed by and construed in accordance with the laws of British Columbia, Canada, without regard to its conflict of law provisions.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context: context,
              title: 'Contact Information',
              content:
                  'For questions about these Terms, contact us:\n\nEmail: support@atfa.app\nWebsite: atfa.app\n\nATFA\nVancouver, British Columbia, Canada',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required BuildContext context,
    required String title,
    required String content,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              content,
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
