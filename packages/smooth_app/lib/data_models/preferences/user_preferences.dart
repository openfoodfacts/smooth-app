import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/helpers/analytics_helper.dart';
import 'package:smooth_app/pages/food_preferences/preferences_page_projects.dart';
import 'package:smooth_app/pages/onboarding/onboarding_flow_navigator.dart';
import 'package:smooth_app/pages/preferences/user_preferences_dev_mode.dart';
import 'package:smooth_app/pages/product/product_page/footer/new_product_footer.dart';
import 'package:smooth_app/pages/product/product_page/tabs/for_me/attributes/filters/product_for_me_collection.dart';
import 'package:smooth_app/themes/color_schemes.dart';
import 'package:smooth_app/themes/theme_provider.dart';

part 'package:smooth_app/data_models/preferences/migration/user_preferences_migration.dart';

/// User choice regarding the picture source.
enum UserPictureSource {
  /// Always select between Gallery and Camera
  SELECT('S'),

  /// Always use Gallery
  GALLERY('G'),

  /// Always use Camera
  CAMERA('C');

  const UserPictureSource(this.tag);

  final String tag;

  static UserPictureSource get defaultValue => UserPictureSource.SELECT;

  static UserPictureSource fromString(String tag) => UserPictureSource.values
      .firstWhere((UserPictureSource source) => source.tag == tag);
}

class UserPreferences extends ChangeNotifier {
  UserPreferences._shared(SharedPreferences sharedPreferences)
    : _sharedPreferences = sharedPreferences {
    onCrashReportingChanged = ValueNotifier<bool>(crashReports);
    onAnalyticsChanged = ValueNotifier<bool>(userTracking);
    _incrementAppLaunches();
  }

  /// Singleton
  static UserPreferences? _instance;
  final SharedPreferences _sharedPreferences;

  static Future<UserPreferences> getUserPreferences() async {
    if (_instance == null) {
      final SharedPreferences preferences =
          await SharedPreferences.getInstance();
      final UserPreferences instance = UserPreferences._shared(preferences);
      await instance._loadLocalLocation();
      _instance = instance;
    }

    return _instance!;
  }

  /// Once we initialized with main.dart, we don't need the "async".
  static UserPreferences getUserPreferencesSync() => _instance!;

  late ValueNotifier<bool> onCrashReportingChanged;
  late ValueNotifier<bool> onAnalyticsChanged;

  /// Whether the preferences are empty or not
  static const String _TAG_INIT = 'init';

  /// The current version of preferences
  static const String _TAG_VERSION = 'prefs_version';
  static const int _PREFS_CURRENT_VERSION = 4;
  static const String _TAG_APP_LAUNCHES = 'appLaunches';
  static const String _TAG_PREFIX_IMPORTANCE = 'IMPORTANCE_AS_STRING';
  static const String _TAG_CURRENT_THEME_MODE = 'currentThemeMode';
  static const String _TAG_CURRENT_COLOR_SCHEME = 'currentColorScheme';
  static const String _TAG_CURRENT_CONTRAST_MODE = 'contrastMode';
  static const String _TAG_USER_COUNTRY_CODE = 'userCountry';
  static const String _TAG_USER_COUNTRY_CODE_LAST_UPDATE =
      'userCountryLastUpdate';
  static const String _TAG_USER_CURRENCY_CODE = 'userCurrency';
  static const String _LOCAL_LOCATION_FILE = 'user_location.json';
  String? _userCity;
  String? _userZipcode;
  Future<void> _localLocationWriteQueue = Future<void>.value();
  int _localLocationWriteCounter = 0;
  static const String _TAG_LAST_VISITED_ONBOARDING_PAGE =
      'lastVisitedOnboardingPage';
  static const String _TAG_PREFIX_FLAG = 'FLAG_PREFIX_';
  static const String _TAG_DEV_MODE = 'devMode';
  static const String _TAG_USER_TRACKING = 'user_tracking';
  static const String _TAG_FIRST_OPEN_TRACKED = 'firstOpenTracked';
  static const String _TAG_CRASH_REPORTS = 'crash_reports';
  static const String _TAG_PRICES_FEEDBACK_FORM = 'prices_feedback_form';
  static const String _TAG_EXCLUDED_ATTRIBUTE_IDS = 'excluded_attributes';
  static const String _TAG_UNWANTED_INGREDIENTS = 'unwanted_ingredients';
  static const String _TAG_UNIQUE_RANDOM = '_unique_random';
  static const String _TAG_LAZY_COUNT_PREFIX = '_lazy_count_prefix';
  static const String _TAG_LATEST_PRODUCT_TYPE = '_latest_product_type';
  static const String _TAG_PRODUCT_PAGE_ACTIONS = '_product_page_actions';
  static const String _TAG_LANGUAGES_USAGE = '_languages_usage';
  static const String _TAG_PRODUCT_PAGE_TABS = '_product_page_tabs';
  static const String _TAG_PRODUCT_PAGE_FOR_ME_FILTER =
      '_product_page_for_me_filter';
  static const String _TAG_READY_FOR_PRICE_TAG_VALIDATION =
      'ready_for_price_tag_validation';
  static const String _TAG_SHOW_FOLKSONOMY_EXPLANATION_CARD =
      '_show_folksonomy_explanation_card';
  static const String _TAG_SHOW_PRICES_EXPLANATION_CARD =
      '_show_prices_explanation_card';

