import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/widgets/text/text_extensions.dart';

void main() {
  group('Smooth text', () {
    group('String extension', () {
      test('Remove diacritics (oeuf)', () {
        expect('œuf'.removeDiacritics(), equals('oeuf'));
      });
      test('Comparison Safe String', () {
        expect('œuF'.getComparisonSafeString(), equals('oeuf'));
      });
    });

    group('Selectable extension', () {
      const TextStyle testStyle = TextStyle(fontSize: 16.0);
      const StrutStyle testStrutStyle = StrutStyle(fontSize: 18.0);
      const TextScaler testTextScaler = TextScaler.linear(1.25);

      testWidgets('returns plain Text with preserved properties when false', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: const Text(
                'Hello world',
                style: testStyle,
                strutStyle: testStrutStyle,
                textDirection: TextDirection.rtl,
                textScaler: testTextScaler,
                textAlign: TextAlign.end,
                maxLines: 2,
              ).selectable(isSelectable: false),
            ),
          ),
        );

        expect(find.byType(SelectableText), findsNothing);
        final Text text = tester.widget<Text>(find.text('Hello world'));
        expect(text.style, testStyle);
        expect(text.strutStyle, testStrutStyle);
        expect(text.textDirection, TextDirection.rtl);
        expect(text.textScaler, testTextScaler);
        expect(text.textAlign, TextAlign.end);
        expect(text.maxLines, 2);
      });

      testWidgets(
        'returns SelectableText with copy and selectAll context menu buttons',
        (WidgetTester tester) async {
          await tester.pumpWidget(
            MaterialApp(
              home: Scaffold(
                body: Center(
                  child: const Text(
                    'Hello selectable world',
                    style: testStyle,
                    strutStyle: testStrutStyle,
                    textDirection: TextDirection.ltr,
                    textScaler: testTextScaler,
                    textAlign: TextAlign.center,
                    maxLines: 3,
                  ).selectable(),
                ),
              ),
            ),
          );

          final SelectableText selectableText = tester.widget<SelectableText>(
            find.byType(SelectableText),
          );
          expect(selectableText.data, 'Hello selectable world');
          expect(selectableText.style, testStyle);
          expect(selectableText.strutStyle, testStrutStyle);
          expect(selectableText.textDirection, TextDirection.ltr);
          expect(selectableText.textScaler, testTextScaler);
          expect(selectableText.textAlign, TextAlign.center);
          expect(selectableText.maxLines, 3);
          expect(selectableText.contextMenuBuilder, isNotNull);

          // Long-press a word to trigger partial selection and context menu.
          final Offset wordOffset =
              tester.getTopLeft(find.byType(SelectableText)) +
              const Offset(10.0, 10.0);
          await tester.longPressAt(wordOffset);
          await tester.pumpAndSettle();

          final AdaptiveTextSelectionToolbar toolbar = tester
              .widget<AdaptiveTextSelectionToolbar>(
                find.byType(AdaptiveTextSelectionToolbar),
              );
          final List<ContextMenuButtonType> types = toolbar.buttonItems!
              .map((ContextMenuButtonItem item) => item.type)
              .toList();
          expect(
            types,
            containsAll(<ContextMenuButtonType>[
              ContextMenuButtonType.copy,
              ContextMenuButtonType.selectAll,
            ]),
          );
          expect(
            types.every(
              (ContextMenuButtonType type) =>
                  type == ContextMenuButtonType.copy ||
                  type == ContextMenuButtonType.selectAll,
            ),
            isTrue,
          );
        },
      );

      testWidgets(
        'returns EMPTY_WIDGET when no copy or selectAll actions are available',
        (WidgetTester tester) async {
          await tester.pumpWidget(
            MaterialApp(
              home: Scaffold(body: Center(child: const Text('').selectable())),
            ),
          );

          final SelectableText selectableText = tester.widget<SelectableText>(
            find.byType(SelectableText),
          );
          final EditableTextState editableTextState = tester
              .state<EditableTextState>(find.byType(EditableText));
          final BuildContext context = tester.element(
            find.byType(EditableText),
          );

          final Widget menu = selectableText.contextMenuBuilder!(
            context,
            editableTextState,
          );
          expect(menu, same(EMPTY_WIDGET));
        },
      );
    });
  });
}
