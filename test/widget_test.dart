// Basic Flutter widget test for InkFlow.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:inkflow/main.dart';

void main() {
  testWidgets('InkFlow app boots', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: InkFlowApp()));
    await tester.pump();

    // The splash screen should render the app name.
    expect(find.text('InkFlow'), findsWidgets);
  });
}
