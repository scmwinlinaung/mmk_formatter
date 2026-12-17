import 'package:test/test.dart';
import 'package:mmk_formatter/mmk_formatter.dart';

void main() {
  group('formatMmk', () {
    test('formats ints', () {
      expect(formatMmk(12000), 'Ks 12,000');
      expect(formatMmk(0), 'Ks 0');
    });

    test('parses BIGINT-as-string', () {
      expect(formatMmk('1500000'), 'Ks 1,500,000');
      expect(formatMmk('12000'), 'Ks 12,000');
    });

    test('falls back to Ks 0', () {
      expect(formatMmk(null), 'Ks 0');
      expect(formatMmk('abc'), 'Ks 0');
      expect(formatMmk(true), 'Ks 0');
    });

    test('truncates decimals and keeps negatives', () {
      expect(formatMmk(1500000.9), 'Ks 1,500,000');
      expect(formatMmk(-12500), 'Ks -12,500');
    });
  });

  group('formatYangonDateTime', () {
    test('converts UTC instants to Yangon wall clock', () {
      // 08:00 UTC == 14:30 Yangon (UTC+6:30)
      expect(formatYangonDateTime('2026-12-17T08:00:00Z'), '17/12/2026, 14:30');
      expect(
        formatYangonDateTime(DateTime.utc(2026, 12, 17, 8)),
        '17/12/2026, 14:30',
      );
    });

    test('returns dash for empty and invalid input', () {
      expect(formatYangonDateTime(null), '-');
      expect(formatYangonDateTime(''), '-');
      expect(formatYangonDateTime('not-a-date'), '-');
    });
  });

  group('digits', () {
    test('toMyanmarDigits replaces Latin digits only', () {
      expect(toMyanmarDigits('0123456789'), '၀၁၂၃၄၅၆၇၈၉');
      expect(toMyanmarDigits('Price: 12,000'), 'Price: ၁၂,၀၀၀');
    });

    test('toLatinDigits replaces Myanmar digits only', () {
      expect(toLatinDigits('၁၂,၀၀၀'), '12,000');
    });

    test('round-trips', () {
      expect(toLatinDigits(toMyanmarDigits('9876543210')), '9876543210');
    });
  });
}
