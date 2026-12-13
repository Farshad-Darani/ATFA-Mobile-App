import 'package:flutter_test/flutter_test.dart';
import 'package:atfa/services/diagnostic_analyzer.dart';

void main() {
  final analyzer = DiagnosticAnalyzer();

  group('healthNote', () {
    test('says everything is normal when readings are fine', () {
      expect(
        analyzer.healthNote({
          'coolantTemp': 90,
          'batteryVoltage': 13.8,
          'rpm': 900,
        }),
        'All readings look normal.',
      );
    });

    test('names a critical reading first', () {
      final note = analyzer.healthNote({
        'coolantTemp': 120,
        'batteryVoltage': 12.0,
      });
      expect(note, startsWith('Coolant temperature is very high (120 °C)'));
      expect(note, contains('checked soon'));
    });

    test('mentions stored fault codes when nothing is critical', () {
      expect(
        analyzer.healthNote({
          'coolantTemp': 90,
          'errorCodes': ['P0300', 'P0171'],
        }),
        '2 fault codes are stored. See Engine Codes below.',
      );
    });

    test('reports a warning when it is the only issue', () {
      expect(
        analyzer.healthNote({'coolantTemp': 100}),
        'Coolant temperature is high (100 °C). Keep an eye on it.',
      );
    });

    test('ignores implausible readings', () {
      expect(
        analyzer.healthNote({'intakeAirTemp': 160}),
        'All readings look normal.',
      );
    });

    test('shows Fahrenheit when asked', () {
      expect(
        analyzer.healthNote({'coolantTemp': 100}, useFahrenheit: true),
        'Coolant temperature is high (212 °F). Keep an eye on it.',
      );
    });

    test('handles no data', () {
      expect(analyzer.healthNote({}), 'No readings yet.');
    });
  });
}
