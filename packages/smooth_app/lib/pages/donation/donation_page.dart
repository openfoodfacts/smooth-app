import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/data_models/news_feed/newsfeed_provider.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/generic_lib/buttons/smooth_large_button_with_icon.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_card.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_snackbar.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_text_form_field.dart';
import 'package:smooth_app/helpers/analytics_helper.dart';
import 'package:smooth_app/helpers/haptic_feedback_helper.dart';
import 'package:smooth_app/helpers/launch_url_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/donation/donation_ladder_outline.dart';
import 'package:smooth_app/pages/donation/donation_offer.dart';
import 'package:smooth_app/pages/donation/donation_tier_row.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/v2/smooth_leading_button.dart';
import 'package:smooth_app/widgets/v2/smooth_scaffold2.dart';
import 'package:smooth_app/widgets/v2/smooth_topbar2.dart';

/// Explains what a donation pays for and hands off to the donation form with
/// the amount, interval and currency preselected.
class DonationPage extends StatefulWidget {
  const DonationPage({this.source});

  static const Key whereItGoesKey = Key('donation_where_it_goes');

  final DonationSource? source;

  @override
  State<DonationPage> createState() => _DonationPageState();
}

class _DonationPageState extends State<DonationPage> {
  final TextEditingController _customAmountController = TextEditingController();

  /// Read once: a feed arriving mid-visit would move the ladder under the
  /// donor's current selection.
  late final DonationOffer _offer;
  late final DonationTestArm _arm;

  int? _selectedAmount;
  num? _customAmount;

  @override
  void initState() {
    super.initState();

    final AppNewsState? news = context.read<AppNewsProvider?>()?.state;
    final UserPreferences userPreferences = context.read<UserPreferences>();
    final String? userCurrency =
        userPreferences.userCurrencyCode ??
        ProductQuery.getCountry().currency?.name;
    _offer = DonationOffer.fromNews(
      news is AppNewsStateLoaded ? news.content.donation : null,
      userCurrencyCode: userCurrency,
    );

    _arm = _offer.arm(userPreferences.getDonationTestBucket());

    AnalyticsHelper.trackEvent(
      AnalyticsEvent.donationPageOpened,
      eventValue: widget.source?.analyticsValue,
      action: _arm.action(widget.source),
    );
  }

