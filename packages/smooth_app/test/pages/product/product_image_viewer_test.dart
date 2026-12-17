import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/up_to_date_product_provider.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/helpers/camera_helper.dart';
import 'package:smooth_app/pages/crop_page.dart';
import 'package:smooth_app/pages/product/product_image_viewer.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';

import '../../tests_utils/local_database_mock.dart';
import '../../tests_utils/mocks.dart';

/// No pending edits.
class _UpToDateProductProvider extends UpToDateProductProvider {
  _UpToDateProductProvider(super.localDatabase);

  @override
  Product getLocalUpToDate(Product initialProduct) => initialProduct;
}

class _LocalDatabase extends MockLocalDatabase {
  @override
  late final UpToDateProductProvider upToDate = _UpToDateProductProvider(this);
}

// cf. https://github.com/openfoodfacts/smooth-app/issues/8206
void main() {
  // Any existing picture: the crop page reads it.
  const String photoPath = 'assets/app/release_icon_transparent.png';
  const MethodChannel imagePickerChannel = MethodChannel(
    'plugins.flutter.io/image_picker',
  );

  for (final bool isLoggedInMandatory in <bool>[false, true]) {
    testWidgets(
      'the photo taken with the placeholder button needs an account: '
      '$isLoggedInMandatory',
      (WidgetTester tester) async {
        SharedPreferences.setMockInitialValues(mockSharedPreferences());
        final UserPreferences userPreferences =
            await UserPreferences.getUserPreferences();
        // No camera here: the photo comes from the gallery.
        await CameraHelper.init();
        ProductQuery.setLanguage(null, userPreferences, languageCode: 'en');
        late final ProductPreferences productPreferences;
        productPreferences = ProductPreferences(
          ProductPreferencesSelection(
            setImportance: userPreferences.setImportance,
            getImportance: userPreferences.getImportance,
            notify: () => productPreferences.notifyListeners(),
          ),
        );

        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          imagePickerChannel,
          (MethodCall call) async => photoPath,
        );
        addTearDown(
          () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
            imagePickerChannel,
            null,
          ),
        );

        await tester.pumpWidget(
          MockSmoothApp(
            userPreferences,
            UserManagementProvider(),
            productPreferences,
            ThemeProvider(userPreferences),
            TextContrastProvider(userPreferences),
            ColorProvider(userPreferences),
            Scaffold(
              body: ProductImageViewer(
                product: Product(barcode: '8900000000005'),
                imageField: ImageField.FRONT,
                language: OpenFoodFactsLanguage.ENGLISH,
                setLanguage: (_) async {},
                isLoggedInMandatory: isLoggedInMandatory,
                isInitialImageViewed: false,
              ),
            ),
            localDatabase: _LocalDatabase(),
          ),
        );
        await tester.pump();

        await tester.tap(find.bySemanticsLabel('Take a picture').first);
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));

        final CropPage cropPage = tester.widget(find.byType(CropPage));
        expect(cropPage.inputFile.path, photoPath);
        expect(cropPage.isLoggedInMandatory, isLoggedInMandatory);
      },
    );
  }
}
