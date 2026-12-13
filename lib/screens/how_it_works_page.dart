import 'package:flutter/material.dart';
import '../config/app_theme.dart';

class HowItWorksPage extends StatelessWidget {
  const HowItWorksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('How it works')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _Hero(),
          const SizedBox(height: 20),

          const _SectionTitle(
            icon: Icons.play_circle_outline,
            title: 'Get started',
          ),
          const SizedBox(height: 12),
          const _StepCard(
            number: 1,
            title: 'Plug in your dongle',
            image: 'assets/images/OBDII.png',
            text:
                'Find the OBD-II port in your car, usually under the dashboard on the driver\'s side near the steering column. Every car sold in North America since 1996 has one. Push the ATFA dongle in firmly. If it has a power switch, turn it on and the light comes on.',
          ),
          const SizedBox(height: 12),
          const _StepCard(
            number: 2,
            title: 'Turn the ignition on',
            text:
                'Switch the ignition on, or start the engine. The dongle talks to your car only while the car is powered.',
          ),
          const SizedBox(height: 12),
          const _StepCard(
            number: 3,
            title: 'Connect from the Connect tab',
            text:
                'Open the Connect tab and tap Scan. Your dongle appears as "ATFA". If it is the only one nearby, the app connects by itself. The first time, your phone asks for Bluetooth permission. Say yes.',
          ),
          const SizedBox(height: 12),
          const _StepCard(
            number: 4,
            title: 'AI diagnosis unlocks automatically',
            text:
                'On first connection the app reads your dongle\'s serial number and activates the AI diagnosis period that comes with it. You will see "AI diagnosis unlocked". This needs internet once. If it does not unlock, go to More, then Your plan, and tap Enter dongle serial.',
          ),
          const SizedBox(height: 12),
          const _StepCard(
            number: 5,
            title: 'Watch your car live',
            text:
                'The Live Data tab shows gauges and cards that update continuously. Tap any card to flip it and see the normal range. Readings your car does not provide are hidden, and a dash means the value has not arrived yet.',
          ),
          const SizedBox(height: 12),
          const _StepCard(
            number: 6,
            title: 'Check fault codes',
            text:
                'The Engine Codes card shows whether the check-engine light is on and lists stored, pending and permanent codes with plain-language names. Tap it to refresh or to clear codes. Fix the cause first: if the problem is still there, the light comes back.',
          ),
          const SizedBox(height: 12),
          const _StepCard(
            number: 7,
            title: 'Ask the AI on the Diagnose tab',
            text:
                'With live data flowing, the AI summarises your car\'s condition, the risks, and what to do next. You can ask follow-up questions. It needs an internet connection.',
          ),
          const SizedBox(height: 24),

          const _SectionTitle(icon: Icons.usb, title: 'Your dongle and AI'),
          const SizedBox(height: 12),
          const _InfoCard(
            title: 'What is included',
            items: [
              _InfoItem(
                icon: Icons.verified_outlined,
                label: 'Always free',
                description:
                    'Live data, fault codes with explanations, and the health score work without any subscription.',
              ),
              _InfoItem(
                icon: Icons.auto_awesome,
                label: 'AI diagnosis, included with your dongle',
                description:
                    'It starts when you first connect and lasts for a set period. See More, then Your plan, for the date it ends. A subscription option for after that is coming.',
                accent: true,
              ),
              _InfoItem(
                icon: Icons.fact_check_outlined,
                label: 'Quick check',
                description:
                    'When AI is not active, the Live Data tab still shows a one-line note about your car\'s condition.',
              ),
            ],
          ),
          const SizedBox(height: 12),
          const _InfoCard(
            title: 'Your serial number',
            items: [
              _InfoItem(
                icon: Icons.qr_code_2,
                label: 'Printed on your dongle',
                description:
                    'Every dongle has its own 12-character serial. It is how the app knows your dongle is genuine and when its AI period started.',
              ),
              _InfoItem(
                icon: Icons.phone_iphone,
                label: 'New phone or reinstalled app',
                description:
                    'Connect the same dongle again, or enter its serial under More, then Your plan. Your remaining time carries over.',
              ),
              _InfoItem(
                icon: Icons.power_settings_new,
                label: 'Switch it off when parked',
                description:
                    'If your dongle has a power switch, turn it off when you will not drive for a few days so it does not drain the car battery.',
              ),
            ],
          ),
          const SizedBox(height: 24),

