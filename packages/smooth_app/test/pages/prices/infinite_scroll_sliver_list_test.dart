import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/prices/infinite_scroll_manager.dart';
import 'package:smooth_app/pages/prices/infinite_scroll_sliver_list.dart';
import 'package:smooth_app/query/product_query.dart';

import '../../tests_utils/mocks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());

    final UserPreferences preferences =
        await UserPreferences.getUserPreferences();

    await ProductQuery.initCountry(preferences);
    ProductQuery.setLanguage(null, preferences, languageCode: 'en');
  });

  // A partial (18 items) and a complete (20 items) last page.
  for (final int total in <int>[18, 20]) {
    testWidgets('displays the last page of $total items', (
      WidgetTester tester,
    ) async {
      final _TestManager manager = _TestManager(total);
      final ScrollController controller = ScrollController();

      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryScrollController(
              controller: controller,
              child: CustomScrollView(
                controller: controller,
                slivers: <Widget>[
                  InfiniteScrollSliverList<int>(manager: manager),
                ],
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Scroll to the end several times while the second page is pending.
      controller.jumpTo(controller.position.maxScrollExtent);
      await tester.pump();

      controller.jumpTo(controller.position.maxScrollExtent - 10);
      controller.jumpTo(controller.position.maxScrollExtent);
      await tester.pump();

      expect(manager.requestedPages, <int>[1, 2]);

      manager.secondPage.complete();

      await tester.pumpAndSettle();

      controller.jumpTo(controller.position.maxScrollExtent);
      await tester.pumpAndSettle();

      expect(find.text('item ${total - 1}'), findsOneWidget);
      expect(manager.requestedPages, <int>[1, 2]);
    });
  }

  testWidgets('does not rebuild after being unmounted', (
    WidgetTester tester,
  ) async {
    final _TestManager manager = _TestManager(18);
    final ScrollController controller = ScrollController();

    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrimaryScrollController(
            controller: controller,
            child: CustomScrollView(
              controller: controller,
              slivers: <Widget>[
                InfiniteScrollSliverList<int>(manager: manager),
              ],
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Start loading the second page.
    controller.jumpTo(controller.position.maxScrollExtent);
    await tester.pump();

    expect(manager.requestedPages, <int>[1, 2]);
    expect(manager.secondPage.isCompleted, isFalse);

    // Unmount the list while the second page is still loading.
    await tester.pumpWidget(const SizedBox.shrink());

    // Complete the request after the widget has been disposed.
    manager.secondPage.complete();
    await tester.pump();

    // No setState should be called on the disposed widget.
    expect(tester.takeException(), isNull);
  });
}

class _TestManager extends InfiniteScrollManager<int> {
  _TestManager(this.total);

  static const int _pageSize = 10;

  final int total;
  final List<int> requestedPages = <int>[];
  final Completer<void> secondPage = Completer<void>();

  @override
  Future<void> fetchData(int pageNumber) async {
    requestedPages.add(pageNumber);

    if (pageNumber == 2) {
      await secondPage.future;
    }

    final int start = (pageNumber - 1) * _pageSize;
    final int count = pageNumber == 1 ? _pageSize : total - _pageSize;

    updateItems(
      newItems: List<int>.generate(
        count,
        (int index) => start + index,
      ),
      pageNumber: pageNumber,
      totalItems: total,
      totalPages: 2,
    );
  }

  @override
  Widget buildItem({
    required BuildContext context,
    required int item,
  }) => SizedBox(
    height: 100,
    child: Text('item $item'),
  );

  @override
  Widget get emptyListIcon => const SizedBox.shrink();

  @override
  String emptyListTitle(
    AppLocalizations appLocalizations,
  ) => '';

  @override
  String emptyListExplanation(
    AppLocalizations appLocalizations,
  ) => '';
}
