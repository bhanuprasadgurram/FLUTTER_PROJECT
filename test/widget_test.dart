import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n_queens/main.dart';

void main() {
  testWidgets('App builds without errors and shows title', (WidgetTester tester) async {
    // Pump your root widget (no double MaterialApp)
    await tester.pumpWidget(const NQueensApp());

    // Let the UI settle
    await tester.pumpAndSettle();

    // Root widget check
    expect(find.byType(NQueensApp), findsOneWidget);

    // Check header text
    expect(find.text('N-Queens Puzzle'), findsOneWidget);
  });
}
