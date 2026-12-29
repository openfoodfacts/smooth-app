import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/generic_lib/bottom_sheets/smooth_bottom_sheet.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/preferences_v2/tiles/preference_tile.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;

class CityZipcodeTile extends PreferenceTile {
  const CityZipcodeTile({
    required super.title,
    required this.iconColor,
  });

  final Color iconColor;

  String _formatSubtitle(
    AppLocalizations appLocalizations,
    String? city,
    String? zipcode,
  ) {
    final List<String> parts = <String>[
      if (city != null && city.isNotEmpty) city,
      if (zipcode != null && zipcode.isNotEmpty) zipcode,
    ];
    if (parts.isEmpty) {
      return appLocalizations
          .preferences_app_settings_city_zipcode_subtitle_empty;
    }
    return parts.join(', ');
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final UserPreferences userPreferences = context.watch<UserPreferences>();
    final String? city = userPreferences.userCity;
    final String? zipcode = userPreferences.userZipcode;

    return ListTile(
      leading: icons.World.location(color: iconColor),
      title: Text(title),
      subtitle: Text(_formatSubtitle(appLocalizations, city, zipcode)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _openDialog(context, userPreferences, city, zipcode),
    );
  }

  Future<void> _openDialog(
    BuildContext context,
    UserPreferences userPreferences,
    String? initialCity,
    String? initialZipcode,
  ) async {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final TextEditingController cityController = TextEditingController(
      text: initialCity ?? '',
    );
    final TextEditingController zipcodeController = TextEditingController(
      text: initialZipcode ?? '',
    );

    String? errorMessage;
    bool isSaving = false;

    await showSmoothModalSheetForTextField<void>(
      context: context,
      header: SmoothModalSheetHeader(
        title: title,
        prefix: const SmoothModalSheetHeaderPrefixIndicator(),
        suffix: const SmoothModalSheetHeaderCloseButton(),
      ),
      bodyBuilder: (BuildContext sheetContext) {
        return Flexible(
          child: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: LARGE_SPACE,
                    right: LARGE_SPACE,
                    top: MEDIUM_SPACE,
                    bottom:
                        MediaQuery.viewInsetsOf(sheetContext).bottom +
                        LARGE_SPACE,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          appLocalizations
                              .preferences_app_settings_city_zipcode_on_device_notice,
                          style: Theme.of(sheetContext).textTheme.bodySmall,
                        ),
                        const SizedBox(height: MEDIUM_SPACE),
                        TextField(
                          controller: cityController,
                          enabled: !isSaving,
                          decoration: InputDecoration(
                            labelText: appLocalizations
                                .preferences_app_settings_city_label,
                            border: const OutlineInputBorder(),
                          ),
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: MEDIUM_SPACE),
                        TextField(
                          controller: zipcodeController,
                          enabled: !isSaving,
                          decoration: InputDecoration(
                            labelText: appLocalizations
                                .preferences_app_settings_zipcode_label,
                            border: const OutlineInputBorder(),
                          ),
                          textInputAction: TextInputAction.done,
                        ),
                        if (errorMessage != null) ...<Widget>[
                          const SizedBox(height: SMALL_SPACE),
                          Text(
                            errorMessage!,
                            style: Theme.of(sheetContext).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(
                                    sheetContext,
                                  ).colorScheme.error,
                                ),
                          ),
                        ],
                        const SizedBox(height: MEDIUM_SPACE),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            TextButton(
                              onPressed: isSaving
                                  ? null
                                  : () => Navigator.of(sheetContext).pop(),
                              child: Text(appLocalizations.cancel),
                            ),
                            const SizedBox(width: SMALL_SPACE),
                            ElevatedButton(
                              onPressed: isSaving
                                  ? null
                                  : () async {
                                      final String city = cityController.text;
                                      final String zipcode =
                                          zipcodeController.text;
                                      setState(() {
                                        isSaving = true;
                                        errorMessage = null;
                                      });
                                      final ModalRoute<void>? sheetRoute =
                                          ModalRoute.of(sheetContext);
                                      try {
                                        await userPreferences.setUserLocation(
                                          city,
                                          zipcode,
                                        );
                                        if (sheetContext.mounted &&
                                            (sheetRoute?.isCurrent ?? false)) {
                                          Navigator.of(sheetContext).pop();
                                        }
                                      } catch (e) {
                                        if (sheetContext.mounted) {
                                          setState(() {
                                            isSaving = false;
                                            errorMessage = e.toString();
                                          });
                                        }
                                      }
                                    },
                              child: Text(appLocalizations.save),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );

    cityController.dispose();
    zipcodeController.dispose();
  }
}