  /// Camera preferences

  // Use the flash/torch with the camera
  static const String _TAG_USE_FLASH_WITH_CAMERA = 'enable_flash_with_camera';

  // Play sound when decoding a barcode
  static const String _TAG_PLAY_CAMERA_SCAN_SOUND = 'camera_scan_sound';

  /// Vibrations / haptic feedback
  static const String _TAG_HAPTIC_FEEDBACK_IN_APP = 'haptic_feedback_enabled';

  /// Price privacy warning
  static const String TAG_PRICE_PRIVACY_WARNING = 'price_privacy_warning';

  /// Attribute group that is not collapsed
  static const String _TAG_ACTIVE_ATTRIBUTE_GROUP = 'activeAttributeGroup';

  /// User picture source
  static const String _TAG_USER_PICTURE_SOURCE = 'userPictureSource';

  /// If the in-app review was asked at least one time (false by default)
  static const String _TAG_IN_APP_REVIEW_ALREADY_DISPLAYED =
      'inAppReviewAlreadyAsked';

  static const String _TAG_NUMBER_OF_SCANS = 'numberOfScans';

  /// User knowledge panel order
  static const String _TAG_USER_KNOWLEDGE_PANEL_ORDER =
      'userKnowledgePanelOrder';

  /// Tagline feed (news displayed / clicked)
  static const String _TAG_TAGLINE_FEED_NEWS_DISPLAYED =
      'taglineFeedNewsDisplayed';
  static const String _TAG_TAGLINE_FEED_NEWS_CLICKED = 'taglineFeedNewsClicked';

  /// Donation asks (home card, reminders)
  static const String _TAG_DONATION_ASKS_MUTED_UNTIL = 'donationAsksMutedUntil';
  static const String _TAG_DONATION_TEST_BUCKET = 'donationTestBucket';
  static const String _TAG_DONATION_STRIP_HIDDEN_UNTIL =
      'donationStripHiddenUntil';
  static const String _TAG_PRODUCTS_LOOKED_UP_SINCE_ASK =
      'productsLookedUpSinceAsk';
  static const String _TAG_LAST_COUNTED_BARCODE = 'lastCountedBarcode';
  static const String _TAG_LAST_REMINDER_SHOWN_AT = 'lastReminderShownAt';

  /// Info messages
  static const String _TAG_SHOW_BANNER_INPUT_PRODUCT_NAME =
      'bannerInputProductName';

  Future<void> init(ProductPreferences productPreferences) async {
    await _onMigrate();

    if (_sharedPreferences.getBool(_TAG_INIT) != null) {
      return;
    }
    await productPreferences.resetImportances();
    await _sharedPreferences.setBool(_TAG_INIT, true);
  }

  /// Tracks the first app open, once the user has given tracking consent.
  ///
  /// Deliberately not called by [init]: on a brand new install [init] runs
  /// before the onboarding consent tap, and we do not track before consent.
  /// Called from the onboarding welcome page, right after consent is stored.
  Future<void> trackFirstOpenAfterConsent() async {
    if (_sharedPreferences.getBool(_TAG_FIRST_OPEN_TRACKED) == true) {
      return;
    }
    // `setBool` writes the in-memory cache before it awaits the platform, so
    // the undebounced consent button cannot get two events out of a double tap.
    await _sharedPreferences.setBool(_TAG_FIRST_OPEN_TRACKED, true);
    AnalyticsHelper.trackEvent(AnalyticsEvent.appFirstOpen);
  }

  /// Allow to migrate between versions
  Future<void> _onMigrate() async {
    await UserPreferencesMigrationTool.onUpgrade(
      this,
      _sharedPreferences.getInt(_TAG_VERSION),
      _PREFS_CURRENT_VERSION,
    );

    await _sharedPreferences.setInt(
      _TAG_VERSION,
      UserPreferences._PREFS_CURRENT_VERSION,
    );
  }

