import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/html/smooth_html_widget.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_card.dart';
import 'package:smooth_app/helpers/launch_url_helper.dart';
import 'package:smooth_app/helpers/product_cards_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/widgets/table/scrollable_table_widget.dart';
import 'package:smooth_app/widgets/text/text_extensions.dart';

/// Card that displays a Knowledge Panel _Text_ element.
class KnowledgePanelTextCard extends StatelessWidget {
  const KnowledgePanelTextCard({required this.textElement});

  final KnowledgePanelTextElement textElement;

  @override
  Widget build(BuildContext context) {
    final String warningLabel = AppLocalizations.of(
      context,
    ).knowledge_panel_warning_text;
    final RegExp regExp = RegExp('$warningLabel\\s?:\\s?');

    final Widget text;

    if (textElement.html.startsWith(regExp)) {
      text = _KnowledgePanelWarningTextCard(
        title: warningLabel,
        text: textElement.html.replaceFirst(regExp, '').trim(),
      );
    } else if (textElement.html.startsWith('<table')) {
      return ScrollableTableWidget.fromHtml(textElement.html);
    } else {
      text = Padding(
        padding: const EdgeInsetsDirectional.only(
          top: SMALL_SPACE,
          start: SMALL_SPACE,
          end: SMALL_SPACE,
        ),
        child: MergeSemantics(
          child: SmoothHtmlWidget(
            textElement.html,
            textStyle: const TextStyle(height: 1.9, fontSize: 15.5),
          ),
        ),
      );
    }

    if (!_hasSource) {
      return text;
    }

    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        text,
        const SizedBox(height: MEDIUM_SPACE),
        // TODO(g123k): Would it be difficult to remove the Icon directly?
        // Remove Icon
        // Same side padding as the text above and the other KP buttons.
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: SMALL_SPACE,
          ),
          child: IconTheme.merge(
            data: const IconThemeData(size: 0.0),
            child: addPanelButton(
              appLocalizations.knowledge_panel_text_source(
                textElement.sourceText!,
              ),
              trailingIcon: DecoratedBox(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black12,
                ),
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(BALANCED_SPACE),
                  child: icons.Chevron.horizontalDirectional(
                    context,
                    size: 15.0,
                  ),
                ),
              ),
              onPressed: () async =>
                  LaunchUrlHelper.launchURLInWebViewOrBrowser(
                    context,
                    textElement.sourceUrl!,
                  ),
              borderRadius: ANGULAR_BORDER_RADIUS,
              elevation: const WidgetStatePropertyAll<double>(0.5),
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 0,
                vertical: BALANCED_SPACE,
              ),
            ),
          ),
        ),
      ],
    );
  }

  bool get _hasSource =>
      textElement.sourceText?.isNotEmpty == true &&
      textElement.sourceUrl?.isNotEmpty == true;

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('text', textElement.sourceText));
    properties.add(StringProperty('url', textElement.sourceUrl));
  }
}

/// Custom layout for texts starting with "Warning: ".
class _KnowledgePanelWarningTextCard extends StatelessWidget {
  const _KnowledgePanelWarningTextCard({
    required this.title,
    required this.text,
  });

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: BALANCED_SPACE),
      child: SelectionArea(
        child: SmoothCardWithRoundedHeader(
          title: title,
          titleBackgroundColor: const Color(0xFF666666),
          contentBackgroundColor: const Color(0xFFF3F3F3),
          borderRadius: BorderRadius.circular(14.0),
          leading: const Padding(
            padding: EdgeInsetsDirectional.only(bottom: 1.0, end: 1.0),
            child: icons.Warning(size: 15.0),
          ),
          contentPadding: const EdgeInsetsDirectional.symmetric(
            horizontal: LARGE_SPACE,
            vertical: BALANCED_SPACE,
          ),
          child: Text(
            text.firstLetterInUppercase(),
            style: const TextStyle(color: Colors.black, height: 1.5),
          ),
        ),
      ),
    );
  }
}
