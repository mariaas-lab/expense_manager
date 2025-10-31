import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:expense_manager/main.dart';
import 'package:localstorage/localstorage.dart';

void main() {
  testWidgets('App builds without errors', (WidgetTester tester) async {
    // Create a LocalStorage instance for testing
    final LocalStorage testStorage = LocalStorage('test_expense_data.json');
    await testStorage.ready;

    // Build the app widget
    await tester.pumpWidget(MyApp(localStorage: testStorage));

    // Verify the title appears on the home screen
    expect(find.text('Expense Tracker'), findsOneWidget);

    // Verify the floating action button exists
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