          const _SectionTitle(
            icon: Icons.analytics_outlined,
            title: 'Understanding your data',
          ),
          const SizedBox(height: 12),
          const _InfoCard(
            title: 'Main readings',
            items: [
              _InfoItem(
                icon: Icons.speed,
                label: 'RPM',
                description:
                    'Engine speed. Idle is usually 600 to 1000. It rises as you accelerate.',
              ),
              _InfoItem(
                icon: Icons.directions_car,
                label: 'Speed',
                description:
                    'How fast the car is moving, in km/h or mph. You can change this in Settings.',
              ),
              _InfoItem(
                icon: Icons.thermostat,
                label: 'Coolant temperature',
                description:
                    'Engine temperature. Normal once warm is roughly 80 to 95 \u00b0C. Much higher can mean overheating.',
              ),
              _InfoItem(
                icon: Icons.tune,
                label: 'Throttle position',
                description:
                    'How far the accelerator is pressed. 0% is idle, 100% is full throttle.',
              ),
              _InfoItem(
                icon: Icons.battery_charging_full,
                label: 'Battery voltage',
                description:
                    'About 12.4 to 12.8 V with the engine off and 13.5 to 14.5 V while running. Lower can mean a weak battery or charging problem.',
              ),
              _InfoItem(
                icon: Icons.fitness_center,
                label: 'Engine load',
                description:
                    'How hard the engine is working. It is higher when accelerating or climbing.',
              ),
            ],
          ),
          const SizedBox(height: 12),
          const _InfoCard(
            title: 'More readings, if your car reports them',
            items: [
              _InfoItem(
                icon: Icons.local_gas_station,
                label: 'Fuel level',
                description: 'How full the tank is.',
              ),
              _InfoItem(
                icon: Icons.tune,
                label: 'Fuel trims (short and long)',
                description:
                    'How much the engine adds or removes fuel to stay balanced. Close to 0% is healthy. Beyond about 10% in either direction is worth checking.',
              ),
              _InfoItem(
                icon: Icons.waves,
                label: 'Air flow and manifold pressure',
                description:
                    'How much air the engine is taking in, and the pressure in the intake.',
              ),
              _InfoItem(
                icon: Icons.timer_outlined,
                label: 'Ignition timing',
                description:
                    'When the spark fires, in degrees. It changes constantly with load and speed.',
              ),
              _InfoItem(
                icon: Icons.oil_barrel,
                label: 'Oil and outside temperature',
                description:
                    'Engine oil temperature and the air temperature around the car.',
              ),
            ],
          ),
          const SizedBox(height: 12),
          const _InfoCard(
            title: 'Fault codes',
            items: [
              _InfoItem(
                icon: Icons.error_outline,
                label: 'What they are',
                description:
                    'When the car detects a problem it stores a code and may turn on the check-engine light. Codes point to the area of the problem, not always the exact part.',
              ),
              _InfoItem(
                icon: Icons.code,
                label: 'How to read one',
                description:
                    'A letter then four digits. P is engine and transmission, B is body, C is chassis, U is network. For example, P0300 means random misfire.',
              ),
              _InfoItem(
                icon: Icons.info_outline,
                label: 'What the dongle covers',
                description:
                    'ATFA reads engine and transmission codes. Systems such as airbags and ABS are not covered.',
              ),
              _InfoItem(
                icon: Icons.history,
                label: 'Stored, pending, permanent',
                description:
                    'Stored codes have been confirmed. Pending codes were seen once and are being watched. Permanent codes clear only after the car confirms the fix.',
              ),
            ],
          ),
          const SizedBox(height: 12),
          const _InfoCard(
            title: 'Vehicle health score',
            items: [
              _InfoItem(
                icon: Icons.check_circle,
                label: '80 to 100%: Excellent',
                description: 'Everything reads normal.',
                color: AppTheme.successGreen,
              ),
              _InfoItem(
                icon: Icons.warning_amber_rounded,
                label: '60 to 79%: Needs attention',
                description:
                    'Some readings are outside their normal range. Open the card for details.',
                color: AppTheme.warningAmber,
              ),
              _InfoItem(
                icon: Icons.error,
                label: 'Below 60%: Critical',
                description: 'One or more readings need prompt attention.',
                color: AppTheme.errorRed,
              ),
            ],
          ),
          const SizedBox(height: 24),