  int get appLaunches => _sharedPreferences.getInt(_TAG_APP_LAUNCHES) ?? 0;

  Future<void> _incrementAppLaunches() async {
    await _sharedPreferences.setInt(_TAG_APP_LAUNCHES, appLaunches + 1);
    // No need to call notifyListeners here
  }

  String _getImportanceTag(String variable) =>
      _TAG_PREFIX_IMPORTANCE + variable;

  String _getImportancePrefixForProject(
    PreferencesPageProjects project,
  ) => '$_TAG_PREFIX_IMPORTANCE${project.projectKey}_';

  String _getImportanceTagForProject(
    String variable,
    PreferencesPageProjects project,
  ) => '${_getImportancePrefixForProject(project)}$variable';

  Future<void> setImportance(
    String attributeId,
    String importanceId,
  ) async {
    await _sharedPreferences.setString(
      _getImportanceTag(attributeId),
      importanceId,
    );
    notifyListeners();
  }

  /// Sets the importance for an attribute for a specific project.
  Future<void> setImportanceForProject(
    String attributeId,
    String importanceId,
    PreferencesPageProjects project,
  ) async {
    await _sharedPreferences.setString(
      _getImportanceTagForProject(attributeId, project),
      importanceId,
    );
    notifyListeners();
  }

  String getImportance(String attributeId) =>
      _sharedPreferences.getString(_getImportanceTag(attributeId)) ??
      PreferenceImportance.ID_NOT_IMPORTANT;

  /// Gets the importance for an attribute for a specific project.
  String getImportanceForProject(
    String attributeId,
    PreferencesPageProjects project,
  ) =>
      _sharedPreferences.getString(
        _getImportanceTagForProject(attributeId, project),
      ) ??
      PreferenceImportance.ID_NOT_IMPORTANT;

  /// Are the preferences set for this project?
  bool arePreferencesSetForProject(PreferencesPageProjects project) {
    final Set<String> keys = _sharedPreferences.getKeys();
    final String prefix = _getImportancePrefixForProject(project);
    for (final String key in keys) {
      if (key.startsWith(prefix)) {
        return true;
      }
    }
    return false;
  }

  Future<void> setTheme(String theme) async {
    await _sharedPreferences.setString(_TAG_CURRENT_THEME_MODE, theme);
    notifyListeners();
  }

  Future<void> setColorScheme(String color) async {
    await _sharedPreferences.setString(_TAG_CURRENT_COLOR_SCHEME, color);
    notifyListeners();
  }

  Future<void> setContrastScheme(String contrastLevel) async {
    await _sharedPreferences.setString(
      _TAG_CURRENT_CONTRAST_MODE,
      contrastLevel,
    );
    notifyListeners();
  }

  String _getLazyCountTag(String tag) => '$_TAG_LAZY_COUNT_PREFIX$tag';

  Future<void> setLazyCount(
    int value,
    String suffixTag, {
    required bool notify,
  }) async {
    final int? oldValue = getLazyCount(suffixTag);
    if (value == oldValue) {
      return;
    }
    await _sharedPreferences.setInt(_getLazyCountTag(suffixTag), value);
    if (notify) {
      notifyListeners();
    }
  }

  int? getLazyCount(String suffixTag) =>
      _sharedPreferences.getInt(_getLazyCountTag(suffixTag));

  Future<void> setUserTracking(bool state) async {
    await _sharedPreferences.setBool(_TAG_USER_TRACKING, state);
    onAnalyticsChanged.value = state;
    notifyListeners();
  }

  bool get userTracking =>
      _sharedPreferences.getBool(_TAG_USER_TRACKING) ?? false;

  /// Returns a huge random value that will be computed just once.
  Future<int> getUniqueRandom() async {
    const String tag = _TAG_UNIQUE_RANDOM;
    int? result = _sharedPreferences.getInt(tag);
    if (result != null) {
      return result;
    }
    result = math.Random().nextInt(1 << 32);
    await _sharedPreferences.setInt(tag, result);
    return result;
  }

  Future<void> setCrashReports(bool state) async {
    await _sharedPreferences.setBool(_TAG_CRASH_REPORTS, state);
    onCrashReportingChanged.value = state;
    notifyListeners();
  }

  bool get crashReports =>
      _sharedPreferences.getBool(_TAG_CRASH_REPORTS) ?? false;

  Future<void> markPricesFeedbackFormAsCompleted() async {
    await _sharedPreferences.setBool(_TAG_PRICES_FEEDBACK_FORM, false);
    notifyListeners();
  }

  bool get shouldShowPricesFeedbackForm =>
      _sharedPreferences.getBool(_TAG_PRICES_FEEDBACK_FORM) ?? true;

