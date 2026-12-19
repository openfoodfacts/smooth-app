import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/widgets/text/text_highlighter.dart';

// Nonlinear at every size: small text grows more than large text.
class _PlusTenScaler extends TextScaler {
  const _PlusTenScaler();

  @override
  double scale(double fontSize) => fontSize + 10;

  @override
  double get textScaleFactor => 1.0;
}

void main() {
  testWidgets('a bubble is scaled at its own font size', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: _PlusTenScaler()),
          child: Material(
            child: TextWithBubbleParts(
              text: 'text **bubble**',
              backgroundColor: Colors.orange,
              textStyle: TextStyle(fontSize: 26, height: 1.0),
              bubbleTextStyle: TextStyle(fontSize: 22, height: 1.0),
              bubblePadding: EdgeInsetsDirectional.zero,
            ),
          ),
        ),
      ),
    );

    final Rect bubble = tester.getRect(find.text('bubble'));
    expect(bubble.height, moreOrLessEquals(22 + 10, epsilon: 0.5));
  });

  group('plain text around bubbles is kept', () {
    for (final (String, String) c in <(String, String)>[
      ('**a** or **b** end', ' or  end'),
      ('start **a** or **b**', 'start  or '),
      ('start **a** or **b** end', 'start  or  end'),
      ('**a****b**', ''),
    ]) {
      testWidgets(c.$1, (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Material(
              child: TextWithBubbleParts(
                text: c.$1,
                backgroundColor: Colors.orange,
              ),
            ),
          ),
        );

        final RichText richText = tester.widget(
          find
              .descendant(
                of: find.byType(TextWithBubbleParts),
                matching: find.byType(RichText),
              )
              .first,
        );
        expect(richText.text.toPlainText(includePlaceholders: false), c.$2);
        expect(find.text('a'), findsOneWidget);
        expect(find.text('b'), findsOneWidget);
      });
    }
  });
}
