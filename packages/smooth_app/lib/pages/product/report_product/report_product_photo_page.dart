import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/cards/product_cards/smooth_product_image.dart';
import 'package:smooth_app/data_models/login_result.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/generic_lib/bottom_sheets/smooth_bottom_sheet.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/loading_dialog.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_card.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_snackbar.dart';
import 'package:smooth_app/helpers/image_field_extension.dart';
import 'package:smooth_app/helpers/nutripatrol_report_helper.dart';
import 'package:smooth_app/helpers/product_cards_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/widgets/v2/smooth_buttons_bar.dart';
import 'package:smooth_app/widgets/v2/smooth_leading_button.dart';
import 'package:smooth_app/widgets/v2/smooth_scaffold2.dart';
import 'package:smooth_app/widgets/v2/smooth_topbar2.dart';

/// Page where the user reports a photo of a product to the moderators.
class ReportProductPhotoPage extends StatefulWidget {
  const ReportProductPhotoPage({
    required this.product,
    required this.imageField,
    required this.language,
    this.reportHelper,
    super.key,
  });

  /// The photo must be on the server: the moderators need its url.
  final Product product;
  final ImageField imageField;
  final OpenFoodFactsLanguage language;

  /// For tests only.
  final NutriPatrolReportHelper? reportHelper;

  @override
  State<ReportProductPhotoPage> createState() => _ReportProductPhotoPageState();
}

