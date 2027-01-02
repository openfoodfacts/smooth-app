import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/l10n/app_localizations.dart';

/// Replaces [AppLocalizations.localizationsDelegates]: the generated list still
/// uses the deprecated `flutter_localizations` Material and Cupertino
/// delegates, which do not provide the `material_ui` / `cupertino_ui`
/// localizations the widgets look up (non-English locales then fail).
///
/// The fallback delegates come after the global ones, so they only answer for
/// the app locales Flutter ships no Material or Cupertino localizations for.
const List<LocalizationsDelegate<dynamic>> appLocalizationsDelegates =
    <LocalizationsDelegate<dynamic>>[
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      _FallbackMaterialLocalizationsDelegate(),
      _FallbackCupertinoLocalizationsDelegate(),
    ];

/// App locales without Material or Cupertino localizations in Flutter, mapped
/// to the closest locale that has them. Only Flutter's own strings (tooltips,
/// "Back", text field menus...) use the fallback; the app's texts are still
/// loaded by [AppLocalizations] in the original locale.
const Map<String, Locale> _fallbackLocales = <String, Locale>{
  // Norwegian Nynorsk -> Norwegian Bokmål
  'nn': Locale('nb'),
  // Luxembourgish -> German
  'lb': Locale('de'),
  // Scottish Gaelic -> English
  'gd': Locale('en'),
};

class _FallbackMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _FallbackMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      _fallbackLocales.containsKey(locale.languageCode);

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      GlobalMaterialLocalizations.delegate.load(
        _fallbackLocales[locale.languageCode]!,
      );

  @override
  bool shouldReload(_FallbackMaterialLocalizationsDelegate old) => false;
}

class _FallbackCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const _FallbackCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      _fallbackLocales.containsKey(locale.languageCode);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      GlobalCupertinoLocalizations.delegate.load(
        _fallbackLocales[locale.languageCode]!,
      );

  @override
  bool shouldReload(_FallbackCupertinoLocalizationsDelegate old) => false;
}
