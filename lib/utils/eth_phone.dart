/// Ethiopian (+251) mobile helpers for auth screens.
abstract final class EthPhone {
  static const countryCode = '+251';
  static const flag = '🇪🇹';

  /// Digits only, no leading 0, max 9.
  static String digitsOnly(String raw) {
    var d = raw.replaceAll(RegExp(r'\D'), '');
    if (d.startsWith('0')) d = d.substring(1);
    if (d.length > 9) d = d.substring(0, 9);
    return d;
  }

  /// `912345678` → `912 345 678`
  static String formatDisplay(String digits) {
    final d = digitsOnly(digits);
    final buf = StringBuffer();
    for (var i = 0; i < d.length; i++) {
      if (i == 3 || i == 6) buf.write(' ');
      buf.write(d[i]);
    }
    return buf.toString();
  }

  /// Valid local mobile: 9 digits starting with 9 or 7.
  static bool isValid(String digits) {
    final d = digitsOnly(digits);
    return RegExp(r'^[97]\d{8}$').hasMatch(d);
  }

  static String e164(String digits) => '$countryCode${digitsOnly(digits)}';
}
