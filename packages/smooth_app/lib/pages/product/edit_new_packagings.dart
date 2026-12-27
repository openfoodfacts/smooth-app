import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/background/background_task_details.dart';
import 'package:smooth_app/data_models/up_to_date_mixin.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_card.dart';
import 'package:smooth_app/helpers/analytics_helper.dart';
import 'package:smooth_app/helpers/image_field_extension.dart';
import 'package:smooth_app/helpers/product_cards_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/image_crop_page.dart';
import 'package:smooth_app/pages/input/unfocus_field_when_tap_outside.dart';
import 'package:smooth_app/pages/product/common/product_buttons.dart';
import 'package:smooth_app/pages/product/edit_new_packagings_component.dart';
import 'package:smooth_app/pages/product/edit_new_packagings_helper.dart';
import 'package:smooth_app/pages/product/edit_product_image_viewer.dart';
import 'package:smooth_app/pages/product/may_exit_page_helper.dart';
import 'package:smooth_app/pages/product/simple_input_number_field.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/color_schemes.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';
import 'package:smooth_app/widgets/smooth_switch.dart';
import 'package:smooth_app/widgets/will_pop_scope.dart';

/// Edit display of a product packagings (the new api V3 version).
class EditNewPackagings extends StatefulWidget {
  const EditNewPackagings({
    required this.product,
    required this.isLoggedInMandatory,
  });

  final Product product;
  final bool isLoggedInMandatory;

  @override
  State<EditNewPackagings> createState() => _EditNewPackagingsState();
}

