import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/generic_lib/bottom_sheets/smooth_bottom_sheet.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/helpers/launch_url_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';

/// Extension on Folksonomy's [ProductTag].
extension FolksonomyProductTagExtension on ProductTag {
  bool isAnUrl() => value.startsWith('https://');

  Future<void> visitUrl(BuildContext context) async {
    if (!isAnUrl()) {
      // Not supposed to happen
      return;
    }
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    // Closing the sheet doesn't open the link (null).
    final bool? accepted = await showSmoothAlertModalSheet<bool>(
      context: context,
      title: appLocalizations.folksonomy_action_external_link_title,
      message: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: SMALL_SPACE,
          children: <Widget>[
            Text(value, style: const TextStyle(color: Colors.blue)),
            Text(appLocalizations.folksonomy_action_external_link_warning),
          ],
        ),
      ),
      actionLabels: <String>[
        appLocalizations.cancel,
        appLocalizations.folksonomy_action_external_link_title,
      ],
      actionIcons: const <Widget>[
        Icon(Icons.close_rounded),
        Icon(Icons.open_in_new_rounded),
      ],
      actionValues: const <bool>[false, true],
    );
    if (accepted != true) {
      return;
    }
    await LaunchUrlHelper.launchURL(value);
  }
}
