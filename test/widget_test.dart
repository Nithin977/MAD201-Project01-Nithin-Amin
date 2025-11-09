/// F2025 MAD201-01 Cross Platform Mobile Apps (Flutter)
/// Project 1 – Smart Budget Tracker Lite
/// Student: Nithin Amin (A00194432)
///
/// Basic smoke test to verify the app builds and splash screen text appears.

import 'package:flutter_test/flutter_test.dart';
import 'package:smart_budget_tracker_lite/main.dart';

void main() {
  testWidgets('App launches and shows splash screen text',
      (WidgetTester tester) async {
    // Build and render the main app
    await tester.pumpWidget(const SmartBudgetApp());

    // Verify splash screen text is shown
    expect(find.text('Smart Budget Tracker Lite'), findsOneWidget);
  });
}
