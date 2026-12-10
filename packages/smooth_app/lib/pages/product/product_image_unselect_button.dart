import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/background/background_task_unselect.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/generic_lib/bottom_sheets/smooth_bottom_sheet.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/product/common/product_refresher.dart';
import 'package:smooth_app/pages/product/product_image_button.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/smooth_theme_colors.dart';

/// Product Image Button unselecting the current image.
class ProductImageUnselectButton extends ProductImageButton {
  const ProductImageUnselectButton({
    required super.product,
    required super.imageField,
    required super.language,
    required super.isLoggedInMandatory,
    required this.productType,
    super.borderWidth,
  });

  final ProductType? productType;

  @override
  Widget getIcon() => const icons.Unselect();

  @override
  String getLabel(AppLocalizations appLocalizations) =>
      appLocalizations.edit_photo_unselect_button_label;

  @override
  Future<void> action(BuildContext context) async {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);

    if (!await ProductRefresher().checkIfLoggedIn(
      context,
      isLoggedInMandatory: isLoggedInMandatory,
    )) {
      return;
    }

    if (!context.mounted) {
      return;
    }
    final SmoothColorsThemeExtension extension = context
        .extension<SmoothColorsThemeExtension>();
    final bool? confirmed = await showSmoothAlertModalSheet<bool>(
      context: context,
      title: appLocalizations.edit_photo_unselect_button_label,
      // Full width, even when the message is short.
      message: SizedBox(
        width: double.infinity,
        child: Text(appLocalizations.are_you_sure),
      ),
      type: SmoothModalSheetType.error,
      actionLabels: <String>[
        appLocalizations.confirm_keep_photo,
        appLocalizations.edit_photo_unselect_button_label,
      ],
      actionIcons: <Widget>[
        Icon(Icons.check_circle_rounded, color: extension.success),
        Icon(Icons.cancel_rounded, color: extension.error),
      ],
      actionValues: <bool>[false, true],
    );
    if (confirmed != true) {
      return;
    }
    if (!context.mounted) {
      return;
    }
    final LocalDatabase localDatabase = context.read<LocalDatabase>();
    await BackgroundTaskUnselect.addTask(
      barcode,
      imageField: imageField,
      context: context,
      language: language,
      productType: productType,
    );
    localDatabase.notifyListeners();
    if (!context.mounted) {
      return;
    }
    Navigator.of(context).pop();
  }
}
