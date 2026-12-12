import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_app/l10n/app_localizations_en.dart';
import 'package:smooth_app/pages/product/common/product_list_item_popup_items.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/widgets/smooth_menu_button.dart';

void main() {
  group('ProductListItemPopupRank', () {
    test(
      'getTitle returns product_list_your_ranking ("Your ranking") and getIcon uses Trophy',
      () {
        final AppLocalizationsEn appLocalizations = AppLocalizationsEn();
        final ProductListItemPopupRank rankItem = ProductListItemPopupRank();
        final ProductListItemPopupSideBySide sideBySideItem =
            ProductListItemPopupSideBySide();

        expect(rankItem.getTitle(appLocalizations), 'Your ranking');
        expect(
          rankItem.getTitle(appLocalizations),
          appLocalizations.product_list_your_ranking,
        );
        expect(
          rankItem.getTitle(appLocalizations),
          isNot(sideBySideItem.getTitle(appLocalizations)),
        );

        expect(rankItem.getIcon(), isA<icons.Trophy>());
        expect(
          rankItem.getIcon().runtimeType,
          isNot(sideBySideItem.getIcon().runtimeType),
        );

        final SmoothPopupMenuItem<ProductListItemPopupItem> menuItem = rankItem
            .getMenuItem(appLocalizations, true);
        expect(menuItem.label, appLocalizations.product_list_your_ranking);
        expect(menuItem.icon, isA<icons.Trophy>());
        expect(menuItem.enabled, isTrue);
      },
    );
  });
}
