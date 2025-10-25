import 'package:flutter_test/flutter_test.dart';
import 'package:homework_10_2/format_hms.dart';

void main() {
  group('formatHMS', () {
    test('00:00:00', () {
      expect(formatHMS(0), '00 : 00 : 00');
    });
    test('01:01:01', () {
      expect(formatHMS(3661), '01 : 01 : 01');
    });
    test('10:59:59', () {
      expect(formatHMS(39599), '10 : 59 : 59');
    });
  });
}