class _EditNewPackagingsState extends State<EditNewPackagings>
    with UpToDateMixin {
  late final NumberFormat _decimalNumberFormat;
  late final NumberFormat _unitNumberFormat;

  late bool? _packagingsComplete;
  bool _imageVisible = false;

  final List<EditNewPackagingsHelper> _helpers = <EditNewPackagingsHelper>[];

  void _openPackagingImage(BuildContext context) {
    final Iterable<OpenFoodFactsLanguage> languages = getProductImageLanguages(
      upToDateProduct,
      ImageField.PACKAGING,
    );

    if (languages.isNotEmpty) {
      setState(() {
        _imageVisible = !_imageVisible;
      });
    } else {
      ImageField.PACKAGING.openDetails(
        context,
        upToDateProduct,
        widget.isLoggedInMandatory,
      );
    }
  }

  void _addPackagingToControllers(
    ProductPackaging packaging, {
    bool initiallyExpanded = false,
  }) {
    _helpers.add(
      EditNewPackagingsHelper.packaging(
        packaging,
        initiallyExpanded,
        decimalNumberFormat: _decimalNumberFormat,
        unitNumberFormat: _unitNumberFormat,
      ),
    );
  }

  void _removePackagingAt(int index) {
    final EditNewPackagingsHelper helper = _helpers.removeAt(index);
    helper.dispose();
  }

  @override
  void initState() {
    super.initState();
    initUpToDate(widget.product, context.read<LocalDatabase>());
    _decimalNumberFormat = SimpleInputNumberField.getNumberFormat(
      decimal: true,
    );
    _unitNumberFormat = SimpleInputNumberField.getNumberFormat(decimal: false);
    if (upToDateProduct.packagings != null) {
      upToDateProduct.packagings!.forEach(_addPackagingToControllers);
    }
    _packagingsComplete = upToDateProduct.packagingsComplete;
  }

  @override
  void dispose() {
    for (final EditNewPackagingsHelper helper in _helpers) {
      helper.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    context.watch<LocalDatabase>();
    refreshUpToDate();
    final List<Widget> children = <Widget>[];
    final bool hasPackagingImages = getProductImageLanguages(
      upToDateProduct,
      ImageField.PACKAGING,
    ).isNotEmpty;
    children.add(
      Padding(
        padding: const EdgeInsetsDirectional.all(SMALL_SPACE),
        child: ImageField.PACKAGING.getPhotoButton(
          context,
          upToDateProduct,
          widget.isLoggedInMandatory,
        ),
      ),
    );
    for (int index = 0; index < _helpers.length; index++) {
      // needed for deleteCallback (if not final, will take unreachable value)
      final int deleteIndex = index;
      children.add(
        SmoothCard(
          color: _getSmoothCardColorAlternate(context, index),
          padding: EdgeInsetsDirectional.zero,
          child: EditNewPackagingsComponent(
            title: _helpers[index].getSubTitle(),
            deleteCallback: () =>
                setState(() => _removePackagingAt(deleteIndex)),
            helper: _helpers[index],
            categories: upToDateProduct.categories,
            productType: upToDateProduct.productType,
          ),
        ),
      );
    }
    children.add(
      SmoothCard(
        color: _getSmoothCardColor(context),
        padding: EdgeInsetsDirectional.zero,
        child: InkWell(
          borderRadius: ROUNDED_BORDER_RADIUS,
          onTap: () => setState(() {
            if (_packagingsComplete == null) {
              _packagingsComplete = true;
            } else {
              _packagingsComplete = !_packagingsComplete!;
            }
          }),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(5.0),
            child: ListTile(
              title: Text(appLocalizations.edit_packagings_completed),
              // Same toggle as in the preferences (the default checkbox was
              // hardly visible in dark mode).
              trailing: IgnorePointer(
                child: SmoothSwitch(
                  value: _packagingsComplete == true,
                  onChanged: (_) {},
                  size: const Size(38.0, 24.0),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    children.add(
      Padding(
        padding: const EdgeInsetsDirectional.only(
          top: VERY_LARGE_SPACE,
          start: SMALL_SPACE,
          end: SMALL_SPACE,
        ),
        child: addPanelButton(
          appLocalizations.edit_packagings_element_add,
          leadingIcon: const Icon(Icons.add),
          onPressed: () => setState(
            () => _addPackagingToControllers(
              ProductPackaging(),
              initiallyExpanded: true,
            ),
          ),
        ),
      ),
    );
    children.add(
      Padding(
        padding: const EdgeInsetsDirectional.only(
          bottom: VERY_LARGE_SPACE,
          start: SMALL_SPACE,
          end: SMALL_SPACE,
        ),
        child: addPanelButton(
          appLocalizations.add_packaging_photo_button_label,
          onPressed: () async => confirmAndUploadNewPicture(
            context,
            imageField: ImageField.OTHER,
            barcode: barcode,
            productType: upToDateProduct.productType,
            language: ProductQuery.getLanguage(),
            isLoggedInMandatory: widget.isLoggedInMandatory,
          ),
          leadingIcon: const Icon(Icons.add_a_photo),
        ),
      ),
    );

    return WillPopScope2(
      onWillPop: () async => (await _mayExitPage(saving: false), null),
      child: Provider<Product>.value(
        value: upToDateProduct,
        child: UnfocusFieldWhenTapOutside(
          child: SmoothScaffold(
            fixKeyboard: true,
            appBar: buildEditProductAppBar(
              context: context,
              title: appLocalizations.edit_packagings_title,
              product: upToDateProduct,
              actions: <Widget>[
                if (!_imageVisible)
                  IconButton(
                    icon: hasPackagingImages
                        ? const icons.Picture.open()
                        : const Icon(Icons.add_a_photo),
                    tooltip: ImageField.PACKAGING.getProductImageButtonText(
                      appLocalizations,
                    ),
                    onPressed: () => _openPackagingImage(context),
                  ),
              ],
            ),
            body: Column(
              children: <Widget>[
                EditProductImageViewer(
                  imageField: ImageField.PACKAGING,
                  language: upToDateProduct.lang,
                  visible: _imageVisible,
                  onClose: () => setState(() => _imageVisible = false),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.only(top: LARGE_SPACE),
                    children: children,
                  ),
                ),
              ],
            ),
            bottomNavigationBar: ProductBottomButtonsBar(
              onSave: () async => _exitPage(await _mayExitPage(saving: true)),
              onCancel: () async =>
                  _exitPage(await _mayExitPage(saving: false)),
            ),
          ),
        ),
      ),
    );
  }

  /// Exits the page if the [flag] is `true`.
  void _exitPage(bool flag) {
    if (flag) {
      Navigator.of(context).pop();
    }
  }

  List<ProductPackaging> _getPackagingsFromControllers() {
    final List<ProductPackaging> result = <ProductPackaging>[];
    for (final EditNewPackagingsHelper helper in _helpers) {
      result.add(helper.getPackaging());
    }
    return result;
  }

  bool _isPackagingDifferent(
    ProductPackaging p1,
    ProductPackaging p2,
  ) =>
      p1.shape?.lcName != p2.shape?.lcName ||
      p1.material?.lcName != p2.material?.lcName ||
      p1.recycling?.lcName != p2.recycling?.lcName ||
      p1.quantityPerUnit != p2.quantityPerUnit ||
      p1.weightMeasured != p2.weightMeasured ||
      p1.numberOfUnits != p2.numberOfUnits;

  bool _hasPackagingsChanged(List<ProductPackaging> packagings) {
    if (upToDateProduct.packagings == null) {
      return packagings.isNotEmpty;
    }
    if (upToDateProduct.packagings!.length != packagings.length) {
      return true;
    }
    for (int i = 0; i < packagings.length; i++) {
      if (_isPackagingDifferent(
        packagings[i],
        upToDateProduct.packagings![i],
      )) {
        return true;
      }
    }
    return false;
  }

  /// Returns `true` if we should really exit the page.
  ///
  /// Parameter [saving] tells about the context: are we leaving the page,
  /// or have we clicked on the "save" button?
  Future<bool> _mayExitPage({required bool saving}) async {
    final Product changedProduct = Product(barcode: barcode);
    bool changed = false;

    final List<ProductPackaging> packagings = _getPackagingsFromControllers();
    if (_hasPackagingsChanged(packagings)) {
      changed = true;
      changedProduct.packagings = packagings;
    }

    if (_packagingsComplete != upToDateProduct.packagingsComplete) {
      changed = true;
      changedProduct.packagingsComplete = _packagingsComplete;
    }

    if (!changed) {
      return true;
    }

    if (!saving) {
      final bool? pleaseSave = await MayExitPageHelper()
          .openSaveBeforeLeavingDialog(context);
      if (pleaseSave == null) {
        return false;
      }
      if (pleaseSave == false) {
        return true;
      }
      if (!mounted) {
        return false;
      }
    }

    AnalyticsHelper.trackProductEdit(
      AnalyticsEditEvents.packagingComponents,
      upToDateProduct,
      true,
    );

    await BackgroundTaskDetails.addTask(
      changedProduct,
      context: context,
      stamp: BackgroundTaskDetailsStamp.structuredPackaging,
      productType: upToDateProduct.productType,
    );
    return true;
  }
}

Color _getSmoothCardColor(BuildContext context) {
  final SmoothColorsThemeExtension colors = context
      .extension<SmoothColorsThemeExtension>();
  return Theme.of(context).brightness == Brightness.light
      ? colors.greyUltraLight
      : colors.greyUltraDark;
}

Color _getSmoothCardColorAlternate(BuildContext context, int index) {
  final bool lightTheme = Theme.of(context).brightness == Brightness.light;
  final SmoothColorsThemeExtension colors = context
      .extension<SmoothColorsThemeExtension>();
  Color cardColor = Colors.white;
  if (lightTheme) {
    if (index.isOdd) {
      cardColor = colors.greyUltraLight;
    } else {
      cardColor = colors.greySemiLight;
    }
  } else {
    if (index.isOdd) {
      cardColor = colors.greyUltraDark;
    } else {
      cardColor = darkColorScheme.surface;
    }
  }

  return cardColor;
}
