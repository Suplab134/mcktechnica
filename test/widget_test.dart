// Smoke test for the MCKTechnica app root widget.
// Full widget-level tests will be added in a later phase.

import 'package:flutter_test/flutter_test.dart';
import 'package:mck_technica_web/main.dart';

void main() {
  testWidgets('App renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const MCKTechnicaApp());
    // Verify the app boots without throwing.
    expect(find.byType(MCKTechnicaApp), findsOneWidget);
  });
}