  Future<void> setReadyForPriceTagValidation(bool state) async =>
      _sharedPreferences.setBool(_TAG_READY_FOR_PRICE_TAG_VALIDATION, state);

  bool get readyForPriceTagValidation =>
      _sharedPreferences.getBool(_TAG_READY_FOR_PRICE_TAG_VALIDATION) ?? false;

  Future<void> hideFolksonomyExplanationCard() async {
    await _sharedPreferences.setBool(
      _TAG_SHOW_FOLKSONOMY_EXPLANATION_CARD,
      false,
    );
    notifyListeners();
  }

  bool get shouldShowFolksonomyExplanationCard =>
      _sharedPreferences.getBool(_TAG_SHOW_FOLKSONOMY_EXPLANATION_CARD) ?? true;

  Future<void> hidePricesExplanationCard() async {
    await _sharedPreferences.setBool(_TAG_SHOW_PRICES_EXPLANATION_CARD, false);
    notifyListeners();
  }

  bool get shouldShowPricesExplanationCard =>
      _sharedPreferences.getBool(_TAG_SHOW_PRICES_EXPLANATION_CARD) ?? true;

  String get currentTheme =>
      _sharedPreferences.getString(_TAG_CURRENT_THEME_MODE) ??
      THEME_SYSTEM_DEFAULT;

  String get currentColor =>
      _sharedPreferences.getString(_TAG_CURRENT_COLOR_SCHEME) ??
      COLOR_DEFAULT_NAME;

  String get currentContrastLevel =>
      _sharedPreferences.getString(_TAG_CURRENT_CONTRAST_MODE) ??
      CONTRAST_MEDIUM;

  /// Please use [ProductQuery.setCountry] as interface
  Future<void> setUserCountryCode(String countryCode) async {
    await _sharedPreferences.setString(_TAG_USER_COUNTRY_CODE, countryCode);
    await _sharedPreferences.setInt(
      _TAG_USER_COUNTRY_CODE_LAST_UPDATE,
      DateTime.now().millisecondsSinceEpoch,
    );
    notifyListeners();
  }

  String? get userCountryCode =>
      _sharedPreferences.getString(_TAG_USER_COUNTRY_CODE);

  Future<void> setUserCurrencyCode(String code) async {
    await _sharedPreferences.setString(_TAG_USER_CURRENCY_CODE, code);
    notifyListeners();
  }

  String? get userCurrencyCode =>
      _sharedPreferences.getString(_TAG_USER_CURRENCY_CODE);

  Future<File> _getLocalLocationFile() async {
    final Directory dir = await getApplicationSupportDirectory();
    return File('${dir.path}/$_LOCAL_LOCATION_FILE');
  }

  Future<void> _loadLocalLocation() async {
    try {
      final File file = await _getLocalLocationFile();
      if (!file.existsSync()) {
        return;
      }
      final String content = await file.readAsString();
      final Object? decoded = jsonDecode(content);
      if (decoded is Map<String, dynamic>) {
        final Object? city = decoded['city'];
        final Object? zipcode = decoded['zipcode'];
        _userCity = city is String && city.isNotEmpty ? city : null;
        _userZipcode = zipcode is String && zipcode.isNotEmpty ? zipcode : null;
      }
    } catch (_) {
      // Ignore corrupt/unreadable local location file on startup.
    }
  }

  Future<void> _saveLocalLocation(String? city, String? zipcode) {
    final Future<void> next = _localLocationWriteQueue.then((_) async {
      final File file = await _getLocalLocationFile();
      if (city == null && zipcode == null) {
        if (file.existsSync()) {
          file.deleteSync();
        }
      } else {
        final int writeId = ++_localLocationWriteCounter;
        final File tempFile = File('${file.path}.$writeId.tmp');
        try {
          await tempFile.writeAsString(
            jsonEncode(<String, String?>{'city': city, 'zipcode': zipcode}),
            flush: true,
          );
          await tempFile.rename(file.path);
        } catch (_) {
          if (tempFile.existsSync()) {
            tempFile.deleteSync();
          }
          rethrow;
        }
      }
      _userCity = city;
      _userZipcode = zipcode;
      notifyListeners();
    });
    _localLocationWriteQueue = next.catchError((Object _) {});
    return next;
  }

  String? _normalizeLocationValue(String? value) {
    final String? trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }

  Future<void> setUserLocation(String? city, String? zipcode) =>
      _saveLocalLocation(
        _normalizeLocationValue(city),
        _normalizeLocationValue(zipcode),
      );

  Future<void> setUserCity(String? city) =>
      _saveLocalLocation(_normalizeLocationValue(city), _userZipcode);

