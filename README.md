# mmk_formatter

Format Myanmar Kyat (MMK) money, Yangon-timezone dates, and convert between
Myanmar and Latin digits. Pure Dart, `intl` as the only dependency.

Myanmar apps all end up rewriting the same rules by hand:

- APIs return BIGINT kyat columns as JSON strings.
- The kyat has no minor unit, so amounts are whole numbers.
- Prices must render with Latin digits on every device, never Myanmar-script digits.
- Wall-clock time is UTC+6:30 all year, no daylight saving.

`mmk_formatter` encodes those rules once, for POS apps, delivery apps, and admin clients.

## Install

```yaml
dependencies:
  mmk_formatter: ^0.1.0
```

## Usage

```dart
import 'package:mmk_formatter/mmk_formatter.dart';

formatMmk(12000);            // Ks 12,000
formatMmk('1500000');        // Ks 1,500,000  (BIGINT-as-string)
formatMmk(null);             // Ks 0
formatMmk(1500000.9);        // Ks 1,500,000  (decimals truncated)

formatYangonDateTime('2026-12-17T08:00:00Z'); // 17/12/2026, 14:30
formatYangonDateTime(null);                   // -

toMyanmarDigits('Item 12');  // Item ၁၂
toLatinDigits('Item ၁၂');    // Item 12
```

## API

| Function | Input | Output |
| --- | --- | --- |
| `formatMmk` | `int`, `num`, `String`, or `null` | `Ks 12,000` |
| `formatYangonDateTime` | ISO-8601 `String`, `DateTime`, or `null` | `17/12/2026, 14:30`, `-` if empty/invalid |
| `toMyanmarDigits` | any `Object` | digits replaced 0-9 → ၀-၉ |
| `toLatinDigits` | `String` | digits replaced ၀-၉ → 0-9 |

## Conventions

- Whole kyats: decimals are truncated.
- Symbol: plain `Ks ` prefix, never a Unicode currency glyph, so any font renders it.
- `formatMmk` never emits Myanmar-script digits; use `toMyanmarDigits` deliberately for non-price text.

MIT
