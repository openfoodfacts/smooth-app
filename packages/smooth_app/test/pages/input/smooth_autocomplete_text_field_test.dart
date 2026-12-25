import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/pages/input/smooth_autocomplete_text_field.dart';
import 'package:smooth_app/pages/product/autocomplete.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/smooth_theme.dart';
import 'package:smooth_app/themes/theme_provider.dart';

import '../../tests_utils/mocks.dart';

class _FakeAutocompleter implements Autocompleter {
  @override
  Future<List<String>> getSuggestions(String input) async {
    await Future<void>.delayed(switch (input) {
      'instant' => Duration.zero,
      'slow' || 'slow ' => const Duration(seconds: 3),
      'slower' => const Duration(seconds: 6),
      _ => delay,
    });
    return List<String>.generate(15, (int i) => '$input $i');
  }

  /// Like a real server, never as fast as a frame.
  static const Duration delay = Duration(milliseconds: 100);
}

void main() {
  const Key barKey = Key('bar');

  /// Types [text] and waits for the suggestions.
  Future<void> type(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    // Small steps, to get frames between the debounce, loading and results.
    for (int i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  /// Shows a field [top] pixels down the list, and searches for "choc".
  Future<void> search(
    WidgetTester tester, {
    double top = 0.0,
    Iterable<String> Function()? getExcludedSuggestions,
  }) async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    final UserPreferences prefs = await UserPreferences.getUserPreferences();
    final ThemeProvider themeProvider = ThemeProvider(prefs);
    final FocusNode focusNode = FocusNode();
    final TextEditingController controller = TextEditingController();
    addTearDown(focusNode.dispose);
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      ChangeNotifierProvider<ThemeProvider>.value(
        value: themeProvider,
        child: MaterialApp(
          theme: SmoothTheme.getThemeData(
            Brightness.light,
            themeProvider,
            () => ColorProvider(prefs),
            () => TextContrastProvider(prefs),
          ),
          home: Scaffold(
            body: ListView(
              children: <Widget>[
                SizedBox(height: top),
                LayoutBuilder(
                  builder: (_, BoxConstraints constraints) =>
                      SmoothAutocompleteTextField(
                        focusNode: focusNode,
                        controller: controller,
                        autocompleteKey: UniqueKey(),
                        hintText: 'category',
                        constraints: constraints,
                        manager: AutocompleteManager(_FakeAutocompleter()),
                        getExcludedSuggestions: getExcludedSuggestions,
                      ),
                ),
              ],
            ),
            bottomNavigationBar: const SizedBox(key: barKey, height: 80.0),
          ),
        ),
      ),
    );

    await type(tester, 'choc');
  }

  /// Returns the options box, for a field [top] pixels down the list.
  Future<Rect> showOptions(WidgetTester tester, double top) async {
    await search(tester, top: top);

    final Finder options = find
        .descendant(
          of: find.byType(AutocompleteOptions<String>),
          matching: find.byType(Material),
        )
        .first;
    expect(options, findsOneWidget);
    return tester.getRect(options);
  }

  testWidgets('options do not cover the bottom bar', (
    WidgetTester tester,
  ) async {
    final Rect options = await showOptions(tester, 350.0);
    expect(
      options.bottom,
      lessThanOrEqualTo(tester.getRect(find.byKey(barKey)).top),
    );
  });

  testWidgets('options show two rows when the field is near the bar', (
    WidgetTester tester,
  ) async {
    final Rect options = await showOptions(tester, 440.0);
    expect(options.height, greaterThanOrEqualTo(MINIMUM_TOUCH_SIZE * 2));
  });

  /// Returns the suggestions given to the options box.
  List<String> suggestions(WidgetTester tester) => tester
      .widget<AutocompleteOptions<String>>(
        find.byType(AutocompleteOptions<String>),
      )
      .options
      .toList();

  testWidgets('items already selected are not suggested', (
    WidgetTester tester,
  ) async {
    await search(
      tester,
      getExcludedSuggestions: () => <String>['choc 0', ' CHOC 2 '],
    );
    expect(suggestions(tester), hasLength(13));
    expect(suggestions(tester), isNot(contains('choc 0')));
    expect(suggestions(tester), contains('choc 1'));
    expect(suggestions(tester), isNot(contains('choc 2')));
  });

  testWidgets('an item is suggested again once removed from the selection', (
    WidgetTester tester,
  ) async {
    final List<String> selected = <String>['choc 0'];
    await search(tester, getExcludedSuggestions: () => selected);
    expect(suggestions(tester), isNot(contains('choc 0')));

    selected.clear();
    for (final String text in <String>['cho', 'choc']) {
      await type(tester, text);
    }
    expect(suggestions(tester), contains('choc 0'));
  });

  testWidgets('no options and no spinner if everything is already selected', (
    WidgetTester tester,
  ) async {
    await search(
      tester,
      getExcludedSuggestions: () =>
          List<String>.generate(15, (int i) => 'choc $i'),
    );
    expect(find.byType(AutocompleteOptions<String>), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  group('spinner, while a slow search is running', () {
    final Finder spinner = find.byType(CircularProgressIndicator);

    /// Everything is excluded for [searches].
    Iterable<String> Function() exclude(List<String> searches) =>
        () => <String>[
          for (final String search in searches)
            for (int i = 0; i < 15; i++) '$search $i',
        ];

    testWidgets('stops when going back to a search with no options left', (
      WidgetTester tester,
    ) async {
      await search(tester, getExcludedSuggestions: exclude(<String>['choc']));
      await type(tester, 'slow');
      expect(spinner, findsOneWidget);

      await type(tester, 'choc');
      expect(spinner, findsNothing);

      // The slow search ends
      await tester.pump(const Duration(seconds: 3));
      await tester.pump();
      expect(spinner, findsNothing);
    });

    testWidgets('stops when the text is removed', (WidgetTester tester) async {
      await search(tester);
      await type(tester, 'slow');
      expect(spinner, findsOneWidget);

      await type(tester, '');
      expect(spinner, findsNothing);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('goes on when an older search has no options left', (
      WidgetTester tester,
    ) async {
      await search(tester, getExcludedSuggestions: exclude(<String>['slow']));
      await type(tester, 'slow');
      await type(tester, 'slower');

      // "slow" ends, but not "slower"
      await tester.pump(const Duration(seconds: 2));
      await tester.pump();
      expect(spinner, findsOneWidget);

      await tester.pump(const Duration(seconds: 4));
      await tester.pump();
      await tester.pump();
      expect(spinner, findsNothing);
      expect(suggestions(tester), contains('slower 0'));
    });

    testWidgets('goes on when only the space at the end was removed', (
      WidgetTester tester,
    ) async {
      await search(tester, getExcludedSuggestions: exclude(<String>['slow ']));
      await type(tester, 'slow ');
      await type(tester, 'slow');

      // "slow " ends, but not "slow"
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
      expect(spinner, findsOneWidget);

      await tester.pump(const Duration(seconds: 3));
      await tester.pump();
      await tester.pump();
      expect(spinner, findsNothing);
    });

    testWidgets('does not start after an instant answer without options', (
      WidgetTester tester,
    ) async {
      await search(
        tester,
        getExcludedSuggestions: exclude(<String>['instant']),
      );
      await type(tester, 'instant');
      expect(spinner, findsNothing);
    });

    testWidgets('stops with no options left and a space at the end', (
      WidgetTester tester,
    ) async {
      await search(tester, getExcludedSuggestions: exclude(<String>['milk ']));
      await type(tester, 'milk ');
      expect(find.byType(AutocompleteOptions<String>), findsNothing);
      expect(spinner, findsNothing);
    });
  });
}
