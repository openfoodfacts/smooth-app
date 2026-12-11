import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/background/background_task_barcode.dart';
import 'package:smooth_app/background/background_task_product_change.dart';
import 'package:smooth_app/background/background_task_queue.dart';
import 'package:smooth_app/background/non_retryable_background_task_exception.dart';
import 'package:smooth_app/background/operation_type.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/l10n/app_localizations.dart';

/// Stamps we can put on [BackgroundTaskDetails].
///
/// With that stamp, we can de-duplicate similar tasks.
enum BackgroundTaskDetailsStamp {
  productType('product_type'),
  basicDetails('basic_details'),
  otherDetails('other_details'),
  ocrIngredients('ocr_ingredients'),
  ocrPackaging('ocr_packaging'),
  structuredPackaging('structured_packaging'),
  nutrition('nutrition_facts'),
  stores('stores'),
  origins('origins'),
  embCodes('emb_codes'),
  labels('labels'),
  categories('categories'),
  traces('traces'),
  countries('countries');

  const BackgroundTaskDetailsStamp(this.tag);

  final String tag;
}

/// Background task that changes product details (data, but no image upload).
class BackgroundTaskDetails extends BackgroundTaskBarcode
    implements BackgroundTaskProductChange {
  BackgroundTaskDetails._({
    required super.processName,
    required super.uniqueId,
    required super.barcode,
    required super.productType,
    required super.stamp,
    required this.inputMap,
  });

  BackgroundTaskDetails.fromJson(super.json)
    : inputMap = json[_jsonTagInputMap] as String,
      super.fromJson();

  static const String _jsonTagInputMap = 'inputMap';

  static const OperationType _operationType = OperationType.details;

  /// Serialized product.
  final String inputMap;

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = super.toJson();
    result[_jsonTagInputMap] = inputMap;
    return result;
  }

  @override
  Future<void> preExecute(LocalDatabase localDatabase) async =>
      localDatabase.upToDate.addChange(uniqueId, getProductChange());

  /// Adds the background task about changing a product.
  ///
  /// The typical use-case is that the user changes a product live. That's where
  /// [context] is not null.
  /// Another rarer case is when we change a product in stealth mode. That's
  /// where [localDatabase] is not null.
  /// At least one of [context] and [localDatabase] must be not null.
  static Future<void> addTask(
    Product minimalistProduct, {
    required BuildContext? context,
    required BackgroundTaskDetailsStamp stamp,
    required ProductType? productType,
    LocalDatabase? localDatabase,
    bool showSnackBar = true,
  }) async {
    if (BackgroundTaskBarcode.isBarcodeToBeIgnored(
      minimalistProduct.barcode,
      context,
    )) {
      return;
    }
    assert(context != null || localDatabase != null);
    localDatabase ??= context!.read<LocalDatabase>();
    final String uniqueId = await _operationType.getNewKey(
      localDatabase,
      barcode: minimalistProduct.barcode,
    );
    final BackgroundTaskBarcode task = _getNewTask(
      minimalistProduct,
      uniqueId,
      stamp,
      productType ?? ProductType.food,
    );
    if (context != null && context.mounted) {
      return task.addToManager(
        localDatabase,
        context: context,
        showSnackBar: showSnackBar,
        queue: BackgroundTaskQueue.fast,
      );
    }
    return task.addToManager(
      localDatabase,
      context: null,
      showSnackBar: false,
      queue: BackgroundTaskQueue.fast,
    );
  }

  @override
  (String, AlignmentGeometry)? getFloatingMessage(
    AppLocalizations appLocalizations,
  ) => null;

  /// Returns a new background task about changing a product.
  static BackgroundTaskDetails _getNewTask(
    Product minimalistProduct,
    String uniqueId,
    BackgroundTaskDetailsStamp stamp,
    ProductType productType,
  ) => BackgroundTaskDetails._(
    uniqueId: uniqueId,
    processName: _operationType.processName,
    barcode: minimalistProduct.barcode!,
    productType: productType,
    inputMap: jsonEncode(minimalistProduct.toJson()),
    stamp: getStamp(minimalistProduct.barcode!, stamp.tag),
  );

  static String getStamp(String barcode, String stamp) =>
      '$barcode;detail;$stamp';

  @override
  Product getProductChange() {
    final Product result = Product.fromJson(
      json.decode(inputMap) as Map<String, dynamic>,
    );
    return result;
  }

  static const String _invalidUserError = 'invalid_user_id_and_password';

  /// Uploads the product changes.
  @override
  Future<void> upload(LocalDatabase localDatabase) async {
    final UriProductHelper uriProductHelper = await getUriProductHelper(
      localDatabase,
    );
    final Product product = getProductChange();
    if (product.packagings != null ||
        product.packagingsComplete != null ||
        product.nutrition != null) {
      // For the moment, some fields can only be saved in V3,
      // and V3 can only save those fields.
      final ProductResultV3 result =
          await OpenFoodAPIClient.temporarySaveProductV3(
            getUser(),
            product.barcode!,
            packagings: product.packagings,
            packagingsComplete: product.packagingsComplete,
            nutritionInputSets: NutritionHelper().getInputSets(product),
            servingSize: product.servingSize,
            language: getLanguage(),
            country: getCountry(),
            uriHelper: uriProductHelper,
          );
      if (result.status != ProductResultV3.statusSuccess &&
          result.status != ProductResultV3.statusWarning) {
        bool isInvalidUser = false;
        if (result.errors != null) {
          for (final ProductResultFieldAnswer answer in result.errors!) {
            if (answer.message?.id == _invalidUserError) {
              isInvalidUser = true;
            }
          }
        }
        throw Exception(
          'Could not save product - API V3'
          ' - '
          'status=${result.status} - errors=${result.errors} ${isInvalidUser ? _getIncompleteUserData() : ''}',
        );
      }
      return;
    }
    final Status status = await OpenFoodAPIClient.saveProduct(
      getUser(),
      product,
      language: getLanguage(),
      country: getCountry(),
      uriHelper: uriProductHelper,
    );
    if (status.status != 1) {
      bool isInvalidUser = false;
      if (status.error != null) {
        if (status.error!.contains(_invalidUserError)) {
          isInvalidUser = true;
        }
      }
      final String message =
          'Could not save product - API V2'
          ' - status=${status.status}'
          ' - errors=${status.error}'
          ' - status_verbose=${status.statusVerbose}'
          ' ${isInvalidUser ? _getIncompleteUserData() : ''}';
      if (status.isInvalidCode()) {
        throw NonRetryableBackgroundTaskException(message);
      }
      throw Exception(message);
    }
  }

  /// Nutrition tasks carry only the delta, so none is obsolete.
  @override
  bool isDeduplicable() =>
      stamp != getStamp(barcode, BackgroundTaskDetailsStamp.nutrition.tag);

  String _getIncompleteUserData() {
    final User user = getUser();
    return ' [user:${user.userId} (passwordEmpty:${user.password.isEmpty})] ';
  }
}
