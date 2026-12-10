import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'bluetooth_service.dart';
import 'supabase_service.dart';

/// Whether AI diagnosis is unlocked for the signed-in user.
class Entitlement {
  const Entitlement({required this.active, required this.source, this.endsAt});

  final bool active;

  /// 'dongle', 'subscription' or 'none'.
  final String source;
  final DateTime? endsAt;

  // Checked against the clock so a trial ending is noticed without a server call.
  bool get isActiveNow =>
      active && (endsAt == null || endsAt!.isAfter(DateTime.now()));

  bool get trialEnded => source == 'dongle' && !isActiveNow;
}

enum ActivationStatus { active, expired, invalid, failed }

class ActivationOutcome {
  const ActivationOutcome(
    this.status, {
    this.endsAt,
    this.newlyUnlocked = false,
    this.manual = false,
  });

  final ActivationStatus status;
  final DateTime? endsAt;

  /// AI was locked before this activation and is unlocked now.
  final bool newlyUnlocked;

  /// The user typed the serial, so every result deserves feedback.
  final bool manual;
}

class EntitlementService with WidgetsBindingObserver {
  static final EntitlementService _instance = EntitlementService._internal();
  factory EntitlementService() => _instance;
  EntitlementService._internal();

  static const _serialKey = 'last_dongle_serial';

  final ValueNotifier<Entitlement?> current = ValueNotifier(null);

  /// Latest activation attempt; the main screen turns it into a message.
  final ValueNotifier<ActivationOutcome?> outcome = ValueNotifier(null);

  final _bluetooth = BluetoothService();
  String? _attemptedSerial;
  bool _started = false;

  Future<void> start() async {
    if (_started) return;
    _started = true;

    await SupabaseService.ensureSession();
    await refresh();
    await _activateStoredSerialIfLocked();

    _bluetooth.dongleSerial.addListener(_onDongleSerial);
    WidgetsBinding.instance.addObserver(this);
    SupabaseService.client.auth.onAuthStateChange.listen((state) {
      if (state.event == AuthChangeEvent.signedIn ||
          state.event == AuthChangeEvent.signedOut) {
        unawaited(_onUserChanged());
      }
    });
  }

  Future<void> _onUserChanged() async {
    current.value = null;
    await refresh();
    await _activateStoredSerialIfLocked();
  }

  // Catches changes made elsewhere, such as a refund or a subscription on another phone.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(refresh());
  }

  // A new account on the same phone gets the dongle's remaining time without reconnecting.
  Future<void> _activateStoredSerialIfLocked() async {
    if (current.value?.isActiveNow ?? false) return;
    final prefs = await SharedPreferences.getInstance();
    final serial = prefs.getString(_serialKey);
    if (serial != null) await activate(serial);
  }

  void _onDongleSerial() {
    final serial = _bluetooth.dongleSerial.value;
    if (serial == null) {
      _attemptedSerial = null;
      return;
    }
    if (serial == _attemptedSerial) return;
    _attemptedSerial = serial;
    unawaited(activate(serial));
  }

  Future<void> refresh() async {
    try {
      final rows = await SupabaseService.client.rpc('my_entitlement') as List;
      if (rows.isEmpty) return;
      final row = rows.first as Map<String, dynamic>;
      final source = row['source'] as String? ?? 'none';
      final ends = DateTime.tryParse(
        row['trial_ends_at']?.toString() ?? '',
      )?.toLocal();
      current.value = Entitlement(
        active: row['active'] == true,
        source: source,
        endsAt: source == 'subscription' ? null : ends,
      );
    } catch (e) {
      if (kDebugMode) print('Entitlement refresh failed: $e');
    }
  }

  Future<ActivationOutcome> activate(
    String serial, {
    bool manual = false,
  }) async {
    await SupabaseService.ensureSession();
    final wasActive = current.value?.isActiveNow ?? false;
    ActivationOutcome result;

    try {
      final res = await SupabaseService.client.functions
          .invoke('activate-dongle', body: {'serial': serial})
          .timeout(const Duration(seconds: 15));
      final data = res.data as Map<String, dynamic>;
      final ends = DateTime.tryParse(
        data['trialEndsAt']?.toString() ?? '',
      )?.toLocal();
      final active = data['status'] == 'active';
      result = ActivationOutcome(
        active ? ActivationStatus.active : ActivationStatus.expired,
        endsAt: ends,
        newlyUnlocked: active && !wasActive,
        manual: manual,
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_serialKey, serial.toUpperCase());
    } on FunctionException catch (e) {
      final invalid = e.status == 400 || e.status == 404;
      result = ActivationOutcome(
        invalid ? ActivationStatus.invalid : ActivationStatus.failed,
        manual: manual,
      );
    } catch (_) {
      result = ActivationOutcome(ActivationStatus.failed, manual: manual);
    }

    await refresh();
    outcome.value = result;
    return result;
  }
}