  String? get userCity => _userCity;

  Future<void> setUserZipcode(String? zipcode) =>
      _saveLocalLocation(_userCity, _normalizeLocationValue(zipcode));

  String? get userZipcode => _userZipcode;

  /// ⚠️ This reports the onboarding funnel, so it must stay AFTER consent.
  /// It is today: the first call comes from the welcome page's tap handler,
  /// which awaits `setUserTracking(true)` first. A new entry point that
  /// navigated before that tap would report before consent.
  Future<void> setLastVisitedOnboardingPage(OnboardingPage page) async {
    await _sharedPreferences.setInt(
      _TAG_LAST_VISITED_ONBOARDING_PAGE,
      page.index,
    );
    AnalyticsHelper.trackEvent(
      AnalyticsEvent.onboardingPageVisited,
      action: page.name,
    );
    notifyListeners();
  }

  Future<void> resetOnboarding() async {
    await setLastVisitedOnboardingPage(OnboardingPage.NOT_STARTED);
    // for tests with a fresh null country
    await _sharedPreferences.remove(_TAG_USER_COUNTRY_CODE);
    await _sharedPreferences.remove(_TAG_USER_CURRENCY_CODE);
    notifyListeners();
  }

  OnboardingPage get lastVisitedOnboardingPage {
    final int? pageIndex = _sharedPreferences.getInt(
      _TAG_LAST_VISITED_ONBOARDING_PAGE,
    );
    return pageIndex == null
        ? OnboardingPage.NOT_STARTED
        : OnboardingPage.values[math.min(
            pageIndex,
            OnboardingPage.values.length - 1,
          )];
  }

  Future<void> incrementScanCount() async {
    await _sharedPreferences.setInt(_TAG_NUMBER_OF_SCANS, numberOfScans + 1);
    notifyListeners();
  }

  int get numberOfScans => _sharedPreferences.getInt(_TAG_NUMBER_OF_SCANS) ?? 0;

  Future<void> markInAppReviewAsShown() async {
    await _sharedPreferences.setBool(
      _TAG_IN_APP_REVIEW_ALREADY_DISPLAYED,
      true,
    );
    notifyListeners();
  }

  bool get inAppReviewAlreadyAsked =>
      _sharedPreferences.getBool(_TAG_IN_APP_REVIEW_ALREADY_DISPLAYED) ?? false;

  /// Please use [ProductQuery.setLanguage] as interface
  Future<void> setAppLanguageCode(String? languageCode) async {
    if (languageCode == null) {
      await _sharedPreferences.remove(
        UserPreferencesDevMode.userPreferencesAppLanguageCode,
      );
    } else {
      await setDevModeString(
        UserPreferencesDevMode.userPreferencesAppLanguageCode,
        languageCode,
      );
    }
    notifyListeners();
  }

  /// Please use [ProductQuery.getLanguage] as interface
  String? get appLanguageCode =>
      getDevModeString(UserPreferencesDevMode.userPreferencesAppLanguageCode);

  String _getFlagTag(String key) => _TAG_PREFIX_FLAG + key;

  Future<void> setFlag(String key, bool? value) async {
    value == null
        ? await _sharedPreferences.remove(_getFlagTag(key))
        : await _sharedPreferences.setBool(_getFlagTag(key), value);
    notifyListeners();
  }

  bool? getFlag(String key) => _sharedPreferences.getBool(_getFlagTag(key));

  List<String> getExcludedAttributeIds() =>
      _sharedPreferences.getStringList(_TAG_EXCLUDED_ATTRIBUTE_IDS) ??
      <String>[];

  Future<void> setExcludedAttributeIds(List<String> value) async {
    await _sharedPreferences.setStringList(_TAG_EXCLUDED_ATTRIBUTE_IDS, value);
    notifyListeners();
  }

  /// Returns the unwanted ingredients map where keys are user-facing names
  /// and values are canonical tags.
  Map<String, String> _getUnwantedIngredientsMap() {
    final String? jsonString = _sharedPreferences.getString(
      _TAG_UNWANTED_INGREDIENTS,
    );
    if (jsonString?.isNotEmpty != true) {
      return <String, String>{};
    }
    try {
      final Map<String, dynamic> decoded =
          jsonDecode(jsonString!) as Map<String, dynamic>;
      return decoded.map(
        (String key, dynamic value) =>
            MapEntry<String, String>(key, value as String),
      );
    } catch (e) {
      return <String, String>{};
    }
  }

