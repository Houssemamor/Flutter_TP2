import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:demo_0/main.dart';

void main() {
  // Functional check: FAB inserts the typed task into the ListView.
  testWidgets('todo is added from text field', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());
    await tester.enterText(find.byType(TextField), 'Buy milk');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('Buy milk'), findsOneWidget);
  });
}
