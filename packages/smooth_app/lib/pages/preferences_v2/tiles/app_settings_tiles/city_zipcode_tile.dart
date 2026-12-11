import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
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

    await showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return AlertDialog(
              title: Text(title),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      appLocalizations
                          .preferences_app_settings_city_zipcode_on_device_notice,
                      style: Theme.of(dialogContext).textTheme.bodySmall,
                    ),
                    const SizedBox(height: MEDIUM_SPACE),
                    TextField(
                      controller: cityController,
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
                        style: Theme.of(dialogContext).textTheme.bodySmall
                            ?.copyWith(
                              color: Theme.of(dialogContext).colorScheme.error,
                            ),
                      ),
                    ],
                  ],
                ),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: Text(appLocalizations.cancel),
                ),
                TextButton(
                  onPressed: () async {
                    try {
                      await userPreferences.setUserCity(cityController.text);
                      await userPreferences.setUserZipcode(
                        zipcodeController.text,
                      );
                      if (dialogContext.mounted) {
                        Navigator.of(dialogContext).pop();
                      }
                    } catch (e) {
                      if (dialogContext.mounted) {
                        setState(() {
                          errorMessage = e.toString();
                        });
                      }
                    }
                  },
                  child: Text(appLocalizations.save),
                ),
              ],
            );
          },
        );
      },
    );

    cityController.dispose();
    zipcodeController.dispose();
  }
}
