import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_list_tile_card.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/explore/explore_page.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;

/// Entry row that opens [ExplorePage].
class ExploreEntryTile extends StatelessWidget {
  const ExploreEntryTile({super.key});

  @override
  Widget build(BuildContext context) {
    return SmoothListTileCard.icon(
      margin: const EdgeInsetsDirectional.only(
        top: MEDIUM_SPACE,
        start: SMALL_SPACE,
        end: SMALL_SPACE,
      ),
      icon: const icons.Compass(),
      title: Text(AppLocalizations.of(context).explore_by_title),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) => const ExplorePage(),
          ),
        );
      },
    );
  }
}
