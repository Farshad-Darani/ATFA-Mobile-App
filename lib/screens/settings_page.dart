import 'package:flutter/material.dart';
import '../main.dart';
import '../services/unit_settings.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    final units = UnitSettings();
    final themeMode = ATFAApp.of(context)?.themeMode ?? ThemeMode.system;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Section(
            title: 'Units',
            children: [
              _SettingRow(
                icon: Icons.thermostat,
                title: 'Temperature',
                control: ValueListenableBuilder<bool>(
                  valueListenable: units.useCelsius,
                  builder: (context, useCelsius, _) => SegmentedButton<bool>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(value: true, label: Text('\u00b0C')),
                      ButtonSegment(value: false, label: Text('\u00b0F')),
                    ],
                    selected: {useCelsius},
                    onSelectionChanged: (selection) =>
                        units.setCelsius(selection.first),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _SettingRow(
                icon: Icons.speed,
                title: 'Speed',
                control: ValueListenableBuilder<bool>(
                  valueListenable: units.useKmh,
                  builder: (context, useKmh, _) => SegmentedButton<bool>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(value: true, label: Text('km/h')),
                      ButtonSegment(value: false, label: Text('mph')),
                    ],
                    selected: {useKmh},
                    onSelectionChanged: (selection) =>
                        units.setKmh(selection.first),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _Section(
            title: 'Appearance',
            children: [
              SizedBox(
                width: double.infinity,
                child: SegmentedButton<ThemeMode>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(
                      value: ThemeMode.system,
                      icon: Icon(Icons.brightness_auto_outlined, size: 18),
                      label: Text('System'),
                    ),
                    ButtonSegment(
                      value: ThemeMode.light,
                      icon: Icon(Icons.light_mode_outlined, size: 18),
                      label: Text('Light'),
                    ),
                    ButtonSegment(
                      value: ThemeMode.dark,
                      icon: Icon(Icons.dark_mode_outlined, size: 18),
                      label: Text('Dark'),
                    ),
                  ],
                  selected: {themeMode},
                  onSelectionChanged: (selection) async {
                    await ATFAApp.of(context)?.setThemeMode(selection.first);
                    if (mounted) setState(() {});
                  },
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'System follows your phone\'s light or dark setting.',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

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
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.icon,
    required this.title,
    required this.control,
  });

  final IconData icon;
  final String title;
  final Widget control;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 22, color: Colors.grey[600]),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        control,
      ],
    );
  }
}