          const _SectionTitle(
            icon: Icons.build_outlined,
            title: 'Troubleshooting',
          ),
          const SizedBox(height: 12),
          const _Faq(
            problem: 'My phone cannot find the dongle',
            solutions: [
              'Check the dongle is pushed in fully and its power switch (if any) is on.',
              'Turn the ignition on.',
              'Make sure Bluetooth is on and the app is allowed to use it: Settings, then ATFA, then Bluetooth.',
              'The dongle connects to one phone at a time. Close the app on any other phone that was connected.',
              'Turn Bluetooth off and on, then scan again.',
            ],
          ),
          const SizedBox(height: 8),
          const _Faq(
            problem: 'The connection keeps dropping',
            solutions: [
              'Push the dongle in again so it sits firmly in the port.',
              'Keep your phone within a few metres of the dongle.',
              'Disconnect and connect again from the Connect tab.',
            ],
          ),
          const SizedBox(height: 8),
          const _Faq(
            problem: 'I am connected but see no data',
            solutions: [
              'Turn the ignition on, or start the engine. Some cars send data only while running.',
              'Disconnect and connect again.',
              'A dash means that value has not arrived yet. Cards for readings your car does not support are hidden.',
            ],
          ),
          const SizedBox(height: 8),
          const _Faq(
            problem: 'AI diagnosis is locked',
            solutions: [
              'Connect your ATFA dongle with internet on. It unlocks automatically.',
              'If it does not, open More, then Your plan, and tap Enter dongle serial. The serial is printed on the dongle.',
              'If your included AI period has ended, live data and fault codes keep working. Subscription options are coming.',
              'Adapters that are not ATFA dongles cannot unlock AI.',
            ],
          ),
          const SizedBox(height: 8),
          const _Faq(
            problem: 'The check-engine light came back after clearing',
            solutions: [
              'Clearing codes does not repair anything. If the fault is still present, the car sets the code again.',
              'Use the code name and the AI explanation to find the cause, or take the car to a mechanic.',
              'Clearing also resets the car\'s readiness checks, which can make an emissions test fail until you have driven for a while.',
            ],
          ),
          const SizedBox(height: 24),

          const _HelpCard(),
        ],
      ),
    );
  }
}

Color _neutral(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
    ? Colors.white
    : AppTheme.primarySlate;

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F172A), Color(0xFF334155)],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'From box to first reading',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Plug in, connect, and your car starts talking. No account needed.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.accentOrange.withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.bolt,
              color: AppTheme.accentOrange,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.accentOrange, size: 22),
        const SizedBox(width: 8),
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.number,
    required this.title,
    required this.text,
    this.image,
  });

  final int number;
  final String title;
  final String text;
  final String? image;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppTheme.accentOrange
                        : AppTheme.primarySlate,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$number',
                    style: TextStyle(
                      color: isDark ? AppTheme.primarySlate : Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            if (image != null) ...[
              const SizedBox(height: 14),
              Center(child: Image.asset(image!, height: 150)),
            ],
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

class _InfoItem {
  const _InfoItem({
    required this.icon,
    required this.label,
    required this.description,
    this.color,
    this.accent = false,
  });

  final IconData icon;
  final String label;
  final String description;
  final Color? color;

  /// Highlights the item in the brand orange.
  final bool accent;
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.items});

  final String title;
  final List<_InfoItem> items;

  @override
  Widget build(BuildContext context) {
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
            const SizedBox(height: 14),
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) const SizedBox(height: 14),
              _row(context, items[i]),
            ],
          ],
        ),
      ),
    );
  }

  Widget _row(BuildContext context, _InfoItem item) {
    final color =
        item.color ?? (item.accent ? AppTheme.accentOrange : _neutral(context));
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(item.icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.label,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 3),
              Text(
                item.description,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.45,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Faq extends StatelessWidget {
  const _Faq({required this.problem, required this.solutions});

  final String problem;
  final List<String> solutions;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          iconColor: AppTheme.accentOrange,
          title: Text(
            problem,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          children: [
            for (final s in solutions)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 7, right: 10),
                      child: Icon(
                        Icons.circle,
                        size: 6,
                        color: AppTheme.accentOrange,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        s,
                        style: const TextStyle(fontSize: 14, height: 1.45),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HelpCard extends StatelessWidget {
  const _HelpCard();

  @override
  Widget build(BuildContext context) {
    final neutral = _neutral(context);
    return Card(
      color: neutral.withValues(alpha: 0.06),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(Icons.contact_support, size: 36, color: neutral),
            const SizedBox(height: 10),
            Text(
              'Still stuck?',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            // More is the page underneath, so going back lands on it.
            Text.rich(
              TextSpan(
                style: Theme.of(context).textTheme.bodySmall,
                children: [
                  const TextSpan(
                    text: 'Write to support@atfa.app and include your ',
                  ),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Text(
                        'Support ID',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.accentOrange,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                  const TextSpan(text: '.'),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
