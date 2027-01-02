import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'screenshot_helper.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await loadTestFonts();
  });

  testWidgets('wrapWithSmoothTheme renders light and dark themes', (
    WidgetTester tester,
  ) async {
    setPhoneViewport(tester);

    await tester.pumpWidget(
      await wrapWithSmoothTheme(
        isDark: false,
        child: const Scaffold(body: Center(child: Text('Light'))),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Light'), findsOneWidget);

    await tester.pumpWidget(
      await wrapWithSmoothTheme(
        isDark: true,
        child: const Scaffold(body: Center(child: Text('Dark'))),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Dark'), findsOneWidget);
  });
}
