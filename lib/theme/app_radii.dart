import 'package:flutter/material.dart';

/// Shape language from the HTML mockups.
abstract final class AppRadii {
  static const double pill = 100;
  static const double cardSm = 18;
  static const double card = 22;
  static const double cardLg = 26;
  static const double mark = 32;
  static const double avatar = 100;

  static const BorderRadius pillBorder = BorderRadius.all(
    Radius.circular(pill),
  );
  static const BorderRadius cardBorder = BorderRadius.all(
    Radius.circular(card),
  );
  static const BorderRadius cardSmBorder = BorderRadius.all(
    Radius.circular(cardSm),
  );
  static const BorderRadius markBorder = BorderRadius.all(
    Radius.circular(mark),
  );
}
