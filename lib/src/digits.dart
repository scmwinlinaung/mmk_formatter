const String _myanmarDigits = '၀၁၂၃၄၅၆၇၈၉';

/// Replaces every Latin digit (`0`-`9`) in [value] with the matching
/// Myanmar digit (`၀`-`၉`). Other characters pass through untouched.
String toMyanmarDigits(Object value) =>
    value.toString().replaceAllMapped(
          RegExp('[0-9]'),
          (m) => _myanmarDigits[int.parse(m[0]!)],
        );

/// Replaces every Myanmar digit (`၀`-`၉`) in [value] with the matching
/// Latin digit (`0`-`9`). Other characters pass through untouched.
String toLatinDigits(String value) =>
    value.replaceAllMapped(
          RegExp('[၀-၉]'),
          (m) => _myanmarDigits.indexOf(m[0]!).toString(),
        );