  /// Returns the unwanted ingredients map for a specific project.
  Map<String, String> _getUnwantedIngredientsMapForProject(
    PreferencesPageProjects project,
  ) {
    final String? jsonString = _sharedPreferences.getString(
      '${_TAG_UNWANTED_INGREDIENTS}_${project.projectKey}',
    );
    if (jsonString == null || jsonString.isEmpty) {
      return <String, String>{};
    }
    try {
      final Map<String, dynamic> decoded =
          jsonDecode(jsonString) as Map<String, dynamic>;
      return decoded.map(
        (String key, dynamic value) =>
            MapEntry<String, String>(key, value as String),
      );
    } catch (e) {
      return <String, String>{};
    }
  }

  /// Returns the list of canonical tags for unwanted ingredients.
  /// Use this when making API calls that require canonical tags.
  List<String> getUnwantedIngredientTags() {
    return _getUnwantedIngredientsMap().values.toList(growable: false);
  }

  /// Returns the list of canonical tags for unwanted ingredients for a specific project.
  List<String> getUnwantedIngredientTagsForProject(
    PreferencesPageProjects project,
  ) => _getUnwantedIngredientsMapForProject(project).values.toList();

  /// Returns the list of user-facing names for unwanted ingredients.
  /// Use this for display purposes.
  List<String> getUnwantedIngredients() {
    return _getUnwantedIngredientsMap().keys.toList(growable: false);
  }

  /// Returns the list of user-facing names for unwanted ingredients for a specific project.
  List<String> getUnwantedIngredientsForProject(
    PreferencesPageProjects project,
  ) => _getUnwantedIngredientsMapForProject(project).keys.toList();

  /// Sets the unwanted ingredients map.
  /// [ingredientsMap] is a map where keys are user-facing names and values are
  /// canonical tags.
  Future<void> setUnwantedIngredients(
    Map<String, String> ingredientsMap,
  ) async {
    await _sharedPreferences.setString(
      _TAG_UNWANTED_INGREDIENTS,
      jsonEncode(ingredientsMap),
    );
    notifyListeners();
  }

  /// Sets the unwanted ingredients map for a specific project.
  Future<void> setUnwantedIngredientsForProject(
    Map<String, String> ingredientsMap,
    PreferencesPageProjects project,
  ) async {
    await _sharedPreferences.setString(
      '${_TAG_UNWANTED_INGREDIENTS}_${project.projectKey}',
      jsonEncode(ingredientsMap),
    );
    notifyListeners();
  }

  bool get useFlashWithCamera =>
      _sharedPreferences.getBool(_TAG_USE_FLASH_WITH_CAMERA) ?? false;

  Future<void> setUseFlashWithCamera(bool useFlash) async {
    await _sharedPreferences.setBool(_TAG_USE_FLASH_WITH_CAMERA, useFlash);
    notifyListeners();
  }

  Future<void> setPlayCameraSound(bool playSound) async {
    await _sharedPreferences.setBool(_TAG_PLAY_CAMERA_SCAN_SOUND, playSound);
    notifyListeners();
  }

  bool get playCameraSound =>
      _sharedPreferences.getBool(_TAG_PLAY_CAMERA_SCAN_SOUND) ?? false;

  Future<void> setHapticFeedbackEnabled(bool enabled) async {
    await _sharedPreferences.setBool(_TAG_HAPTIC_FEEDBACK_IN_APP, enabled);
    notifyListeners();
  }

  bool get hapticFeedbackEnabled =>
      _sharedPreferences.getBool(_TAG_HAPTIC_FEEDBACK_IN_APP) ?? true;

  Future<void> setDevMode(int value) async {
    await _sharedPreferences.setInt(_TAG_DEV_MODE, value);
    notifyListeners();
  }

  int get devMode => _sharedPreferences.getInt(_TAG_DEV_MODE) ?? 0;

  Future<void> setDevModeString(String tag, String value) async {
    await _sharedPreferences.setString(tag, value);
    notifyListeners();
  }

  String? getDevModeString(String tag) => _sharedPreferences.getString(tag);

  Future<void> setActiveAttributeGroup(String value) async {
    await _sharedPreferences.setString(_TAG_ACTIVE_ATTRIBUTE_GROUP, value);
    notifyListeners();
  }

  String get activeAttributeGroup =>
      _sharedPreferences.getString(_TAG_ACTIVE_ATTRIBUTE_GROUP) ??
      AttributeGroup.ATTRIBUTE_GROUP_NUTRITIONAL_QUALITY;

  UserPictureSource get userPictureSource => UserPictureSource.fromString(
    _sharedPreferences.getString(_TAG_USER_PICTURE_SOURCE) ??
        UserPictureSource.defaultValue.tag,
  );