  @override
  void dispose() {
    _customAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final SmoothColorsThemeExtension extension = context
        .extension<SmoothColorsThemeExtension>();
    final int ladderAmount = _selectedAmount ?? _offer.defaultAmount;
    final num amount = _customAmount ?? ladderAmount;

    return SmoothScaffold2(
      backgroundColor: context.lightTheme() ? extension.primaryLight : null,
      topBar: SmoothTopBar2(
        leadingAction: SmoothLeadingAction.back,
        title: appLocalizations.preferences_support_title,
        productType: null,
      ),
      children: <Widget>[
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsetsDirectional.all(MEDIUM_SPACE),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: LARGE_SPACE,
              children: <Widget>[
                Text(
                  appLocalizations.donation_page_headline,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                _WhereItGoes(labels: _offer.whereItGoes),
                _TierList(
                  offer: _offer,
                  ladderAmount: ladderAmount,
                  selectedAmount: amount,
                  customAmountActive: _customAmount != null,
                  customAmountController: _customAmountController,
                  onSelected: _select,
                  onCustomAmount: _setCustomAmount,
                ),
                _Ctas(
                  offer: _offer,
                  amount: amount,
                  source: widget.source,
                  arm: _arm,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _select(int amount) {
    _customAmountController.clear();
    setState(() {
      _selectedAmount = amount;
      _customAmount = null;
    });
  }

  void _setCustomAmount(num? amount) {
    setState(() => _customAmount = amount);
  }
}

class _Block extends StatelessWidget {
  const _Block({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: SMALL_SPACE,
      children: <Widget>[
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        SmoothCard(
          margin: EdgeInsetsDirectional.zero,
          padding: const EdgeInsetsDirectional.all(MEDIUM_SPACE),
          child: child,
        ),
      ],
    );
  }
}

class _WhereItGoes extends StatelessWidget {
  const _WhereItGoes({required this.labels});

  static const List<Widget> _icons = <Widget>[
    icons.Gears(),
    icons.Programming(),
    icons.Toolbox(),
  ];

  /// Empty unless the feed names the categories itself.
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final SmoothColorsThemeExtension extension = context
        .extension<SmoothColorsThemeExtension>();
    final Color iconColor = context.lightTheme()
        ? extension.primarySemiDark
        : Colors.white;
    final List<String> lines = labels.isEmpty
        ? <String>[
            appLocalizations.donation_where_it_goes_servers,
            appLocalizations.donation_where_it_goes_engineer,
            appLocalizations.donation_where_it_goes_services,
          ]
        : labels;

    return _Block(
      title: appLocalizations.donation_where_it_goes_title,
      child: IconTheme.merge(
        data: IconThemeData(color: iconColor, size: 21.0),
        child: Column(
          key: DonationPage.whereItGoesKey,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: MEDIUM_SPACE,
          children: <Widget>[
            for (int i = 0; i < lines.length; i++)
              _WhereItGoesRow(icon: _icons[i % _icons.length], label: lines[i]),
          ],
        ),
      ),
    );
  }
}

class _WhereItGoesRow extends StatelessWidget {
  const _WhereItGoesRow({required this.icon, required this.label});

  final Widget icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: MEDIUM_SPACE,
      children: <Widget>[
        icon,
        Expanded(child: Text(label)),
      ],
    );
  }
}

class _TierList extends StatelessWidget {
  const _TierList({
    required this.offer,
    required this.ladderAmount,
    required this.selectedAmount,
    required this.customAmountActive,
    required this.customAmountController,
    required this.onSelected,
    required this.onCustomAmount,
  });

  final DonationOffer offer;

  /// Always one of [DonationOffer.amounts], where [selectedAmount] can also be
  /// whatever was typed into the custom field.
  final int ladderAmount;
  final num selectedAmount;
  final bool customAmountActive;
  final TextEditingController customAmountController;
  final ValueChanged<int> onSelected;
  final ValueChanged<num?> onCustomAmount;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final NumberFormat amountFormat = offer.amountFormat(
      appLocalizations.localeName,
    );
    final NumberFormat numberFormat = offer.numberFormat(
      appLocalizations.localeName,
    );
    final List<DonationTier> tiers = offer.tiers;

    return _Block(
      title: appLocalizations.donation_tiers_title,
      child: Column(
        spacing: SMALL_SPACE,
        children: <Widget>[
          if (tiers.length > 1)
            Slider(
              value: tiers
                  .indexWhere(
                    (DonationTier tier) => tier.amount == ladderAmount,
                  )
                  .toDouble(),
              max: (tiers.length - 1).toDouble(),
              divisions: tiers.length - 1,
              label: amountFormat.format(ladderAmount),
              semanticFormatterCallback: (double value) =>
                  amountFormat.format(tiers[value.round()].amount),
              onChanged: (double value) {
                final int amount = tiers[value.round()].amount;
                if (amount != ladderAmount) {
                  SmoothHapticFeedback.click();
                  onSelected(amount);
                }
              },
            ),
          for (final DonationTier tier in tiers)
            DonationTierRow(
              selected: tier.amount == selectedAmount,
              amount: appLocalizations.donation_tier_amount_monthly(
                amountFormat.format(tier.amount),
              ),
              scans: appLocalizations.donation_tier_scans(
                numberFormat.format(tier.scans),
              ),
              onTap: () => onSelected(tier.amount),
            ),
          _CustomAmountField(
            active: customAmountActive,
            controller: customAmountController,
            currencySymbol: amountFormat.currencySymbol,
            numberFormat: numberFormat,
            onCustomAmount: onCustomAmount,
          ),
        ],
      ),
    );
  }
}

/// A nested [Theme] rather than a new parameter on a field with 50 other call
/// sites: its `filled: true` picks up the primary-button fill, and its unset
/// state borders would draw a second ring inside [DonationLadderOutline].
class _CustomAmountField extends StatelessWidget {
  const _CustomAmountField({
    required this.active,
    required this.controller,
    required this.currencySymbol,
    required this.numberFormat,
    required this.onCustomAmount,
  });

  final bool active;
  final TextEditingController controller;
  final String currencySymbol;
  final NumberFormat numberFormat;
  final ValueChanged<num?> onCustomAmount;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    const InputBorder blank = OutlineInputBorder(
      borderRadius: ROUNDED_BORDER_RADIUS,
      borderSide: BorderSide(color: Colors.transparent, width: 5.0),
    );

    return DonationLadderOutline(
      active: active,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          IntrinsicWidth(
            child: Theme(
              data: theme.copyWith(
                inputDecorationTheme: theme.inputDecorationTheme.copyWith(
                  fillColor: Colors.transparent,
                  focusedBorder: blank,
                  errorBorder: blank,
                  focusedErrorBorder: blank,
                ),
              ),
              child: SmoothTextFormField(
                type: TextFieldTypes.PLAIN_TEXT,
                controller: controller,
                hintText: appLocalizations.donation_custom_amount_hint,
                textInputType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                maxLines: 1,
                borderRadius: ROUNDED_BORDER_RADIUS,
                validator: (String? value) =>
                    value == null ||
                        value.isEmpty ||
                        _amountOf(numberFormat, value) != null
                    ? null
                    : appLocalizations.donation_custom_amount_error,
                onChanged: (String? value) =>
                    onCustomAmount(_amountOf(numberFormat, value ?? '')),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: LARGE_SPACE,
              vertical: SMALL_SPACE,
            ),
            child: Text(
              appLocalizations.donation_tier_amount_monthly(currencySymbol),
            ),
          ),
        ],
      ),
    );
  }

