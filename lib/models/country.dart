/// Dialing destination for the phone-entry country picker.
class Country {
  const Country({
    required this.iso2,
    required this.name,
    required this.dialCode,
  });

  /// ISO 3166-1 alpha-2 (e.g. `ET`).
  final String iso2;

  /// English display name.
  final String name;

  /// E.164 country calling code including `+` (e.g. `+251`).
  final String dialCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Country &&
          iso2 == other.iso2 &&
          dialCode == other.dialCode;

  @override
  int get hashCode => Object.hash(iso2, dialCode);
}
