// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';

import 'package:app/main.dart';

void main() {
  testWidgets('App shows the DELIVR splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const DelivrApp());

    expect(find.text('DELIVR'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}
