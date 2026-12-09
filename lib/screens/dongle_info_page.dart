import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/app_theme.dart';
import '../services/bluetooth_service.dart' as bt_service;

/// Hidden screen (long-press the version in More) for checking a dongle unit.
class DongleInfoPage extends StatefulWidget {
  const DongleInfoPage({super.key});

  @override
  State<DongleInfoPage> createState() => _DongleInfoPageState();
}

class _DongleInfoPageState extends State<DongleInfoPage> {
  final _service = bt_service.BluetoothService();
  Map<String, String> _info = {};
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    setState(() => _loading = true);
    final info = await _service.readDongleInfo();
    if (!mounted) return;
    setState(() {
      _info = info;
      _loading = false;
    });
  }

  String get _report {
    final device = _service.connectedDevice;
    final supported = _service.supportedPids;
    return [
      'Device: ${device?.platformName ?? '-'}',
      'Serial (AT@2): ${_service.dongleSerial.value ?? 'none'}',
      for (final e in _info.entries)
        '${e.key}: ${e.value.isEmpty ? '-' : e.value}',
      'Supported PIDs: ${supported?.length ?? 'unknown'}',
      'Bluetooth characteristics:',
      ..._service.gattSummary.map((l) => '  $l'),
    ].join('\n');
  }

  @override
  Widget build(BuildContext context) {
    final connected = _service.isConnected;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primarySlate,
        foregroundColor: Colors.white,
        title: const Text('Dongle info'),
        actions: [
          IconButton(
            tooltip: 'Copy',
            icon: const Icon(Icons.copy),
            onPressed: connected
                ? () {
                    Clipboard.setData(ClipboardData(text: _report));
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text('Copied')));
                  }
                : null,
          ),
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh),
            onPressed: connected && !_loading ? _refresh : null,
          ),
        ],
      ),
      body: !connected
          ? const Center(child: Text('Connect a dongle first.'))
          : _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SelectableText(
                  _report,
                  style: const TextStyle(fontFamily: 'Courier', fontSize: 13),
                ),
              ],
            ),
    );
  }
}
