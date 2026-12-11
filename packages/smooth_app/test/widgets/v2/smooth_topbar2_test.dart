import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/v2/smooth_topbar2.dart';

import '../../tests_utils/mocks.dart';

class _TrackingScrollController extends ScrollController {
  int listenerCount = 0;

  @override
  void addListener(VoidCallback listener) {
    listenerCount++;
    super.addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    listenerCount--;
    super.removeListener(listener);
  }
}

void main() {
  late ThemeProvider themeProvider;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    final UserPreferences userPreferences =
        await UserPreferences.getUserPreferences();
    themeProvider = ThemeProvider(userPreferences);
  });

  Widget buildTestHost({
    required ScrollController? scrollController,
    required bool showTopBar,
    bool elevationOnScroll = true,
    bool reducedHeightOnScroll = false,
    double elevation = 4.0,
    bool attachScrollView = true,
  }) {
    final Widget content = Column(
      children: <Widget>[
        if (showTopBar)
          SmoothTopBar2(
            title: 'Test Title',
            productType: null,
            elevation: elevation,
            elevationOnScroll: elevationOnScroll,
            reducedHeightOnScroll: reducedHeightOnScroll,
          ),
        if (attachScrollView && scrollController != null)
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: 40,
              itemBuilder: (_, int index) =>
                  SizedBox(height: 50.0, child: Text('Item $index')),
            ),
          ),
      ],
    );

    final Widget wrapped = scrollController != null
        ? PrimaryScrollController(controller: scrollController, child: content)
        : PrimaryScrollController.none(child: content);

    return ChangeNotifierProvider<ThemeProvider>.value(
      value: themeProvider,
      child: MaterialApp(
        theme: ThemeData(
          extensions: <ThemeExtension<dynamic>>[
            SmoothColorsThemeExtension.defaultValues(true),
          ],
        ),
        home: Scaffold(body: wrapped),
      ),
    );
  }

  testWidgets(
    'scrolling a shared PrimaryScrollController after SmoothTopBar2 unmounts does not throw',
    (WidgetTester tester) async {
      final _TrackingScrollController controller = _TrackingScrollController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        buildTestHost(
          scrollController: controller,
          showTopBar: true,
          elevationOnScroll: true,
          reducedHeightOnScroll: true,
        ),
      );
      await tester.pump();

      expect(controller.listenerCount, 1);

      // Unmount SmoothTopBar2 while keeping the PrimaryScrollController alive.
      await tester.pumpWidget(
        buildTestHost(scrollController: controller, showTopBar: false),
      );
      await tester.pump();

      expect(controller.listenerCount, 0);

      // Scrolling the still-active controller must not throw.
      controller.jumpTo(120.0);
      await tester.pump();

      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'swapping PrimaryScrollController detaches from the old controller and listens to the new one',
    (WidgetTester tester) async {
      final _TrackingScrollController controllerA = _TrackingScrollController();
      final _TrackingScrollController controllerB = _TrackingScrollController();
      addTearDown(controllerA.dispose);
      addTearDown(controllerB.dispose);

      await tester.pumpWidget(
        buildTestHost(
          scrollController: controllerA,
          showTopBar: true,
          elevationOnScroll: true,
          reducedHeightOnScroll: true,
        ),
      );
      await tester.pump();

      expect(controllerA.listenerCount, 1);
      expect(controllerB.listenerCount, 0);

      // Swap PrimaryScrollController to controllerB.
      await tester.pumpWidget(
        buildTestHost(
          scrollController: controllerB,
          showTopBar: true,
          elevationOnScroll: true,
          reducedHeightOnScroll: true,
        ),
      );
      await tester.pump();

      expect(controllerA.listenerCount, 0);
      expect(controllerB.listenerCount, 1);

      // Scrolling controllerB updates the top bar elevation.
      controllerB.jumpTo(HEADER_ROUNDED_RADIUS.x * 2.0);
      await tester.pump();

      final PhysicalModel physicalModel = tester.widget<PhysicalModel>(
        find.descendant(
          of: find.byType(SmoothTopBar2),
          matching: find.byType(PhysicalModel),
        ),
      );
      expect(physicalModel.elevation, 4.0);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('updates elevation and reduced height on scroll while mounted', (
    WidgetTester tester,
  ) async {
    final _TrackingScrollController controller = _TrackingScrollController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildTestHost(
        scrollController: controller,
        showTopBar: true,
        elevation: 6.0,
        elevationOnScroll: true,
        reducedHeightOnScroll: true,
      ),
    );
    await tester.pump();

    PhysicalModel getPhysicalModel() => tester.widget<PhysicalModel>(
      find.descendant(
        of: find.byType(SmoothTopBar2),
        matching: find.byType(PhysicalModel),
      ),
    );

    double getTopBarHeight() =>
        tester.getSize(find.byType(SmoothTopBar2)).height;

    expect(getPhysicalModel().elevation, 0.0);
    expect(getTopBarHeight(), SmoothTopBar2.kTopBar2Height);

    // Scroll halfway through the header animation range.
    controller.jumpTo(HEADER_ROUNDED_RADIUS.x);
    await tester.pump();

    expect(getPhysicalModel().elevation, closeTo(3.0, 0.001));
    expect(
      getTopBarHeight(),
      closeTo((SmoothTopBar2.kTopBar2Height + kToolbarHeight) / 2.0, 0.001),
    );

    // Scroll past the full animation range.
    controller.jumpTo(HEADER_ROUNDED_RADIUS.x * 4.0);
    await tester.pump();

    expect(getPhysicalModel().elevation, 6.0);
    expect(getTopBarHeight(), closeTo(kToolbarHeight, 0.001));

    // Scroll back to top.
    controller.jumpTo(0.0);
    await tester.pump();

    expect(getPhysicalModel().elevation, 0.0);
    expect(getTopBarHeight(), SmoothTopBar2.kTopBar2Height);
  });

  testWidgets(
    'didUpdateWidget re-syncs listener and resets elevation when elevationOnScroll changes',
    (WidgetTester tester) async {
      final _TrackingScrollController controller = _TrackingScrollController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        buildTestHost(
          scrollController: controller,
          showTopBar: true,
          elevation: 5.0,
          elevationOnScroll: true,
          reducedHeightOnScroll: false,
        ),
      );
      await tester.pump();

      expect(controller.listenerCount, 1);

      PhysicalModel getPhysicalModel() => tester.widget<PhysicalModel>(
        find.descendant(
          of: find.byType(SmoothTopBar2),
          matching: find.byType(PhysicalModel),
        ),
      );
      expect(getPhysicalModel().elevation, 0.0);

      // Disable elevationOnScroll -> listener detaches and static elevation applies.
      await tester.pumpWidget(
        buildTestHost(
          scrollController: controller,
          showTopBar: true,
          elevation: 5.0,
          elevationOnScroll: false,
          reducedHeightOnScroll: false,
        ),
      );
      await tester.pump();

      expect(controller.listenerCount, 0);
      expect(getPhysicalModel().elevation, 5.0);

      // Re-enable elevationOnScroll -> listener reattaches.
      await tester.pumpWidget(
        buildTestHost(
          scrollController: controller,
          showTopBar: true,
          elevation: 5.0,
          elevationOnScroll: true,
          reducedHeightOnScroll: false,
        ),
      );
      await tester.pump();

      expect(controller.listenerCount, 1);
      expect(getPhysicalModel().elevation, 0.0);
    },
  );

  testWidgets(
    'handles missing PrimaryScrollController and controller without clients safely',
    (WidgetTester tester) async {
      // No PrimaryScrollController.
      await tester.pumpWidget(
        buildTestHost(
          scrollController: null,
          showTopBar: true,
          elevationOnScroll: true,
          reducedHeightOnScroll: true,
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);

      // PrimaryScrollController with zero attached scroll positions.
      final _TrackingScrollController detachedController =
          _TrackingScrollController();
      addTearDown(detachedController.dispose);

      await tester.pumpWidget(
        buildTestHost(
          scrollController: detachedController,
          showTopBar: true,
          elevationOnScroll: true,
          reducedHeightOnScroll: true,
          attachScrollView: false,
        ),
      );
      await tester.pump();

      // Trigger listeners manually while hasClients is false.
      // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
      detachedController.notifyListeners();
      await tester.pump();

      expect(tester.takeException(), isNull);
    },
  );
}
