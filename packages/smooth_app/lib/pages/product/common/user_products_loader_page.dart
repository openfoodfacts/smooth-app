import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/product/common/product_query_page_helper.dart';
import 'package:smooth_app/query/paged_user_product_query.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';

/// Opens one of the logged in user's product lists (eg: from a deep link).
///
/// The list is the same as the one opened from the "My contributions" settings.
class UserProductsLoaderPage extends StatefulWidget {
  const UserProductsLoaderPage({required this.type, super.key});

  final UserSearchType type;

  @override
  State<UserProductsLoaderPage> createState() => _UserProductsLoaderPageState();
}

class _UserProductsLoaderPageState extends State<UserProductsLoaderPage> {
  Future<Widget>? _page;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _page ??= ProductQueryPageHelper.getBestChoiceWidget(
      productQuery: PagedUserProductQuery(
        userId: ProductQuery.getWriteUser().userId,
        type: widget.type,
        productType: ProductType.food,
      ),
      localDatabase: context.read<LocalDatabase>(),
      name: _getTitle(AppLocalizations.of(context)),
      context: context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _page,
      builder: (BuildContext context, AsyncSnapshot<Widget> snapshot) {
        if (snapshot.hasData) {
          return snapshot.data!;
        }

        return const SmoothScaffold(
          body: Center(child: CircularProgressIndicator.adaptive()),
        );
      },
    );
  }

  String _getTitle(AppLocalizations appLocalizations) => switch (widget.type) {
        UserSearchType.CONTRIBUTOR =>
          appLocalizations.user_search_contributor_title,
        UserSearchType.INFORMER => appLocalizations.user_search_informer_title,
        UserSearchType.PHOTOGRAPHER =>
          appLocalizations.user_search_photographer_title,
        UserSearchType.TO_BE_COMPLETED =>
          appLocalizations.user_search_to_be_completed_title,
      };
}