class _ReportProductPhotoPageState extends State<ReportProductPhotoPage> {
  final TextEditingController _commentController = TextEditingController();
  NutriPatrolPhotoReason? _reason;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);

    return SmoothScaffold2(
      topBar: SmoothTopBar2(
        title: appLocalizations.report_product_photo_title,
        productType: widget.product.productType,
        leadingAction: SmoothLeadingAction.close,
      ),
      bottomBar: SmoothButtonsBar2(
        positiveButton: SmoothActionButton2(
          text: appLocalizations.report_product_send,
          onPressed: _send,
        ),
        negativeButton: SmoothActionButton2(
          text: appLocalizations.cancel,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      children: <Widget>[
        _ReportSection(
          title: appLocalizations.report_product_header_title,
          icon: const icons.Camera.filled(),
          child: Row(
            children: <Widget>[
              ProductPicture.fromProduct(
                product: widget.product,
                imageField: widget.imageField,
                language: widget.language,
                size: const Size.square(90.0),
              ),
              const SizedBox(width: MEDIUM_SPACE),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      widget.imageField.getImagePageTitle(appLocalizations),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: SMALL_SPACE),
                    Text(getProductName(widget.product, appLocalizations)),
                  ],
                ),
              ),
            ],
          ),
        ),
        _ReportSection(
          title: appLocalizations.report_product_reason_title,
          icon: const icons.Flag(),
          contentPadding: EdgeInsetsDirectional.zero,
          child: RadioGroup<NutriPatrolPhotoReason>(
            groupValue: _reason,
            onChanged: (NutriPatrolPhotoReason? value) =>
                setState(() => _reason = value),
            child: Column(
              children: <Widget>[
                for (final NutriPatrolPhotoReason reason
                    in NutriPatrolPhotoReason.values)
                  RadioListTile<NutriPatrolPhotoReason>(
                    value: reason,
                    title: Text(_getLabel(reason, appLocalizations)),
                  ),
              ],
            ),
          ),
        ),
        _ReportSection(
          title: appLocalizations.report_product_comment_title,
          icon: const icons.Edit(),
          child: TextField(
            controller: _commentController,
            minLines: 4,
            maxLines: null,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: appLocalizations.report_product_comment_hint,
            ),
          ),
        ),
      ],
    );
  }

  String _getLabel(
    NutriPatrolPhotoReason reason,
    AppLocalizations appLocalizations,
  ) => switch (reason) {
    NutriPatrolPhotoReason.wrongProduct =>
      appLocalizations.report_product_reasons_photo_dont_match_product,
    NutriPatrolPhotoReason.inappropriate =>
      appLocalizations.report_product_reasons_photo_inappropriate,
    NutriPatrolPhotoReason.other =>
      appLocalizations.report_product_reasons_photo_other,
  };

  Future<void> _send() async {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final NutriPatrolPhotoReason? reason = _reason;
    if (reason == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SmoothFloatingSnackbar.error(
          context: context,
          text: appLocalizations.report_product_reason_title,
        ),
      );
      return;
    }
    final NutriPatrolReportHelper helper =
        widget.reportHelper ??
        NutriPatrolReportHelper(
          uriHelper: ProductQuery.getUriProductHelper(
            productType: ProductType.food,
          ),
        );
    // Read now: the user may leave the page while the report is being sent.
    final UserManagementProvider userManagementProvider = context
        .read<UserManagementProvider>();
    final UserPreferences userPreferences = context.read<UserPreferences>();
    final User user = ProductQuery.getWriteUser();

    final NutriPatrolReportStatus? status =
        await LoadingDialog.run<NutriPatrolReportStatus>(
          context: context,
          title: appLocalizations.report_product_sending,
          future: helper.reportPhoto(
            product: widget.product,
            imageField: widget.imageField,
            language: widget.language,
            imageUrl: getProductImageData(
              widget.product,
              widget.imageField,
              widget.language,
            ).imageUrl!,
            reason: reason,
            comment: _commentController.text,
            user: user,
            refreshUser: () =>
                _refreshUser(user, userManagementProvider, userPreferences),
          ),
        );
    if (!mounted) {
      return;
    }
    if (status == null) {
      // The user stopped the loading dialog, but not the request.
      ScaffoldMessenger.of(context).showSnackBar(
        SmoothFloatingSnackbar(
          content: Text(appLocalizations.report_product_stopped),
        ),
      );
      return;
    }

    if (status == NutriPatrolReportStatus.success) {
      await _showSuccess(appLocalizations);
      if (mounted) {
        Navigator.of(context).pop();
      }
      return;
    }

    await LoadingDialog.error(
      context: context,
      title: switch (status) {
        NutriPatrolReportStatus.alreadyReported =>
          appLocalizations.report_product_error_already_reported,
        NutriPatrolReportStatus.notLoggedIn =>
          appLocalizations.report_product_error_not_logged_in,
        _ => appLocalizations.report_product_error,
      },
    );
  }

  /// Signs in again with the saved credentials, to get a new session cookie.
  ///
  /// Doesn't use the context, as the page may be closed.
  static Future<User?> _refreshUser(
    User user,
    UserManagementProvider provider,
    UserPreferences userPreferences,
  ) async {
    // The user may sign out, or change accounts, before or during the sign-in.
    bool isStillSignedIn() =>
        OpenFoodAPIConfiguration.globalUser?.userId == user.userId;

    if (!isStillSignedIn()) {
      return null;
    }
    final LoginResult result = await LoginResult.getLoginResult(
      User(userId: user.userId, password: user.password),
      userPreferences,
    );
    if (result.type != LoginResultType.successful || !isStillSignedIn()) {
      return null;
    }
    await provider.putUser(result.user!);
    return result.user;
  }

  Future<void> _showSuccess(AppLocalizations appLocalizations) =>
      showSmoothModalSheet<void>(
        context: context,
        builder: (BuildContext context) => SmoothModalSheet(
          title: appLocalizations.report_product_success_title,
          prefixIndicator: true,
          body: SafeArea(
            top: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  appLocalizations.report_product_success_thanks,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: SMALL_SPACE),
                Text(appLocalizations.report_product_success_secondary),
              ],
            ),
          ),
        ),
      );
}

class _ReportSection extends StatelessWidget {
  const _ReportSection({
    required this.title,
    required this.icon,
    required this.child,
    this.contentPadding,
  });

  final String title;
  final Widget icon;
  final Widget child;
  final EdgeInsetsGeometry? contentPadding;

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: const EdgeInsetsDirectional.only(
      start: MEDIUM_SPACE,
      end: MEDIUM_SPACE,
      top: MEDIUM_SPACE,
    ),
    sliver: SliverToBoxAdapter(
      child: SmoothCardWithRoundedHeader(
        title: title,
        leading: icon,
        contentPadding:
            contentPadding ??
            const EdgeInsetsDirectional.symmetric(
              horizontal: LARGE_SPACE,
              vertical: MEDIUM_SPACE,
            ),
        child: child,
      ),
    ),
  );
}
