import 'package:intl/intl.dart';

/// Formats an MMK amount as `Ks 12,000`.
///
/// APIs commonly return BIGINT money columns as JSON strings, so [value]
/// accepts int, num, or String. Null and unparseable values become `Ks 0`.
/// Decimals are truncated because the kyat has no minor unit in practice,
/// and digits stay Latin so prices render identically on every device.
String formatMmk(Object? value) {
  final kyats = switch (value) {
    null => 0,
    int i => i,
    num n => n.truncate(),
    String s => int.tryParse(s) ?? num.tryParse(s)?.truncate() ?? 0,
    _ => 0,
  };
  return 'Ks ${NumberFormat('#,###').format(kyats)}';
}
