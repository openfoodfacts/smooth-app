import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/smooth_theme.dart';
import 'package:smooth_app/themes/theme_provider.dart';

/// Loads bundled app fonts (`OpenSans`, `SmoothIcons`, `FoodIcons`) and, when
/// available, Flutter SDK `MaterialIcons` and `Roboto` so golden screenshots
/// render readable text and icons instead of `Ahem` placeholder boxes.
Future<void> loadTestFonts() async {
  await _loadFontFromAssets('OpenSans', <String>[
    'assets/fonts/OpenSans-Regular.ttf',
    'assets/fonts/OpenSans-Medium.ttf',
    'assets/fonts/OpenSans-SemiBold.ttf',
    'assets/fonts/OpenSans-Bold.ttf',
  ]);
  await _loadFontFromAssets('SmoothIcons', <String>[
    'assets/fonts/SmoothIcons.ttf',
  ]);
  await _loadFontFromAssets('FoodIcons', <String>[
    'assets/fonts/FoodIcons.ttf',
  ]);

  final String? materialFontsDir = _findMaterialFontsDir();
  if (materialFontsDir != null) {
    await _loadFontFromFiles('MaterialIcons', <String>[
      '$materialFontsDir/MaterialIcons-Regular.otf',
    ]);
    await _loadFontFromFiles('Roboto', <String>[
      '$materialFontsDir/Roboto-Regular.ttf',
      '$materialFontsDir/Roboto-Medium.ttf',
      '$materialFontsDir/Roboto-Bold.ttf',
    ]);
  }
}

Future<void> _loadFontFromAssets(
  String family,
  List<String> assetPaths,
) async {
  final FontLoader loader = FontLoader(family);
  for (final String assetPath in assetPaths) {
    loader.addFont(rootBundle.load(assetPath));
  }
  await loader.load();
}

Future<void> _loadFontFromFiles(String family, List<String> filePaths) async {
  final FontLoader loader = FontLoader(family);
  bool hasAny = false;
  for (final String filePath in filePaths) {
    final File file = File(filePath);
    if (file.existsSync()) {
      final Uint8List bytes = file.readAsBytesSync();
      loader.addFont(Future<ByteData>.value(ByteData.view(bytes.buffer)));
      hasAny = true;
    }
  }
  if (hasAny) {
    await loader.load();
  }
}

String? _findMaterialFontsDir() {
  const String relativeSubdir = 'bin/cache/artifacts/material_fonts';
  final String? envRoot = Platform.environment['FLUTTER_ROOT'];
  if (envRoot != null && envRoot.isNotEmpty) {
    final Directory dir = Directory('$envRoot/$relativeSubdir');
    if (dir.existsSync()) {
      return dir.path;
    }
  }

  Directory current = File(Platform.resolvedExecutable).parent;
  for (int i = 0; i < 8; i++) {
    final Directory candidate = Directory('${current.path}/$relativeSubdir');
    if (candidate.existsSync()) {
      return candidate.path;
    }
    final Directory parent = current.parent;
    if (parent.path == current.path) {
      break;
    }
    current = parent;
  }
  return null;
}

/// Configures a phone-sized test viewport with automatic teardown cleanup.
void setPhoneViewport(
  WidgetTester tester, {
  Size size = const Size(412.0, 860.0),
  double devicePixelRatio = 2.0,
}) {
  tester.view.physicalSize = size * devicePixelRatio;
  tester.view.devicePixelRatio = devicePixelRatio;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

/// Wraps [child] in a `MaterialApp` configured with [SmoothTheme] and
/// [AppLocalizations] in either light or dark mode.
Future<Widget> wrapWithSmoothTheme({
  required Widget child,
  bool isDark = false,
}) async {
  SharedPreferences.setMockInitialValues(<String, Object>{
    'init': true,
    'currentThemeMode': isDark ? 'Dark' : 'Light',
  });
  final UserPreferences userPreferences =
      await UserPreferences.getUserPreferences();
  await userPreferences.setTheme(isDark ? 'Dark' : 'Light');

  final ThemeProvider themeProvider = ThemeProvider(userPreferences);
  final ColorProvider colorProvider = ColorProvider(userPreferences);
  final TextContrastProvider textContrastProvider = TextContrastProvider(
    userPreferences,
  );

  final ThemeData lightTheme = SmoothTheme.getThemeData(
    Brightness.light,
    themeProvider,
    () => colorProvider,
    () => textContrastProvider,
  );
  final ThemeData darkTheme = SmoothTheme.getThemeData(
    Brightness.dark,
    themeProvider,
    () => colorProvider,
    () => textContrastProvider,
  );

  return ChangeNotifierProvider<ThemeProvider>.value(
    value: themeProvider,
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: child,
    ),
  );
}

/// Pumps and settles the widget tree, then writes or compares a golden PNG at
/// [goldenPath] (relative to the test file).
Future<void> captureGoldenScreenshot(
  WidgetTester tester,
  String goldenPath, {
  Finder? finder,
}) async {
  await tester.pumpAndSettle();
  await expectLater(
    finder ?? find.byType(MaterialApp),
    matchesGoldenFile(goldenPath),
  );
}