  Future<void> setUserPictureSource(UserPictureSource source) async {
    await _sharedPreferences.setString(_TAG_USER_PICTURE_SOURCE, source.tag);
    notifyListeners();
  }

  List<String> get userKnowledgePanelOrder =>
      _sharedPreferences.getStringList(_TAG_USER_KNOWLEDGE_PANEL_ORDER) ??
      <String>[];

  Future<void> setUserKnowledgePanelOrder(List<String> source) async {
    await _sharedPreferences.setStringList(
      _TAG_USER_KNOWLEDGE_PANEL_ORDER,
      source,
    );
    notifyListeners();
  }

  List<String> get taglineFeedDisplayedNews =>
      _sharedPreferences.getStringList(_TAG_TAGLINE_FEED_NEWS_DISPLAYED) ??
      <String>[];

  List<String> get taglineFeedClickedNews =>
      _sharedPreferences.getStringList(_TAG_TAGLINE_FEED_NEWS_CLICKED) ??
      <String>[];

  final Set<String> taglineFeedSessionImpressions = <String>{};
  final Set<String> taglineFeedSessionClicks = <String>{};

  // This method voluntarily does not notify listeners (not needed)
  Future<void> taglineFeedMarkNewsAsDisplayed(String ids) async {
    final List<String> displayedNews = taglineFeedDisplayedNews;
    final List<String> clickedNews = taglineFeedClickedNews;

    if (!displayedNews.contains(ids)) {
      displayedNews.add(ids);
      _sharedPreferences.setStringList(
        _TAG_TAGLINE_FEED_NEWS_DISPLAYED,
        displayedNews,
      );
    }

    if (clickedNews.contains(ids)) {
      clickedNews.remove(ids);
      _sharedPreferences.setStringList(
        _TAG_TAGLINE_FEED_NEWS_CLICKED,
        clickedNews,
      );
    }
  }

  // This method voluntarily does not notify listeners (not needed)
  Future<void> taglineFeedMarkNewsAsClicked(String ids) async {
    final List<String> displayedNews = taglineFeedDisplayedNews;
    final List<String> clickedNews = taglineFeedClickedNews;

    if (displayedNews.contains(ids)) {
      displayedNews.remove(ids);
      _sharedPreferences.setStringList(
        _TAG_TAGLINE_FEED_NEWS_DISPLAYED,
        displayedNews,
      );
    }

    if (!clickedNews.contains(ids)) {
      clickedNews.add(ids);
      _sharedPreferences.setStringList(
        _TAG_TAGLINE_FEED_NEWS_CLICKED,
        clickedNews,
      );
    }
  }

