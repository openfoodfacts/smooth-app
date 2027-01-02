import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/folksonomy/folksonomy_list_attributes_card.dart';
import 'package:smooth_app/pages/folksonomy/folksonomy_provider.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/smooth_view_padding.dart';

import '../../tests_utils/mocks.dart';

const String _barcode = '5607047013182';

ProductTag _getTag(String key, String value) => ProductTag(
  barcode: _barcode,
  key: key,
  value: value,
  owner: '',
  version: 1,
  editor: '',
  lastEdit: DateTime(2026),
  comment: '',
);

class _FakeFolksonomyProvider extends ValueNotifier<FolksonomyState>
    implements FolksonomyProvider {
  _FakeFolksonomyProvider(List<ProductTag> tags)
    : super(FolksonomyStateLoaded(tags: tags));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// cf. https://github.com/openfoodfacts/smooth-app/issues/8199
void main() {
  testWidgets('a link shows the warning before being opened', (
    WidgetTester tester,
  ) async {
    const String link = 'https://example.com/product';
    const String unsafeLink = 'http://example.com/product';

    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    final UserPreferences userPreferences =
        await UserPreferences.getUserPreferences();
    final _FakeFolksonomyProvider provider = _FakeFolksonomyProvider(
      <ProductTag>[_getTag('link', link), _getTag('other', unsafeLink)],
    );
    addTearDown(provider.dispose);

    await tester.pumpWidget(
      SmoothViewPadding(
        child: MockSmoothApp(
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
          MultiProvider(
            providers: <SingleChildWidget>[
              Provider<Product>.value(value: Product(barcode: _barcode)),
              ChangeNotifierProvider<FolksonomyProvider>.value(value: provider),
            ],
            child: const Scaffold(
              body: SingleChildScrollView(
                child: FolksonomyListAttributesCard(),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final AppLocalizations appLocalizations = AppLocalizations.of(
      tester.element(find.byType(FolksonomyListAttributesCard)),
    );
    final Finder warning = find.text(
      appLocalizations.folksonomy_action_external_link_warning,
    );

    // Like in the "Product properties" page, only https values are links.
    await tester.tap(find.text(unsafeLink));
    await tester.pumpAndSettle();
    expect(warning, findsNothing);

    await tester.tap(find.text(link));
    await tester.pumpAndSettle();
    expect(warning, findsOneWidget);
  });
}
