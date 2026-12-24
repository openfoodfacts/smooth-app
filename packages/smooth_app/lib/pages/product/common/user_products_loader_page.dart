import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/navigator/app_navigator.dart';
import 'package:smooth_app/pages/navigator/error_page.dart';
import 'package:smooth_app/pages/product/common/product_query_page_helper.dart';
import 'package:smooth_app/query/paged_user_product_query.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';

/// Opens one of the logged in user's product lists (eg: from a deep link).
///
/// The list is the same as the one opened from the "My contributions" settings.
class UserProductsLoaderPage extends StatefulWidget {
  const UserProductsLoaderPage({
    required this.type,
    @visibleForTesting this.pageLoader,
    super.key,
  });

  final UserSearchType type;

  @visibleForTesting
  final Future<Widget> Function({
    required BuildContext context,
    required String userId,
    required UserSearchType type,
    required String title,
  })?
  pageLoader;

  @override
  State<UserProductsLoaderPage> createState() => _UserProductsLoaderPageState();
}

class _UserProductsLoaderPageState extends State<UserProductsLoaderPage> {
  Future<Widget?>? _page;
  String? _userId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_page == null) {
      _startLoading();
    }
  }

  @override
  void didUpdateWidget(covariant UserProductsLoaderPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.type != widget.type) {
      _page = null;
      _startLoading();
    }
  }

  void _startLoading() {
    final String? userId = OpenFoodAPIConfiguration.globalUser?.userId;
    _userId = userId;
    if (userId == null || userId.isEmpty) {
      _page = null;
      return;
    }
    final UserSearchType type = widget.type;
    _page = _loadPage(userId: userId, type: type);
  }

  Future<Widget?> _loadPage({
    required String userId,
    required UserSearchType type,
  }) async {
    final String title = _getTitle(AppLocalizations.of(context), type);
    final Widget page = await (widget.pageLoader != null
        ? widget.pageLoader!(
            context: context,
            userId: userId,
            type: type,
            title: title,
          )
        : ProductQueryPageHelper.getBestChoiceWidget(
            productQuery: PagedUserProductQuery(
              userId: userId,
              type: type,
              productType: ProductType.food,
            ),
            localDatabase: context.read<LocalDatabase>(),
            name: title,
            context: context,
          ));
    if (!mounted ||
        widget.type != type ||
        OpenFoodAPIConfiguration.globalUser?.userId != userId) {
      return null;
    }
    return page;
  }

  @override
  Widget build(BuildContext context) {
    context.watch<UserManagementProvider>();
    final String? currentUserId = OpenFoodAPIConfiguration.globalUser?.userId;
    if (currentUserId == null ||
        currentUserId.isEmpty ||
        currentUserId != _userId) {
      return ErrorPage(url: AppRoutes.USER_PRODUCTS(widget.type));
    }

    return FutureBuilder<Widget?>(
      future: _page,
      builder: (BuildContext context, AsyncSnapshot<Widget?> snapshot) {
        if (snapshot.hasError) {
          return ErrorPage(url: AppRoutes.USER_PRODUCTS(widget.type));
        }
        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.data == null ||
              OpenFoodAPIConfiguration.globalUser?.userId != _userId) {
            return ErrorPage(url: AppRoutes.USER_PRODUCTS(widget.type));
          }
          return snapshot.data!;
        }

        return const SmoothScaffold(
          body: Center(child: CircularProgressIndicator.adaptive()),
        );
      },
    );
  }

  String _getTitle(AppLocalizations appLocalizations, UserSearchType type) =>
      switch (type) {
        UserSearchType.CONTRIBUTOR =>
          appLocalizations.user_search_contributor_title,
        UserSearchType.INFORMER => appLocalizations.user_search_informer_title,
        UserSearchType.PHOTOGRAPHER =>
          appLocalizations.user_search_photographer_title,
        UserSearchType.TO_BE_COMPLETED =>
          appLocalizations.user_search_to_be_completed_title,
      };
}
