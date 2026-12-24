import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/cards/product_cards/smooth_product_image.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_image_data.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/database/transient_file.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/autosize_text.dart';

import '../../tests_utils/local_database_mock.dart';
import '../../tests_utils/mocks.dart';

/// Error message of a [ProductPicture].
Finder _findError() => find.byWidgetPredicate(
  (Widget widget) =>
      widget is AutoSizeText && widget.text == 'Unable to load the image!',
);

// 1x1 png
final Uint8List _validPng = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGA'
  'WjR9awAAAABJRU5ErkJggg==',
);

// cf. https://github.com/openfoodfacts/smooth-app/issues/8182
void main() {
  Future<void> pumpPicture(WidgetTester tester, ProductPicture picture) async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    final UserPreferences userPreferences =
        await UserPreferences.getUserPreferences();
    await tester.pumpWidget(
      MockSmoothApp(
        userPreferences,
        UserManagementProvider(),
        ProductPreferences(
          ProductPreferencesSelection(
            setImportance: userPreferences.setImportance,
            getImportance: userPreferences.getImportance,
            notify: () {},
          ),
        ),
        ThemeProvider(userPreferences),
        TextContrastProvider(userPreferences),
        ColorProvider(userPreferences),
        Scaffold(body: Center(child: picture)),
      ),
    );
    // Localizations.
    await tester.pump(const Duration(seconds: 1));
    // Real time, to let the images load (or fail).
    for (int i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
    }
    // The blurred background has no error builder.
    tester.takeException();
  }

  bool isDisplayed(WidgetTester tester, ImageProvider provider) => tester
      .widgetList<Image>(find.byType(Image))
      .any((Image image) => image.image == provider);

  testWidgets('a new image is displayed after an error', (
    WidgetTester tester,
  ) async {
    const Size size = Size(100, 100);
    await pumpPicture(
      tester,
      ProductPicture.fromImageProvider(
        imageProvider: MemoryImage(Uint8List.fromList(<int>[0, 1, 2])),
        size: size,
      ),
    );
    expect(_findError(), findsOneWidget);

    final ImageProvider valid = MemoryImage(_validPng);
    await pumpPicture(
      tester,
      ProductPicture.fromImageProvider(imageProvider: valid, size: size),
    );
    expect(_findError(), findsNothing);
    expect(isDisplayed(tester, valid), isTrue);
  });

  testWidgets('the uploaded image replaces a server image not available yet', (
    WidgetTester tester,
  ) async {
    final Directory directory = Directory.systemTemp.createTempSync();
    addTearDown(() => directory.deleteSync(recursive: true));
    final File uploaded = File('${directory.path}/uploaded.png')
      ..writeAsBytesSync(_validPng);

    // In tests, all the network images fail.
    TransientFile getFile() => TransientFile.fromProductImageData(
      const ProductImageData(
        imageId: '1',
        imageField: ImageField.INGREDIENTS,
        imageUrl: 'https://example.com/ingredients_en.1.400.jpg',
        language: OpenFoodFactsLanguage.ENGLISH,
      ),
      '123',
      OpenFoodFactsLanguage.ENGLISH,
    );
    getFile().putUploadedImage(MockLocalDatabase(), uploaded);

    await pumpPicture(
      tester,
      ProductPicture.fromTransientFile(
        transientFile: getFile(),
        size: const Size(100, 100),
      ),
    );
    expect(_findError(), findsNothing);
    expect(isDisplayed(tester, FileImage(uploaded)), isTrue);
  });

  testWidgets('the uploaded image is displayed when there is no server image', (
    WidgetTester tester,
  ) async {
    final Directory directory = Directory.systemTemp.createTempSync();
    addTearDown(() => directory.deleteSync(recursive: true));
    final File uploaded = File('${directory.path}/uploaded.png')
      ..writeAsBytesSync(_validPng);

    TransientFile(
      ImageField.FRONT,
      '456',
      OpenFoodFactsLanguage.ENGLISH,
    ).putUploadedImage(MockLocalDatabase(), uploaded);

    await pumpPicture(
      tester,
      ProductPicture.fromProduct(
        product: Product(barcode: '456'),
        imageField: ImageField.FRONT,
        language: OpenFoodFactsLanguage.ENGLISH,
        size: const Size(100, 100),
      ),
    );
    expect(_findError(), findsNothing);
    expect(isDisplayed(tester, FileImage(uploaded)), isTrue);
  });
}
