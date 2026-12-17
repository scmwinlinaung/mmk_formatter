/// Myanmar formatting helpers: MMK money, Yangon timezone dates,
/// and Myanmar/Latin digit conversion.
///
/// Conventions shared by Myanmar apps: kyat amounts are whole numbers with a
/// `Ks ` prefix, prices always use Latin digits, and wall-clock time is
/// UTC+6:30 year-round (no daylight saving).
library;

export 'src/digits.dart';
export 'src/mmk.dart';
export 'src/yangon_time.dart';
