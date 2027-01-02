import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/helpers/launch_url_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/widgets/smooth_app_bar.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';

class WorldMapPage extends StatelessWidget {
  const WorldMapPage({
    required this.title,
    required this.mapOptions,
    required this.children,
    super.key,
  });

  final String? title;
  final MapOptions mapOptions;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SmoothScaffold(
      appBar: SmoothAppBar(title: Text(title ?? '', maxLines: 2)),
      extendBodyBehindAppBar: true,
      body: FlutterMap(
        options: mapOptions,
        children: <Widget>[
          ...children,
          SafeArea(
            child: ExpandableAttributionLayer(
              alignment: Directionality.of(context) == TextDirection.ltr
                  ? Alignment.bottomRight
                  : Alignment.bottomLeft,
              expandedBuilder: (BuildContext context) => GestureDetector(
                onTap: () => LaunchUrlHelper.launchURL(
                  'https://www.openstreetmap.org/copyright',
                ),
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Text(
                    '© ${AppLocalizations.of(context).open_street_map_contributor_attribution}',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      decorationColor: DefaultTextStyle.of(context).style.color,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
