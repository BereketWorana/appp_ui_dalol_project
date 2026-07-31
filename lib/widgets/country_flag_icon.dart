import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';

import '../models/country.dart';

/// Compact rectangular flag matching the phone-entry mockup.
class CountryFlagIcon extends StatelessWidget {
  const CountryFlagIcon({
    super.key,
    required this.country,
    this.width = 22,
    this.height = 16,
  });

  final Country country;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(3),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.15),
            blurRadius: 0,
            spreadRadius: 0.5,
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: CountryFlag.fromCountryCode(
        country.iso2,
        theme: ImageTheme(
          width: width,
          height: height,
          shape: const RoundedRectangle(3),
        ),
      ),
    );
  }
}
