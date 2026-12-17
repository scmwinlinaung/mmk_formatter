import 'package:intl/intl.dart';

/// Asia/Yangon is UTC+6:30 with no daylight saving, so the offset is fixed.
const Duration _yangonOffset = Duration(hours: 6, minutes: 30);

/// Converts [dt] to Yangon wall-clock time, independent of the device timezone.
DateTime toYangon(DateTime dt) => dt.toUtc().add(_yangonOffset);

/// Formats [value] (ISO-8601 string or [DateTime]) as Yangon wall-clock time:
/// `17/12/2026, 14:30`.
///
/// Null, empty, or unparseable input returns `-`. Formatting is pinned to
/// Yangon via a fixed UTC offset, so every device shows the same clock.
String formatYangonDateTime(Object? value) {
  final DateTime dt;
  if (value is DateTime) {
    dt = value;
  } else if (value is String && value.isNotEmpty) {
    final parsed = DateTime.tryParse(value);
    if (parsed == null) return '-';
    dt = parsed;
  } else {
    return '-';
  }
  return DateFormat('dd/MM/yyyy, HH:mm').format(toYangon(dt));
}
