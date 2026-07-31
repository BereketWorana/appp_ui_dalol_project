import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:habesha_hospitality/main.dart';
import 'package:habesha_hospitality/providers/theme_mode_provider.dart';
import 'package:habesha_hospitality/utils/eth_phone.dart';

void main() {
  testWidgets('Splash shows brand wordmark and logo', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: HabeshaApp()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Ethiopian'), findsOneWidget);
    expect(find.text('AIRLINES'), findsOneWidget);

    // Flush splash → phone-entry timer so the test binder is clean.
    await tester.pump(const Duration(milliseconds: 2400));
    await tester.pumpAndSettle();
  });

  testWidgets('Splash navigates to phone entry', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: HabeshaApp()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 2400));
    await tester.pumpAndSettle();

    expect(find.text("What's your number?"), findsOneWidget);
    expect(find.text('Send Verification Code'), findsOneWidget);
  });

  testWidgets('Theme mode provider defaults to dark', (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(container.read(themeModeProvider), ThemeMode.dark);
  });

  test('EthPhone formats and validates', () {
    expect(EthPhone.formatDisplay('912345678'), '912 345 678');
    expect(EthPhone.isValid('912345678'), isTrue);
    expect(EthPhone.isValid('812345678'), isFalse);
    expect(EthPhone.e164('912345678'), '+251912345678');
  });
}
