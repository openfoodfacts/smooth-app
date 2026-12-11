import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/widgets/v2/smooth_buttons_bar.dart';

class FoodPreferencesNavigationBar extends StatelessWidget {
  const FoodPreferencesNavigationBar({
    required this.isFirstPage,
    required this.isLastPage,
    required this.onPrevious,
    required this.onNext,
    required this.onFinish,
    required this.onLater,
    this.isSummaryPage = false,
    this.isSaving = false,
    super.key,
  });

  final bool isFirstPage;
  final bool isLastPage;
  final bool isSummaryPage;
  final bool isSaving;

  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onFinish;
  final VoidCallback onLater;

  static const Key positiveButtonKey = Key('food-preferences-next');

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);

    return SmoothButtonsBar2(
      positiveButton: SmoothActionButton2(
        key: positiveButtonKey,
        text: _getPositiveButtonText(appLocalizations),
        onPressed: isSaving ? null : _getPositiveButtonAction(), // if save is in progress, button is not tappable
      ),
      negativeButton: _getNegativeButton(appLocalizations),
    );
  }

  String _getPositiveButtonText(AppLocalizations appLocalizations) {
    if (isSummaryPage) {
      return appLocalizations.validate;
    } else if (isLastPage) {
      return appLocalizations.finish;
    } else {
      return appLocalizations.continue_label;
    }
  }

  VoidCallback _getPositiveButtonAction() {
    if (isSummaryPage || isLastPage) {
      return onFinish;
    } else {
      return onNext;
    }
  }

  SmoothActionButton2? _getNegativeButton(AppLocalizations appLocalizations) {
    if (isSummaryPage) {
      return null;
    } else if (isFirstPage) {
      return SmoothActionButton2(
        text: appLocalizations.ask_me_later_button_label,
        onPressed: onLater,
      );
    } else {
      return SmoothActionButton2(
        text: appLocalizations.previous_label,
        onPressed: onPrevious,
      );
    }
  }
}