  DateTime? get donationAsksMutedUntil {
    final int? millis = _sharedPreferences.getInt(
      _TAG_DONATION_ASKS_MUTED_UNTIL,
    );
    return millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis);
  }

  Future<void> muteDonationAsks(Duration duration) async {
    await _sharedPreferences.setInt(
      _TAG_DONATION_ASKS_MUTED_UNTIL,
      DateTime.now().add(duration).millisecondsSinceEpoch,
    );
    notifyListeners();
  }

  bool donationAsksMuted(DateTime now) {
    final DateTime? mutedUntil = donationAsksMutedUntil;
    return mutedUntil != null && now.isBefore(mutedUntil);
  }

  /// This install's draw in 0..99, made once and kept.
  int getDonationTestBucket() {
    int? bucket = _sharedPreferences.getInt(_TAG_DONATION_TEST_BUCKET);
    if (bucket == null) {
      bucket = math.Random().nextInt(100);
      unawaited(_sharedPreferences.setInt(_TAG_DONATION_TEST_BUCKET, bucket));
    }
    return bucket;
  }

  DateTime? get donationStripHiddenUntil {
    final int? millis = _sharedPreferences.getInt(
      _TAG_DONATION_STRIP_HIDDEN_UNTIL,
    );
    return millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis);
  }

  Future<void> hideDonationStrip(Duration duration) async {
    await _sharedPreferences.setInt(
      _TAG_DONATION_STRIP_HIDDEN_UNTIL,
      DateTime.now().add(duration).millisecondsSinceEpoch,
    );
    notifyListeners();
  }

  bool donationStripHidden(DateTime now) {
    final DateTime? hiddenUntil = donationStripHiddenUntil;
    return hiddenUntil != null && now.isBefore(hiddenUntil);
  }

  int get productsLookedUpSinceAsk =>
      _sharedPreferences.getInt(_TAG_PRODUCTS_LOOKED_UP_SINCE_ASK) ?? 0;

  String? get lastCountedBarcode =>
      _sharedPreferences.getString(_TAG_LAST_COUNTED_BARCODE);

  DateTime? get lastReminderShownAt {
    final int? millis = _sharedPreferences.getInt(_TAG_LAST_REMINDER_SHOWN_AT);
    return millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis);
  }

  /// No-op for the barcode the page before it already counted. Both values
  /// are written before the first `await`, so a caller that reads them right
  /// after, without awaiting, already sees the new count and barcode.
  Future<void> countProductLookedUp(String barcode) async {
    if (barcode == lastCountedBarcode) {
      return;
    }
    final Future<bool> countSaved = _sharedPreferences.setInt(
      _TAG_PRODUCTS_LOOKED_UP_SINCE_ASK,
      productsLookedUpSinceAsk + 1,
    );
    final Future<bool> barcodeSaved = _sharedPreferences.setString(
      _TAG_LAST_COUNTED_BARCODE,
      barcode,
    );
    await countSaved;
    await barcodeSaved;
  }

  Future<void> markDonationReminderShown() async {
    await _sharedPreferences.setInt(
      _TAG_LAST_REMINDER_SHOWN_AT,
      DateTime.now().millisecondsSinceEpoch,
    );
    await _sharedPreferences.setInt(_TAG_PRODUCTS_LOOKED_UP_SINCE_ASK, 0);
  }

  bool showInputProductNameBanner() =>
      _sharedPreferences.getBool(_TAG_SHOW_BANNER_INPUT_PRODUCT_NAME) ?? true;

  Future<void> hideInputProductNameBanner() async {
    await _sharedPreferences.setBool(
      _TAG_SHOW_BANNER_INPUT_PRODUCT_NAME,
      false,
    );
    notifyListeners();
  }

  ProductType get latestProductType =>
      ProductType.fromOffTag(
        _sharedPreferences.getString(_TAG_LATEST_PRODUCT_TYPE),
      ) ??
      ProductType.food;

  set latestProductType(ProductType value) {
    unawaited(
      _sharedPreferences.setString(_TAG_LATEST_PRODUCT_TYPE, value.offTag),
    );
    notifyListeners();
  }

  List<ProductFooterActionBar> get productPageActions {
    final List<String>? actions = _sharedPreferences.getStringList(
      _TAG_PRODUCT_PAGE_ACTIONS,
    );

    if (actions == null) {
      return ProductFooterActionBar.defaultOrder();
    }

    return actions
        .map((String action) => ProductFooterActionBar.fromKey(action))
        .toList(growable: false);
  }

  Future<void> setProductPageActions(
    Iterable<ProductFooterActionBar> value,
  ) async {
    assert(!value.contains(ProductFooterActionBar.settings));
    await _sharedPreferences.setStringList(
      _TAG_PRODUCT_PAGE_ACTIONS,
      value
          .map((ProductFooterActionBar action) => action.key)
          .toList(growable: false),
    );
    notifyListeners();
  }

  void increaseLanguageUsage(OpenFoodFactsLanguage language) {
    final String? usage = _sharedPreferences.getString(_TAG_LANGUAGES_USAGE);
    final Map<String, int> languages;
    if (usage == null || usage.isEmpty) {
      languages = <String, int>{};
    } else {
      languages = Map<String, int>.from(jsonDecode(usage));
    }

    languages[language.code] = (languages[language.code] ?? 0) + 1;
    unawaited(
      _sharedPreferences.setString(_TAG_LANGUAGES_USAGE, jsonEncode(languages)),
    );
  }

  Map<String, int> get languagesUsage {
    final String? usage = _sharedPreferences.getString(_TAG_LANGUAGES_USAGE);
    if (usage == null || usage.isEmpty) {
      return <String, int>{};
    }
    return Map<String, int>.from(jsonDecode(usage));
  }

  List<String> get productPageTabs =>
      _sharedPreferences.getStringList(_TAG_PRODUCT_PAGE_TABS) ?? <String>[];

  Future<void> setProductPageTabs(List<String> value) async {
    await _sharedPreferences.setStringList(_TAG_PRODUCT_PAGE_TABS, value);
    notifyListeners();
  }

  ForMeAttributesFilterType? get forMeAttributesFilterType {
    final String? key = _sharedPreferences.getString(
      _TAG_PRODUCT_PAGE_FOR_ME_FILTER,
    );
    if (key?.isNotEmpty != true) {
      return null;
    }
    return ForMeAttributesFilterType.fromKey(key!);
  }

  Future<void> setForMeAttributesFilterType(
    ForMeAttributesFilterType filter,
  ) async {
    await _sharedPreferences.setString(
      _TAG_PRODUCT_PAGE_FOR_ME_FILTER,
      filter.key,
    );
    notifyListeners();
  }
}
