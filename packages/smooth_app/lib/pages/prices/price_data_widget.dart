import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/prices/get_prices_model.dart';
import 'package:smooth_app/pages/prices/price_data_entry.dart';
import 'package:smooth_app/pages/prices/price_data_value.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/smooth_menu_button.dart';

/// Price Data display (no product data here).
class PriceDataWidget extends StatelessWidget {
  const PriceDataWidget(
    this.price, {
    required this.model,
    required this.showOptionsMenu,
    this.padding,
    super.key,
  });

  final Price price;
  final GetPricesModel model;
  final VoidCallback showOptionsMenu;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final SmoothColorsThemeExtension extension = context
        .extension<SmoothColorsThemeExtension>();
    final bool lightTheme = context.lightTheme();
    final String locale = Localizations.localeOf(context).toLanguageTag();

    final DateTime purchased = price.date.toLocal();
    final DateTime created = price.created.toLocal();
    final String? locationLabel = _getLocationLabel();

    return DefaultTextStyle.merge(
      style: TextStyle(color: extension.primaryBlack, fontSize: 15.0),
      child: Padding(
        padding:
            padding ??
            const EdgeInsetsDirectional.symmetric(
              horizontal: MEDIUM_SPACE,
              vertical: BALANCED_SPACE,
            ),
        child: IconTheme.merge(
          data: IconThemeData(
            color: lightTheme
                ? extension.primaryNormal
                : extension.primaryMedium,
          ),
          child: Column(
            spacing: SMALL_SPACE,
            children: <Widget>[
              Row(
                spacing: VERY_SMALL_SPACE,
                children: <Widget>[
                  Expanded(
                    child: Tooltip(
                      message: appLocalizations.prices_adding_timestamp_tooltip(
                        DateFormat.yMd(locale).add_Hm().format(created),
                      ),
                      enableFeedback: true,
                      child: PriceDataEntry(
                        icon: const icons.Clock.alt(size: 19.0),
                        label: DateFormat.yMd(locale).format(purchased),
                        shortLabel: DateFormat.Md(locale).format(purchased),
                        labelStyle: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                        labelPadding: const EdgeInsetsDirectional.only(
                          bottom: 2.5,
                        ),
                      ),
                    ),
                  ),
                  PriceDataValue(price: price),
                ],
              ),
              Row(
                children: <Widget>[
                  Expanded(
                    child: PriceDataEntry(
                      icon: const icons.Shop(size: 20.0),
                      label: _getShopName(appLocalizations),
                      labelPadding: const EdgeInsetsDirectional.only(
                        bottom: 2.5,
                      ),
                    ),
                  ),
                  PriceDataDiscountedValue(price: price),
                ],
              ),
              Row(
                children: <Widget>[
                  Expanded(
                    child: locationLabel == null
                        ? EMPTY_WIDGET
                        : PriceDataEntry(
                            icon: const icons.Location(size: 19.44),
                            label: locationLabel,
                            labelPadding: const EdgeInsetsDirectional.only(
                              bottom: 2.5,
                            ),
                          ),
                  ),
                  Semantics(
                    container: true,
                    label: MaterialLocalizations.of(context).showMenuTooltip,
                    button: true,
                    onTap: showOptionsMenu,
                    child: ExcludeSemantics(
                      child: SmoothRoundMenuButton(onPressed: showOptionsMenu),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getShopName(AppLocalizations appLocalizations) {
    final Location? location = price.location;
    if (location != null && location.locationType == LocationType.online) {
      final String? websiteUrl = location.websiteUrl?.trim();
      if (websiteUrl != null && websiteUrl.isNotEmpty) {
        final String? host = Uri.tryParse(websiteUrl)?.host;
        if (host != null && host.isNotEmpty) {
          return host;
        }
        return websiteUrl;
      }
    }
    return location?.name ?? appLocalizations.prices_entry_shop_not_found;
  }

  String? _getLocationLabel() {
    final Location? location = price.location;
    final String? city = location?.city?.trim();
    final String? country = location?.country?.trim();
    final List<String> parts = <String>[
      if (city != null && city.isNotEmpty) city,
      if (country != null && country.isNotEmpty) country,
    ];
    return parts.isEmpty ? null : parts.join(', ');
  }
}
