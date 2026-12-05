import 'package:calculator/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('tapping 7 × 6 = shows 42', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    String display() =>
        tester.widget<Text>(find.byKey(const Key('display'))).data!;

    expect(display(), '0');

    for (final label in ['7', '×', '6', '=']) {
      await tester.tap(find.byKey(Key('key_$label')));
      await tester.pump();
    }

    expect(display(), '42');
  });
}
