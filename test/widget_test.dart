// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:complex_layout_app/main.dart';

void main() {
  testWidgets('Displays home feed after splash', (WidgetTester tester) async {
    await tester.pumpWidget(const ComplexLayoutApp());
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.text('Home Feed'), findsOneWidget);
    expect(find.text('Stories & highlights'), findsOneWidget);
  });
}
