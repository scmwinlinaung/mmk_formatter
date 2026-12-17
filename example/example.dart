// Example: format Myanmar Kyat amounts, Yangon wall-clock times, and
// convert between Myanmar and Latin digits.
//
// Run with: dart run example/example.dart
import 'package:mmk_formatter/mmk_formatter.dart';

void main() {
  // MMK money: whole kyats with a `Ks ` prefix; BIGINT columns often arrive
  // as strings, and unparseable values fall back to `Ks 0`.
  print(formatMmk(12000)); // Ks 12,000
  print(formatMmk('2500000')); // Ks 2,500,000
  print(formatMmk(null)); // Ks 0
  assert(formatMmk(12000) == 'Ks 12,000');

  // Digit conversion passes non-digits through untouched.
  print(toMyanmarDigits('2026')); // ၂၀၂၆
  print(toLatinDigits('ရန်ကုန် ၁၂ ရပ်ကွက်')); // ရန်ကုန် 12 ရပ်ကွက်
  assert(toMyanmarDigits('2026') == '၂၀၂၆');
  assert(toLatinDigits('၁၂၃') == '123');

  // Yangon wall-clock time is pinned to UTC+6:30 year-round, so every
  // device shows the same clock regardless of its timezone.
  final flight = DateTime.utc(2026, 12, 17, 8, 0); // 08:00 UTC
  print(toYangon(flight)); // 2026-12-17 14:30
  print(formatYangonDateTime('2026-12-17T08:00:00Z')); // 17/12/2026, 14:30
  print(formatYangonDateTime(null)); // -
  assert(formatYangonDateTime('2026-12-17T08:00:00Z') == '17/12/2026, 14:30');
}
