import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_fancy_clock/main.dart';

void main() {
  testWidgets('shows current time and number', (WidgetTester tester) async {
    await tester.pumpWidget(PrimeClockApp());

    expect(find.textContaining('Uhrzeit:'), findsOneWidget);
  });
}
