import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dart_ping/dart_ping.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/background/background_task_folksonomy.dart';
import 'package:smooth_app/data_models/fetched_product.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/database/dao_folksonomy.dart';
import 'package:smooth_app/database/dao_product.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/generic_lib/dialogs/smooth_alert_dialog.dart';
import 'package:smooth_app/generic_lib/duration_constants.dart';
import 'package:smooth_app/generic_lib/loading_dialog.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_snackbar.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/user_management/login_page.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/query/search_products_manager.dart';
import 'package:smooth_app/services/smooth_services.dart';

/// Refreshes a product on the BE then on the local database.
class ProductRefresher {
  /// Checks if the user is logged in and opens a "please log in" dialog if not.
  Future<bool> checkIfLoggedIn(
    BuildContext context, {
    required bool isLoggedInMandatory,
  }) async {
    if (!isLoggedInMandatory) {
      return true;
    }
    if (ProductQuery.isLoggedIn()) {
      return true;
    }
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    await showDialog<void>(
      context: context,
      builder: (BuildContext context) => SmoothAlertDialog(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            SvgPicture.asset(
              'assets/onboarding/globe.svg',
              height: MediaQuery.sizeOf(context).height * .5,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Text(
                appLocalizations.account_create_message,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        actionsAxis: Axis.vertical,
        positiveAction: SmoothActionButton(
          text: appLocalizations.join_us,
          onPressed: () async {
            Navigator.of(context).pop(); // remove dialog
            await Navigator.of(context, rootNavigator: true).push<dynamic>(
              MaterialPageRoute<dynamic>(
                builder: (BuildContext context) => const LoginPage(),
              ),
            );
          },
        ),
        negativeAction: SmoothActionButton(
          text: appLocalizations.cancel,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
    );
    return false;
  }

  /// Returns the standard configuration for barcode product query.
  ProductQueryConfiguration getBarcodeQueryConfiguration(
    String barcode,
    OpenFoodFactsLanguage language, {
    IngredientsUnwantedParameter? unwantedIngredients,
  }) => ProductQueryConfiguration(
    barcode,
    fields: ProductQuery.fields,
    language: language,
    country: ProductQuery.getCountry(),
    version: ProductQuery.productQueryVersion,
    productTypeFilter: ProductTypeFilter.all,
    activateKnowledgePanelsSimplified: true,
    unwantedIngredients: unwantedIngredients,
  );

  /// Returns the standard configuration for several barcodes product query.
  ProductSearchQueryConfiguration getBarcodeListQueryConfiguration(
    List<String> barcodes,
    OpenFoodFactsLanguage language, {
    IngredientsUnwantedParameter? unwantedIngredients,
  }) => ProductSearchQueryConfiguration(
    fields: ProductQuery.fields,
    language: language,
    country: ProductQuery.getCountry(),
    parametersList: <Parameter>[
      BarcodeParameter.list(barcodes),
      PageSize(size: barcodes.length),
      ?unwantedIngredients,
    ],
    version: ProductQuery.productQueryVersion,
    activateKnowledgePanelsSimplified: true,
  );

  /// Fetches the products from the server and refreshes the local database.
  ///
  /// Silent version.
  Future<List<String>?> silentFetchAndRefreshList({
    required List<String> barcodes,
    required LocalDatabase localDatabase,
    required ProductType productType,
  }) async => _fetchAndRefreshList(localDatabase, barcodes, productType);

  /// Fetches the product from the server and refreshes the local database.
  ///
  /// With a waiting dialog.
  /// Returns true if successful.
  Future<bool> fetchAndRefresh({
    required String barcode,
    required BuildContext context,
  }) async {
    final LocalDatabase localDatabase = context.read<LocalDatabase>();
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final FetchedProduct? fetchAndRefreshed =
        await LoadingDialog.run<FetchedProduct>(
          future: silentFetchAndRefresh(
            localDatabase: localDatabase,
            barcode: barcode,
          ),
          context: context,
          title: appLocalizations.refreshing_product,
        );
    if (fetchAndRefreshed == null) {
      // the user probably cancelled
      return false;
    }
    if (fetchAndRefreshed.product == null) {
      if (context.mounted) {
        await LoadingDialog.error(
          context: context,
          title: fetchAndRefreshed.getErrorTitle(appLocalizations),
        );
      }
      return false;
    }
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SmoothFloatingSnackbar.positive(
          context: context,
          text: appLocalizations.product_refreshed,
        ),
      );
    }
    return true;
  }

  /// Returns the product type stored locally for that product.
  static Future<ProductType?> getCurrentProductType({
    required LocalDatabase localDatabase,
    required String barcode,
  }) async {
    final Product? localProduct = await DaoProduct(localDatabase).get(barcode);
    return localProduct?.productType;
  }

  /// Fetches the product from the server and refreshes the local database.
  ///
  /// Silent version.
  Future<FetchedProduct> silentFetchAndRefresh({
    required LocalDatabase localDatabase,
    required String barcode,
  }) async {
    // Now we let "food" redirect the queries if needed, as we use
    // ProductTypeFilter.all
    const ProductType productType = ProductType.food;
    final UriProductHelper uriProductHelper = ProductQuery.getUriProductHelper(
      productType: productType,
    );
    try {
      final List<String> unwantedIngredients =
          (await UserPreferences.getUserPreferences())
              .getUnwantedIngredientTags();

      final OpenFoodFactsLanguage language = ProductQuery.getLanguage();
      final ProductResultV3 result = await OpenFoodAPIClient.getProductV3(
        getBarcodeQueryConfiguration(
          barcode,
          language,
          unwantedIngredients: IngredientsUnwantedParameter(
            unwantedIngredients,
          ),
        ),
        uriHelper: uriProductHelper,
        user: ProductQuery.getReadUser(),
      );
      if (result.product != null) {
        await DaoProduct(
          localDatabase,
        ).put(result.product!, language, productType: productType);
        localDatabase.upToDate.setLatestDownloadedProduct(result.product!);

        unawaited(_failSafeFolksonomyRefresh(barcode, localDatabase));

        return FetchedProduct.found(result.product!);
      }
      return const FetchedProduct.internetNotFound();
    } catch (e, stacktrace) {
      Logs.e('Refresh from server error', ex: e, stacktrace: stacktrace);
      try {
        final List<ConnectivityResult> connectivityResult = await Connectivity()
            .checkConnectivity()
            .timeout(SnackBarDuration.long);
        if (connectivityResult.contains(ConnectivityResult.none)) {
          return FetchedProduct.error(
            exceptionString: e.toString(),
            isConnected: false,
          );
        }
        final String host = uriProductHelper.host;
        final PingEvent pingEvent = await Ping(
          host,
          count: 1,
        ).stream.first.timeout(SnackBarDuration.long);
        return FetchedProduct.error(
          exceptionString: e.toString(),
          isConnected: true,
          failedPingedHost: pingEvent is! PingError ? null : host,
        );
      } catch (diagnosticError, diagnosticStacktrace) {
        Logs.e(
          'Product refresh connectivity check failed',
          ex: diagnosticError,
          stacktrace: diagnosticStacktrace,
        );
        return FetchedProduct.error(
          exceptionString: e.toString(),
          isConnected: true,
        );
      }
    }
  }

  /// Gets up-to-date products from the server.
  ///
  /// Returns the list of barcodes for which a product was found
  /// or null if error.
  Future<List<String>?> _fetchAndRefreshList(
    LocalDatabase localDatabase,
    List<String> barcodes,
    ProductType productType,
  ) async {
    try {
      final OpenFoodFactsLanguage language = ProductQuery.getLanguage();

      final List<String> unwantedIngredients =
          (await UserPreferences.getUserPreferences())
              .getUnwantedIngredientTags();

      final SearchResult searchResult =
          await SearchProductsManager.searchProducts(
            ProductQuery.getReadUser(),
            getBarcodeListQueryConfiguration(
              barcodes,
              language,
              unwantedIngredients: IngredientsUnwantedParameter(
                unwantedIngredients,
              ),
            ),
            uriHelper: ProductQuery.getUriProductHelper(
              productType: productType,
            ),
            type: SearchProductsType.live,
          );
      if (searchResult.products == null) {
        return null;
      }
      await DaoProduct(
        localDatabase,
      ).putAll(searchResult.products!, language, productType: productType);
      localDatabase.upToDate.setLatestDownloadedProducts(
        searchResult.products!,
      );

      // TODO(darshanhtailor): Refresh folksonomies for all products once a multi-barcode endpoint is implemented.

      return searchResult.products!
          .where((Product p) => p.barcode != null && p.barcode!.isNotEmpty)
          .map((Product p) => p.barcode!)
          .toList(growable: false);
    } catch (e) {
      Logs.e('Refresh from server error', ex: e);
      return null;
    }
  }

  Future<void> _failSafeFolksonomyRefresh(
    String barcode,
    LocalDatabase localDatabase,
  ) async {
    try {
      await BackgroundTaskFolksonomy.serverRefresh(
        barcode,
        DaoFolksonomy(localDatabase),
        localDatabase,
      );
    } catch (e) {
      return;
    }
  }
}