  /// Point, comma, and the decimal separator of Arabic scripts.
  static final RegExp _separator = RegExp(r'[.,\u066B]');

  /// Digits of any script, and cents after any separator. Not three decimals:
  /// `1,000` is a thousand for some donors and one for others. And not too many
  /// digits, because a [double] would round the cents of a huge amount.
  static final RegExp _supportedAmount = RegExp(
    r'^\p{Nd}{1,9}([.,\u066B]\p{Nd}{0,2})?$',
    unicode: true,
  );

  /// The typed separator is replaced by the expected one, because a
  /// [NumberFormat] ignores its group separators, and would read `5,50` as 550
  /// in English.
  ///
  /// The locale's own format first, because [num.tryParse] reads nothing at all
  /// from a keyboard emitting Persian or Bengali digits - and plain digits
  /// after it, because those same locales' formats reject an ASCII `7`.
  static num? _amountOf(NumberFormat format, String value) {
    final String text = value.trim();
    if (!_supportedAmount.hasMatch(text)) {
      return null;
    }
    final num? amount =
        format.tryParse(
          text.replaceFirst(_separator, format.symbols.DECIMAL_SEP),
        ) ??
        num.tryParse(text.replaceFirst(_separator, '.'));
    return amount != null && amount >= 1 ? amount : null;
  }
}

class _Ctas extends StatelessWidget {
  const _Ctas({
    required this.offer,
    required this.amount,
    required this.source,
    required this.arm,
  });

  final DonationOffer offer;
  final num amount;
  final DonationSource? source;
  final DonationTestArm arm;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);

    return Column(
      children: <Widget>[
        SmoothLargeButtonWithIcon(
          text: appLocalizations.donation_cta_monthly,
          leadingIcon: const icons.Donate(),
          onPressed: () => _open(
            offer.monthlyUrl(amount, source: source, arm: arm),
            amount.toInt(),
          ),
        ),
        TextButton(
          onPressed: () => _open(offer.oneOffUrl(source: source, arm: arm), 0),
          style: TextButton.styleFrom(
            minimumSize: const Size.fromHeight(MINIMUM_TOUCH_SIZE),
          ),
          child: Text(appLocalizations.donation_cta_one_off),
        ),
        TextButton(
          onPressed: () => _alreadyDonated(context),
          style: TextButton.styleFrom(
            minimumSize: const Size.fromHeight(MINIMUM_TOUCH_SIZE),
          ),
          child: Text(appLocalizations.donation_already_donated),
        ),
      ],
    );
  }

  Future<void> _alreadyDonated(BuildContext context) async {
    AnalyticsHelper.trackEvent(
      AnalyticsEvent.donationAlreadyDonated,
      eventValue: source?.analyticsValue,
      action: arm.action(source),
    );
    await context.read<UserPreferences>().muteDonationAsks(
      const Duration(days: 365),
    );
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SmoothFloatingSnackbar.positive(
        context: context,
        text: AppLocalizations.of(context).donation_already_donated_thanks,
      ),
    );
  }

  Future<void> _open(String url, int monthlyAmount) async {
    AnalyticsHelper.trackEvent(
      AnalyticsEvent.donationHandoff,
      eventValue: monthlyAmount,
      action: arm.action(source),
    );

    return LaunchUrlHelper.launchURLInBrowserView(url);
  }
}
