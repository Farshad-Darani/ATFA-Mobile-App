import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/app_theme.dart';
import '../services/entitlement_service.dart';

/// "2 days left", "35 min left"; short because the trial can be minutes while testing.
String timeLeftLabel(DateTime end) {
  final d = end.difference(DateTime.now());
  if (d.isNegative) return 'ended';
  if (d.inDays >= 2) return '${d.inDays} days left';
  if (d.inHours >= 2) return '${d.inHours} hours left';
  if (d.inMinutes >= 1) return '${d.inMinutes} min left';
  return 'under a minute left';
}

String formatEndDate(DateTime d) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final date = '${months[d.month - 1]} ${d.day}, ${d.year}';
  if (d.difference(DateTime.now()).inDays >= 2) return date;
  final h = d.hour.toString().padLeft(2, '0');
  final m = d.minute.toString().padLeft(2, '0');
  return '$date, $h:$m';
}

Future<void> showAiActivatedSheet(BuildContext context, DateTime? endsAt) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (ctx) => Padding(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.check_circle,
            color: AppTheme.successGreen,
            size: 48,
          ),
          const SizedBox(height: 12),
          Text(
            'AI diagnosis unlocked',
            style: Theme.of(
              ctx,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            endsAt == null
                ? 'Included with your ATFA dongle.'
                : 'Included with your ATFA dongle. Active until ${formatEndDate(endsAt)}.',
            textAlign: TextAlign.center,
            style: Theme.of(ctx).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: AppTheme.primaryButtonStyle,
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Got it'),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Fallback when the serial cannot be read from the dongle: type it from the label.
Future<void> showSerialEntryDialog(BuildContext context) async {
  final serial = await showDialog<String>(
    context: context,
    builder: (_) => const _SerialEntryDialog(),
  );
  if (serial != null) {
    await EntitlementService().activate(serial, manual: true);
  }
}

// Owns its controller so it is disposed only after the dialog has fully closed.
class _SerialEntryDialog extends StatefulWidget {
  const _SerialEntryDialog();

  @override
  State<_SerialEntryDialog> createState() => _SerialEntryDialogState();
}

class _SerialEntryDialogState extends State<_SerialEntryDialog> {
  final _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final value = _controller.text.trim().toUpperCase();
    if (value.length != 12) {
      setState(() => _error = 'The serial has 12 characters');
      return;
    }
    Navigator.pop(context, value);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Enter dongle serial'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Type the 12-character serial printed on your ATFA dongle.',
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            autofocus: true,
            textCapitalization: TextCapitalization.characters,
            autocorrect: false,
            maxLength: 12,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
            ],
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              hintText: '2UH4P82MKTSR',
              errorText: _error,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(onPressed: _submit, child: const Text('Activate')),
      ],
    );
  }
}
