import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_ios_accessibility_repro/main.dart';

void main() {
  testWidgets('shows accessibility repro controls', (tester) async {
    await tester.pumpWidget(const AccessibilityReproApp());

    expect(find.text('Accessibility repro'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Marketing emails'), findsOneWidget);
    expect(find.text('Save profile'), findsOneWidget);
  });
}
