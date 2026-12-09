import 'package:flutter_test/flutter_test.dart';
import 'package:atfa/services/entitlement_service.dart';
import 'package:atfa/widgets/ai_access_widgets.dart';

void main() {
  group('Entitlement', () {
    test('dongle trial is active until its end date', () {
      final active = Entitlement(
        active: true,
        source: 'dongle',
        endsAt: DateTime.now().add(const Duration(minutes: 2)),
      );
      expect(active.isActiveNow, isTrue);
      expect(active.trialEnded, isFalse);
    });

    test('a trial whose end date has passed counts as ended', () {
      final ended = Entitlement(
        active: true,
        source: 'dongle',
        endsAt: DateTime.now().subtract(const Duration(seconds: 1)),
      );
      expect(ended.isActiveNow, isFalse);
      expect(ended.trialEnded, isTrue);
    });

    test('subscription has no end date and never counts as a trial', () {
      const pro = Entitlement(active: true, source: 'subscription');
      expect(pro.isActiveNow, isTrue);
      expect(pro.trialEnded, isFalse);
    });

    test('no entitlement is neither active nor an ended trial', () {
      const none = Entitlement(active: false, source: 'none');
      expect(none.isActiveNow, isFalse);
      expect(none.trialEnded, isFalse);
    });
  });

  group('timeLeftLabel', () {
    test('uses the largest sensible unit', () {
      final now = DateTime.now();
      expect(timeLeftLabel(now.add(const Duration(days: 40))), '39 days left');
      expect(
        timeLeftLabel(now.add(const Duration(hours: 5, minutes: 30))),
        '5 hours left',
      );
      expect(
        timeLeftLabel(now.add(const Duration(minutes: 2, seconds: 30))),
        '2 min left',
      );
      expect(
        timeLeftLabel(now.add(const Duration(seconds: 20))),
        'under a minute left',
      );
      expect(timeLeftLabel(now.subtract(const Duration(seconds: 5))), 'ended');
    });
  });
}
