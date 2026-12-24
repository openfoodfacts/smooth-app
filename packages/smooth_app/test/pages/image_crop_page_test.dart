import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:scanner_shared/scanner_shared.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/helpers/camera_helper.dart';
import 'package:smooth_app/helpers/global_vars.dart';
import 'package:smooth_app/pages/image_crop_page.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';

import '../tests_utils/mocks.dart';

class _AlwaysHasCameraScanner extends MockedScanner {
  const _AlwaysHasCameraScanner();

  @override
  Future<bool> hasCamera({required bool front}) async => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const MethodChannel imagePickerChannel = MethodChannel(
    'plugins.flutter.io/image_picker',
  );

  late UserPreferences userPreferences;
  late SharedPreferences sharedPreferences;
  late ProductPreferences productPreferences;

  setUpAll(() async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    GlobalVars.barcodeScanner = const _AlwaysHasCameraScanner();
    await CameraHelper.init();
    debugDefaultTargetPlatformOverride = null;

    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    userPreferences = await UserPreferences.getUserPreferences();
    sharedPreferences = await SharedPreferences.getInstance();

    productPreferences = ProductPreferences(
      ProductPreferencesSelection(
        setImportance: userPreferences.setImportance,
        getImportance: userPreferences.getImportance,
        notify: () => productPreferences.notifyListeners(),
      ),
    );
    await productPreferences.init(PlatformAssetBundle());
    await userPreferences.init(productPreferences);
    await ProductQuery.initCountry(userPreferences);
  });

  setUp(() async {
    await sharedPreferences.remove('userPictureSource');
    await sharedPreferences.remove('lastPictureSource');
  });

  void mockImagePicker(FutureOr<String?> Function(int? source) handler) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(imagePickerChannel, (
          MethodCall methodCall,
        ) async {
          if (methodCall.method == 'pickImage') {
            final Map<dynamic, dynamic>? args =
                methodCall.arguments as Map<dynamic, dynamic>?;
            return handler(args?['source'] as int?);
          }
          return null;
        });
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(imagePickerChannel, null);
    });
  }

  Widget buildTestApp(WidgetTester tester, WidgetBuilder builder) {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);

    return MockSmoothApp(
      userPreferences,
      UserManagementProvider(),
      productPreferences,
      ThemeProvider(userPreferences),
      TextContrastProvider(userPreferences),
      ColorProvider(userPreferences),
      Scaffold(body: Builder(builder: builder)),
    );
  }

  Widget buildPickButton(
    WidgetTester tester, {
    required void Function(XFile? file) onResult,
    UserPictureSource? forcedSource,
  }) {
    return buildTestApp(tester, (BuildContext context) {
      return ElevatedButton(
        onPressed: () async {
          onResult(await pickImageFile(context, forcedSource: forcedSource));
        },
        child: const Text('Add photo'),
      );
    });
  }

  group('pickImageFile source remembrance', () {
    testWidgets(
      'fresh install prompts user, cancels without saving, then remembers and reuses picked source',
      (WidgetTester tester) async {
        final List<int?> requestedSources = <int?>[];
        String? nextResult;
        mockImagePicker((int? source) {
          requestedSources.add(source);
          return nextResult;
        });

        XFile? pickedFile;
        await tester.pumpWidget(
          buildPickButton(tester, onResult: (XFile? file) => pickedFile = file),
        );
        await tester.pumpAndSettle();

        // 1st call: prompt appears, user taps Camera and cancels -> not remembered
        nextResult = null;
        await tester.tap(find.text('Add photo'));
        await tester.pumpAndSettle();
        expect(find.byIcon(Icons.camera_alt), findsOneWidget);
        expect(find.byIcon(Icons.image), findsOneWidget);

        await tester.tap(find.byIcon(Icons.camera_alt));
        await tester.pumpAndSettle();
        expect(requestedSources, <int?>[0]);
        expect(pickedFile, isNull);
        expect(userPreferences.lastPictureSource, isNull);

        // 2nd call: prompt still appears; picking a photo remembers Camera
        nextResult = 'test/path/camera.jpg';
        await tester.tap(find.text('Add photo'));
        await tester.pumpAndSettle();
        expect(find.byIcon(Icons.camera_alt), findsOneWidget);

        await tester.tap(find.byIcon(Icons.camera_alt));
        await tester.pumpAndSettle();
        expect(requestedSources, <int?>[0, 0]);
        expect(pickedFile?.path, 'test/path/camera.jpg');
        expect(userPreferences.lastPictureSource, UserPictureSource.CAMERA);
        expect(userPreferences.explicitUserPictureSource, isNull);
        expect(sharedPreferences.getString('lastPictureSource'), 'C');

        // 3rd call: reuses remembered Camera without modal sheet
        await tester.tap(find.text('Add photo'));
        await tester.pumpAndSettle();
        expect(find.byIcon(Icons.image), findsNothing);
        expect(requestedSources, <int?>[0, 0, 0]);
      },
    );

    testWidgets(
      'explicit SELECT ("Ask each time") always prompts even if last source exists',
      (WidgetTester tester) async {
        int? lastRequestedSource;
        mockImagePicker((int? source) {
          lastRequestedSource = source;
          return 'test/path/gallery.jpg';
        });

        await userPreferences.setLastPictureSource(UserPictureSource.CAMERA);
        await userPreferences.setUserPictureSource(UserPictureSource.SELECT);

        XFile? pickedFile;
        await tester.pumpWidget(
          buildPickButton(tester, onResult: (XFile? file) => pickedFile = file),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Add photo'));
        await tester.pumpAndSettle();

        // Modal sheet should appear because user explicitly configured "Ask each time"
        expect(find.byIcon(Icons.camera_alt), findsOneWidget);
        expect(find.byIcon(Icons.image), findsOneWidget);

        await tester.tap(find.byIcon(Icons.image));
        await tester.pumpAndSettle();

        expect(lastRequestedSource, 1);
        expect(pickedFile?.path, 'test/path/gallery.jpg');
        expect(userPreferences.lastPictureSource, UserPictureSource.GALLERY);
        expect(
          userPreferences.explicitUserPictureSource,
          UserPictureSource.SELECT,
        );
      },
    );

    testWidgets('checking "Remember my choice" saves explicit preference', (
      WidgetTester tester,
    ) async {
      int? lastRequestedSource;
      mockImagePicker((int? source) {
        lastRequestedSource = source;
        return 'test/path/gallery.jpg';
      });

      XFile? pickedFile;
      await tester.pumpWidget(
        buildPickButton(tester, onResult: (XFile? file) => pickedFile = file),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Add photo'));
      await tester.pumpAndSettle();

      // Toggle "Remember my choice" and select Gallery
      await tester.tap(find.text('Remember my choice'));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.image));
      await tester.pumpAndSettle();

      expect(lastRequestedSource, 1);
      expect(pickedFile?.path, 'test/path/gallery.jpg');
      expect(
        userPreferences.explicitUserPictureSource,
        UserPictureSource.GALLERY,
      );
      expect(userPreferences.userPictureSource, UserPictureSource.GALLERY);
      expect(userPreferences.lastPictureSource, isNull);
      expect(sharedPreferences.getString('userPictureSource'), 'G');
      expect(sharedPreferences.getString('lastPictureSource'), isNull);
    });

    testWidgets(
      'pickImageFile with forcedSource respects source and preserves remembered preference',
      (WidgetTester tester) async {
        int? lastRequestedSource;
        mockImagePicker((int? source) {
          lastRequestedSource = source;
          return 'test/path/photo.jpg';
        });

        await userPreferences.setLastPictureSource(UserPictureSource.CAMERA);

        await tester.pumpWidget(
          buildTestApp(tester, (BuildContext context) {
            return Column(
              children: <Widget>[
                ElevatedButton(
                  onPressed: () => pickImageFile(
                    context,
                    forcedSource: UserPictureSource.GALLERY,
                  ),
                  child: const Text('Forced Gallery'),
                ),
                ElevatedButton(
                  onPressed: () => pickImageFile(
                    context,
                    forcedSource: UserPictureSource.SELECT,
                  ),
                  child: const Text('Forced Select'),
                ),
              ],
            );
          }),
        );
        await tester.pumpAndSettle();

        // 1. Forced GALLERY uses gallery (1) and does NOT overwrite lastPictureSource
        await tester.tap(find.text('Forced Gallery'));
        await tester.pumpAndSettle();
        expect(lastRequestedSource, 1);
        expect(userPreferences.lastPictureSource, UserPictureSource.CAMERA);

        // 2. Forced SELECT delegates to source resolution, reusing remembered CAMERA (0)
        await tester.tap(find.text('Forced Select'));
        await tester.pumpAndSettle();
        expect(lastRequestedSource, 0);
        expect(userPreferences.lastPictureSource, UserPictureSource.CAMERA);
      },
    );

    testWidgets(
      'remembered camera failure clears lastPictureSource and falls back to source sheet',
      (WidgetTester tester) async {
        final List<int?> requestedSources = <int?>[];
        mockImagePicker((int? source) {
          requestedSources.add(source);
          if (source == 0) {
            throw PlatformException(code: 'camera_access_denied');
          }
          return 'test/path/gallery.jpg';
        });

        await userPreferences.setLastPictureSource(UserPictureSource.CAMERA);

        XFile? pickedFile;
        await tester.pumpWidget(
          buildPickButton(tester, onResult: (XFile? file) => pickedFile = file),
        );
        await tester.pumpAndSettle();

        // Remembered Camera fails -> clears lastPictureSource and opens sheet
        await tester.tap(find.text('Add photo'));
        await tester.pumpAndSettle();
        expect(find.byIcon(Icons.camera_alt), findsOneWidget);
        expect(find.byIcon(Icons.image), findsOneWidget);
        expect(userPreferences.lastPictureSource, isNull);

        // User chooses Gallery from the fallback sheet
        await tester.tap(find.byIcon(Icons.image));
        await tester.pumpAndSettle();
        expect(requestedSources, <int?>[0, 1]);
        expect(pickedFile?.path, 'test/path/gallery.jpg');
        expect(userPreferences.lastPictureSource, UserPictureSource.GALLERY);
      },
    );

    testWidgets(
      'explicit camera preference still rethrows PlatformException without opening sheet',
      (WidgetTester tester) async {
        mockImagePicker((int? source) {
          throw PlatformException(code: 'camera_access_denied');
        });

        await userPreferences.setUserPictureSource(UserPictureSource.CAMERA);

        Object? caughtError;
        await tester.pumpWidget(
          buildTestApp(tester, (BuildContext context) {
            return ElevatedButton(
              onPressed: () async {
                try {
                  await pickImageFile(context);
                } catch (e) {
                  caughtError = e;
                }
              },
              child: const Text('Add photo'),
            );
          }),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Add photo'));
        await tester.pumpAndSettle();

        expect(caughtError, isA<PlatformException>());
        expect(find.byIcon(Icons.image), findsNothing);
      },
    );
  });
}
