import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_aa.dart';
import 'app_localizations_af.dart';
import 'app_localizations_ak.dart';
import 'app_localizations_am.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_as.dart';
import 'app_localizations_az.dart';
import 'app_localizations_be.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bm.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_bo.dart';
import 'app_localizations_br.dart';
import 'app_localizations_bs.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_ce.dart';
import 'app_localizations_co.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_cv.dart';
import 'app_localizations_cy.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_eo.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_eu.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fo.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ga.dart';
import 'app_localizations_gd.dart';
import 'app_localizations_gl.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_ha.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_ht.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_hy.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ii.dart';
import 'app_localizations_is.dart';
import 'app_localizations_it.dart';
import 'app_localizations_iu.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_jv.dart';
import 'app_localizations_ka.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_km.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ku.dart';
import 'app_localizations_kw.dart';
import 'app_localizations_ky.dart';
import 'app_localizations_la.dart';
import 'app_localizations_lb.dart';
import 'app_localizations_lo.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_mg.dart';
import 'app_localizations_mi.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mn.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_mt.dart';
import 'app_localizations_my.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_nn.dart';
import 'app_localizations_no.dart';
import 'app_localizations_nr.dart';
import 'app_localizations_oc.dart';
import 'app_localizations_or.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_qu.dart';
import 'app_localizations_rm.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sa.dart';
import 'app_localizations_sc.dart';
import 'app_localizations_sd.dart';
import 'app_localizations_sg.dart';
import 'app_localizations_si.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sn.dart';
import 'app_localizations_so.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_ss.dart';
import 'app_localizations_st.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_tg.dart';
import 'app_localizations_th.dart';
import 'app_localizations_ti.dart';
import 'app_localizations_tl.dart';
import 'app_localizations_tn.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ts.dart';
import 'app_localizations_tt.dart';
import 'app_localizations_tw.dart';
import 'app_localizations_ty.dart';
import 'app_localizations_ug.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_uz.dart';
import 'app_localizations_ve.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_wa.dart';
import 'app_localizations_wo.dart';
import 'app_localizations_xh.dart';
import 'app_localizations_yi.dart';
import 'app_localizations_yo.dart';
import 'app_localizations_zh.dart';
import 'app_localizations_zu.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('aa'),
    Locale('af'),
    Locale('ak'),
    Locale('am'),
    Locale('ar'),
    Locale('as'),
    Locale('az'),
    Locale('be'),
    Locale('bg'),
    Locale('bm'),
    Locale('bn'),
    Locale('bo'),
    Locale('br'),
    Locale('bs'),
    Locale('ca'),
    Locale('ce'),
    Locale('co'),
    Locale('cs'),
    Locale('cv'),
    Locale('cy'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('eo'),
    Locale('es'),
    Locale('et'),
    Locale('eu'),
    Locale('fa'),
    Locale('fi'),
    Locale('fo'),
    Locale('fr'),
    Locale('ga'),
    Locale('gd'),
    Locale('gl'),
    Locale('gu'),
    Locale('ha'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('ht'),
    Locale('hu'),
    Locale('hy'),
    Locale('id'),
    Locale('ii'),
    Locale('is'),
    Locale('it'),
    Locale('iu'),
    Locale('ja'),
    Locale('jv'),
    Locale('ka'),
    Locale('kk'),
    Locale('km'),
    Locale('kn'),
    Locale('ko'),
    Locale('ku'),
    Locale('kw'),
    Locale('ky'),
    Locale('la'),
    Locale('lb'),
    Locale('lo'),
    Locale('lt'),
    Locale('lv'),
    Locale('mg'),
    Locale('mi'),
    Locale('ml'),
    Locale('mn'),
    Locale('mr'),
    Locale('ms'),
    Locale('mt'),
    Locale('my'),
    Locale('nb'),
    Locale('ne'),
    Locale('nl'),
    Locale('nn'),
    Locale('no'),
    Locale('nr'),
    Locale('oc'),
    Locale('or'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('qu'),
    Locale('rm'),
    Locale('ro'),
    Locale('ru'),
    Locale('sa'),
    Locale('sc'),
    Locale('sd'),
    Locale('sg'),
    Locale('si'),
    Locale('sk'),
    Locale('sl'),
    Locale('sn'),
    Locale('so'),
    Locale('sq'),
    Locale('sr'),
    Locale('ss'),
    Locale('st'),
    Locale('sv'),
    Locale('sw'),
    Locale('ta'),
    Locale('te'),
    Locale('tg'),
    Locale('th'),
    Locale('ti'),
    Locale('tl'),
    Locale('tn'),
    Locale('tr'),
    Locale('ts'),
    Locale('tt'),
    Locale('tw'),
    Locale('ty'),
    Locale('ug'),
    Locale('uk'),
    Locale('ur'),
    Locale('uz'),
    Locale('ve'),
    Locale('vi'),
    Locale('wa'),
    Locale('wo'),
    Locale('xh'),
    Locale('yi'),
    Locale('yo'),
    Locale('zh'),
    Locale('zh', 'CN'),
    Locale('zu'),
  ];

  /// No description provided for @app_name.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts'**
  String get app_name;

  /// No description provided for @open_prices.
  ///
  /// In en, this message translates to:
  /// **'Open Prices'**
  String get open_prices;

  /// Separator just before a colon (':'). Probably only populated in French and empty in other languages.
  ///
  /// In en, this message translates to:
  /// **''**
  String get sep;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// Generic edit button label
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @account_delete_message.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account?\nIf there is a specific reason, please share below'**
  String get account_delete_message;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @okay.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get okay;

  /// Button label: Validate the input
  ///
  /// In en, this message translates to:
  /// **'Validate'**
  String get validate;

  /// An action to create
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @applyButtonText.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyButtonText;

  /// A label on a button that says 'Next', pressing the button takes the user to the next screen.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next_label;

  /// A label on a button that says 'Continue', pressing the button takes the user to the next screen.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue_label;

  /// A label on a button that says 'Exit', pressing the button takes the user to the next screen.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exit_label;

  /// A label on a button that says 'Previous', pressing the button takes the user to the previous screen.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous_label;

  /// No description provided for @go_back_to_top.
  ///
  /// In en, this message translates to:
  /// **'Go back to top'**
  String get go_back_to_top;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @save_confirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to save?'**
  String get save_confirmation;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// 'Ignore' button. Typical use case in combination with 'OK' and 'Cancel' buttons.
  ///
  /// In en, this message translates to:
  /// **'Ignore'**
  String get ignore;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// 'Calculate' button. Typical use case: the user inputs data then clicks on the 'calculate' button.
  ///
  /// In en, this message translates to:
  /// **'Calculate'**
  String get calculate;

  /// Button label, clicking on the button will reset user's food preferences.
  ///
  /// In en, this message translates to:
  /// **'Reset food preferences'**
  String get reset_food_prefs;

  /// Title for the introduction page of the food preferences wizard
  ///
  /// In en, this message translates to:
  /// **'Personalise the app'**
  String get food_preferences_page_title_introduction;

  /// Title for the diets page of the food preferences wizard
  ///
  /// In en, this message translates to:
  /// **'Diets'**
  String get food_preferences_page_title_diets;

  /// Title for the allergies page of the food preferences wizard
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get food_preferences_page_title_allergies;

  /// Title for the unwanted foods page of the food preferences wizard
  ///
  /// In en, this message translates to:
  /// **'What I don\'t eat'**
  String get food_preferences_page_title_unwanted_foods;

  /// Title for the foods to avoid page of the food preferences wizard
  ///
  /// In en, this message translates to:
  /// **'What I prefer to avoid'**
  String get food_preferences_page_title_foods_to_avoid;

  /// Title for the environment preferences page of the food preferences wizard
  ///
  /// In en, this message translates to:
  /// **'Environmental preferences'**
  String get food_preferences_page_title_environment;

  /// Title for the summary/confirmation page of the food preferences wizard
  ///
  /// In en, this message translates to:
  /// **'Profile ready'**
  String get food_preferences_page_title_summary;

  /// Step number prefix shown before the page title in the food preferences wizard
  ///
  /// In en, this message translates to:
  /// **'Step {stepNumber}: '**
  String food_preferences_step_prefix(int stepNumber);

  /// Text shown when no preferences are selected in a category on the summary page
  ///
  /// In en, this message translates to:
  /// **'No selection'**
  String get food_preferences_no_selection;

  /// Text shown when a preference category has no attributes available
  ///
  /// In en, this message translates to:
  /// **'No attributes available for this category.'**
  String get food_preferences_empty_state;

  /// Error message shown when the food preferences fail to load from the server
  ///
  /// In en, this message translates to:
  /// **'Failed to load preferences. Please check your Internet connection.'**
  String get food_preferences_error_loading;

  /// Description text shown at the top of the preferences summary page
  ///
  /// In en, this message translates to:
  /// **'Here is your profile:'**
  String get food_preferences_summary_description;

  /// Description shown on the introduction page of the food preferences wizard.
  ///
  /// In en, this message translates to:
  /// **'In the following steps, you can **personalise the app** by indicating your preferences:'**
  String get food_preferences_introduction_description;

  /// Description for the diets page of the food preferences wizard
  ///
  /// In en, this message translates to:
  /// **'Select the diets you follow to personalise your recommendations.'**
  String get food_preferences_page_description_diets;

  /// Description for the allergies page of the food preferences wizard
  ///
  /// In en, this message translates to:
  /// **'Select the allergens you need to avoid for your food safety.'**
  String get food_preferences_page_description_allergies;

  /// Description for the unwanted foods page of the food preferences wizard
  ///
  /// In en, this message translates to:
  /// **'Indicate the foods or ingredients you don\'t eat.'**
  String get food_preferences_page_description_unwanted_foods;

  /// Description for the foods to avoid page of the food preferences wizard
  ///
  /// In en, this message translates to:
  /// **'Select the foods you prefer to avoid without it being a strict prohibition.'**
  String get food_preferences_page_description_foods_to_avoid;

  /// Description for the environment preferences page of the food preferences wizard
  ///
  /// In en, this message translates to:
  /// **'Indicate your environmental preferences for more sustainable recommendations.'**
  String get food_preferences_page_description_environment;

  /// Hint text for the search field when adding unwanted ingredients in food preferences
  ///
  /// In en, this message translates to:
  /// **'Search for ingredients'**
  String get food_preferences_search_ingredients_hint;

  /// Snackbar message shown when user tries to add an ingredient that is already in the list
  ///
  /// In en, this message translates to:
  /// **'Ingredient already added'**
  String get food_preferences_ingredient_already_added;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get error;

  /// No description provided for @error_occurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get error_occurred;

  /// No description provided for @featureInProgress.
  ///
  /// In en, this message translates to:
  /// **'We\'re still working on this feature, stay tuned'**
  String get featureInProgress;

  /// No description provided for @label_web.
  ///
  /// In en, this message translates to:
  /// **'View on the web'**
  String get label_web;

  /// No description provided for @learnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get learnMore;

  /// Short label for product list view: the compatibility of that product with your preferences is unknown
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// Label for product page regarding product compatibility with the user preferences: very good match
  ///
  /// In en, this message translates to:
  /// **'Very good match'**
  String get match_very_good;

  /// Label for product page regarding product compatibility with the user preferences: good match
  ///
  /// In en, this message translates to:
  /// **'Good match'**
  String get match_good;

  /// Label for product page regarding product compatibility with the user preferences: poor match
  ///
  /// In en, this message translates to:
  /// **'Poor match'**
  String get match_poor;

  /// Label for product page regarding product compatibility with the user preferences: may not match
  ///
  /// In en, this message translates to:
  /// **'May not match\n'**
  String get match_may_not;

  /// Label for product page regarding product compatibility with the user preferences: does not match
  ///
  /// In en, this message translates to:
  /// **'Does not match'**
  String get match_does_not;

  /// Label for product page regarding product compatibility with the user preferences: unknown match
  ///
  /// In en, this message translates to:
  /// **'Unknown match'**
  String get match_unknown;

  /// Short label for product list view regarding product compatibility with the user preferences: very good match
  ///
  /// In en, this message translates to:
  /// **'Very good match'**
  String get match_short_very_good;

  /// Short label for product list view regarding product compatibility with the user preferences: good match
  ///
  /// In en, this message translates to:
  /// **'Good match'**
  String get match_short_good;

  /// Short label for product list view regarding product compatibility with the user preferences: poor match
  ///
  /// In en, this message translates to:
  /// **'Poor match'**
  String get match_short_poor;

  /// Short label for product list view regarding product compatibility with the user preferences: may not match
  ///
  /// In en, this message translates to:
  /// **'May not match\n'**
  String get match_short_may_not;

  /// Short label for product list view regarding product compatibility with the user preferences: does not match
  ///
  /// In en, this message translates to:
  /// **'Does not match'**
  String get match_short_does_not;

  /// Short label for product list view regarding product compatibility with the user preferences: unknown match
  ///
  /// In en, this message translates to:
  /// **'Unknown match'**
  String get match_short_unknown;

  /// No description provided for @licenses.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get licenses;

  /// Looking for: BARCODE
  ///
  /// In en, this message translates to:
  /// **'Looking for'**
  String get looking_for;

  /// No description provided for @welcomeToOpenFoodFacts.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Open Food Facts'**
  String get welcomeToOpenFoodFacts;

  /// Description of Open Food Facts organization.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts is a global non-profit powered by local communities.'**
  String get whatIsOff;

  /// Description of what a user can use the product data for.
  ///
  /// In en, this message translates to:
  /// **'See the food data relevant to your preferences.'**
  String get productDataUtility;

  /// Description of what a user can use the health data in a product for.
  ///
  /// In en, this message translates to:
  /// **'Choose foods that are good for you.'**
  String get healthCardUtility;

  /// Description of what a user can use the Eco data in a product for.
  ///
  /// In en, this message translates to:
  /// **'Choose foods that are good for the planet.'**
  String get ecoCardUtility;

  /// No description provided for @server_error_open_new_issue.
  ///
  /// In en, this message translates to:
  /// **'No server response! You may open an issue with the following link.'**
  String get server_error_open_new_issue;

  /// No description provided for @sign_in_text.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your Open Food Facts account to save your contributions'**
  String get sign_in_text;

  /// No description provided for @incorrect_credentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect username or password.'**
  String get incorrect_credentials;

  /// No description provided for @password_lost_incorrect_credentials.
  ///
  /// In en, this message translates to:
  /// **'This email or username doesn\'t exist. Please check your credentials.'**
  String get password_lost_incorrect_credentials;

  /// No description provided for @password_lost_server_unavailable.
  ///
  /// In en, this message translates to:
  /// **'We are currently experiencing slowdowns on our servers and we apologise for it. Please try again later.'**
  String get password_lost_server_unavailable;

  /// Text field hint: unified name for either username or e-mail address
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// Error message when trying to log in without network
  ///
  /// In en, this message translates to:
  /// **'Network is unreachable'**
  String get login_result_type_server_unreachable;

  /// Error message when trying to log in and the server does not answer correctly
  ///
  /// In en, this message translates to:
  /// **'Problem on the server. Please try later.'**
  String get login_result_type_server_issue;

  /// No description provided for @login_page_username_or_email.
  ///
  /// In en, this message translates to:
  /// **'Please enter username or e-mail'**
  String get login_page_username_or_email;

  /// No description provided for @login_page_password_error_empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get login_page_password_error_empty;

  /// Button label: Opens a page where a new user can register
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get create_account;

  /// Button label: For sign in
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get sign_in;

  /// Error message: for some features like product edits you need to be signed in
  ///
  /// In en, this message translates to:
  /// **'For that feature we need you to sign in.'**
  String get sign_in_mandatory;

  /// label for a tile that is on the contribute tile
  ///
  /// In en, this message translates to:
  /// **'Help improve Open Food Facts in your country'**
  String get help_improve_country;

  /// Button label: For sign out
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get sign_out;

  /// Pop up title: Reassuring if the user really want to sign out
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out?'**
  String get sign_out_confirmation;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Button label: Opens a page where a password reset e-mail can be requested
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get forgot_password;

  /// No description provided for @forgot_password_question.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgot_password_question;

  /// Button label: For to show your account
  ///
  /// In en, this message translates to:
  /// **'View profile'**
  String get view_profile;

  /// Forgot password page title
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get reset_password;

  /// No description provided for @reset_password_explanation_text.
  ///
  /// In en, this message translates to:
  /// **'In case of a forgotten password, enter your username or e-mail address to receive instructions for a password reset. Also, remember to check the Spam folder.'**
  String get reset_password_explanation_text;

  /// Text field hint for password reset
  ///
  /// In en, this message translates to:
  /// **'Username or e-mail'**
  String get username_or_email;

  /// No description provided for @reset_password_done.
  ///
  /// In en, this message translates to:
  /// **'An e-mail with a link to reset your password has been sent to the e-mail address associated with your account. Also check your spam'**
  String get reset_password_done;

  /// Button label: Submit the password reset e-mail request
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get send_reset_password_mail;

  /// Error when a required text field is empty
  ///
  /// In en, this message translates to:
  /// **'Please enter some text'**
  String get enter_some_text;

  /// Header
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get sign_up_page_title;

  /// Button for signing up
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get sign_up_page_action_button;

  /// Progress indicator dialog during the actual signing up process
  ///
  /// In en, this message translates to:
  /// **'Signing up…'**
  String get sign_up_page_action_doing_it;

  /// No description provided for @sign_up_page_action_ok.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! Your account has just been created.'**
  String get sign_up_page_action_ok;

  /// No description provided for @sign_up_page_display_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sign_up_page_display_name_hint;

  /// No description provided for @sign_up_page_display_name_error_empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter the display name you want to use'**
  String get sign_up_page_display_name_error_empty;

  /// No description provided for @sign_up_page_email_hint.
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get sign_up_page_email_hint;

  /// No description provided for @sign_up_page_email_error_empty.
  ///
  /// In en, this message translates to:
  /// **'E-mail is required'**
  String get sign_up_page_email_error_empty;

  /// No description provided for @sign_up_page_email_error_invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid e-mail'**
  String get sign_up_page_email_error_invalid;

  /// No description provided for @sign_up_page_username_hint.
  ///
  /// In en, this message translates to:
  /// **'Username: Publicly visible'**
  String get sign_up_page_username_hint;

  /// No description provided for @sign_up_page_username_error_empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a username'**
  String get sign_up_page_username_error_empty;

  /// No description provided for @sign_up_page_username_error_invalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid username'**
  String get sign_up_page_username_error_invalid;

  /// No description provided for @sign_up_page_username_description.
  ///
  /// In en, this message translates to:
  /// **'Username cannot contain spaces, caps or special characters.'**
  String get sign_up_page_username_description;

  /// No description provided for @sign_up_page_username_length_invalid.
  ///
  /// In en, this message translates to:
  /// **'Username cannot exceed {value} characters'**
  String sign_up_page_username_length_invalid(int value);

  /// No description provided for @sign_up_page_password_hint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get sign_up_page_password_hint;

  /// No description provided for @sign_up_page_password_error_empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get sign_up_page_password_error_empty;

  /// No description provided for @sign_up_page_password_error_invalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid password (at least 6 characters)'**
  String get sign_up_page_password_error_invalid;

  /// No description provided for @sign_up_page_confirm_password_hint.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get sign_up_page_confirm_password_hint;

  /// No description provided for @sign_up_page_confirm_password_error_empty.
  ///
  /// In en, this message translates to:
  /// **'Please confirm the password'**
  String get sign_up_page_confirm_password_error_empty;

  /// No description provided for @sign_up_page_confirm_password_error_invalid.
  ///
  /// In en, this message translates to:
  /// **'Passwords don\'t match'**
  String get sign_up_page_confirm_password_error_invalid;

  /// I agree to the Open Food Facts is followed by sign_up_page_terms_text
  ///
  /// In en, this message translates to:
  /// **'I agree to the Open Food Facts'**
  String get sign_up_page_agree_text;

  /// terms of use and contribution is preceded by sign_up_page_agree_text
  ///
  /// In en, this message translates to:
  /// **'terms of use and contribution'**
  String get sign_up_page_terms_text;

  /// Please insert the right url from the website here.
  ///
  /// In en, this message translates to:
  /// **'https://donate.openfoodfacts.org/'**
  String get donate_url;

  /// Error message: You have to agree to the terms-of-use (A checkbox to do so is above this error message)
  ///
  /// In en, this message translates to:
  /// **'When creating an account, agreeing to the Terms of Use is mandatory, however, anonymous contributions can still be made through the app'**
  String get sign_up_page_agree_error_invalid;

  /// No description provided for @sign_up_page_producer_checkbox.
  ///
  /// In en, this message translates to:
  /// **'I am a food producer'**
  String get sign_up_page_producer_checkbox;

  /// No description provided for @sign_up_page_producer_hint.
  ///
  /// In en, this message translates to:
  /// **'Producer/brand'**
  String get sign_up_page_producer_hint;

  /// No description provided for @sign_up_page_producer_error_empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a producer or a brand name'**
  String get sign_up_page_producer_error_empty;

  /// No description provided for @sign_up_page_subscribe_checkbox.
  ///
  /// In en, this message translates to:
  /// **'I\'d like to subscribe to the Open Food Facts newsletter (You can unsubscribe from it at any time)'**
  String get sign_up_page_subscribe_checkbox;

  /// No description provided for @sign_up_page_user_name_already_used.
  ///
  /// In en, this message translates to:
  /// **'The user name already exists, please choose another username.'**
  String get sign_up_page_user_name_already_used;

  /// No description provided for @sign_up_page_email_already_exists.
  ///
  /// In en, this message translates to:
  /// **'already exists, login to the account or try with another email.'**
  String get sign_up_page_email_already_exists;

  /// No description provided for @sign_up_page_provide_valid_email.
  ///
  /// In en, this message translates to:
  /// **'Please provide a valid email address.'**
  String get sign_up_page_provide_valid_email;

  /// No description provided for @sign_up_page_server_busy.
  ///
  /// In en, this message translates to:
  /// **'We are deeply sorry, we have some technical difficulties to create your account. Please try again later.'**
  String get sign_up_page_server_busy;

  /// The title of the Settings page
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// The name of the darkmode on off switch
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get darkmode;

  /// Indicator inside the darkmode switch (dark)
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkmode_dark;

  /// Indicator inside the darkmode switch (light)
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get darkmode_light;

  /// Indicator inside the darkmode switch (system default)
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get darkmode_system_default;

  /// No description provided for @thanks_for_contributing.
  ///
  /// In en, this message translates to:
  /// **'Thanks for contributing!'**
  String get thanks_for_contributing;

  /// Button label: Opens a pop up window where all contributors of this app are shown
  ///
  /// In en, this message translates to:
  /// **'They are building the app'**
  String get contributors_label;

  /// Dialog title: A list of all contributors of this app
  ///
  /// In en, this message translates to:
  /// **'Contributors'**
  String get contributors_dialog_title;

  /// The user id of the contributor.
  ///
  /// In en, this message translates to:
  /// **'Contributor: {name}'**
  String contributors_dialog_entry_description(Object name);

  /// Button description for accessibility purposes to explain what the Contributors button do
  ///
  /// In en, this message translates to:
  /// **'A list of all contributors of this app'**
  String get contributors_description;

  /// Button label: Opens a pop up window where all ways to get support are shown
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @support_join_slack.
  ///
  /// In en, this message translates to:
  /// **'Ask for help in our Slack channel'**
  String get support_join_slack;

  /// No description provided for @support_via_forum.
  ///
  /// In en, this message translates to:
  /// **'Ask for help on our forum'**
  String get support_via_forum;

  /// No description provided for @support_via_email.
  ///
  /// In en, this message translates to:
  /// **'Send us an e-mail'**
  String get support_via_email;

  /// No description provided for @support_via_email_include_logs_dialog_title.
  ///
  /// In en, this message translates to:
  /// **'Send app logs?'**
  String get support_via_email_include_logs_dialog_title;

  /// No description provided for @support_via_email_include_logs_dialog_body.
  ///
  /// In en, this message translates to:
  /// **'Do you wish to include application logs in attachment to your email?'**
  String get support_via_email_include_logs_dialog_body;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get termsOfUse;

  /// A link to open the legal notices on the website
  ///
  /// In en, this message translates to:
  /// **'Legal notices'**
  String get legalNotices;

  /// A link to open the privacy policy on the website
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacy_policy;

  /// Button label: Opens a pop up window which shows information about the app
  ///
  /// In en, this message translates to:
  /// **'About this app'**
  String get about_this_app;

  /// Button label: Shows multiple ways how users can contribute to OFF
  ///
  /// In en, this message translates to:
  /// **'Contribute'**
  String get contribute;

  /// Button label + page title: Ways to help
  ///
  /// In en, this message translates to:
  /// **'Software development'**
  String get contribute_sw_development;

  /// No description provided for @contribute_develop_text.
  ///
  /// In en, this message translates to:
  /// **'The code for every Open Food Facts product is available on GitHub. You are welcome to reuse the code (it\'s open source) and help us improve it, for everyone, on all the planet.'**
  String get contribute_develop_text;

  /// No description provided for @contribute_develop_text_2.
  ///
  /// In en, this message translates to:
  /// **'You can join the Open Food Facts Slack chatroom which is the preferred way to ask questions.'**
  String get contribute_develop_text_2;

  /// No description provided for @contribute_develop_dev_mode_title.
  ///
  /// In en, this message translates to:
  /// **'DEV Mode?'**
  String get contribute_develop_dev_mode_title;

  /// No description provided for @contribute_develop_dev_mode_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Activate the DEV Mode'**
  String get contribute_develop_dev_mode_subtitle;

  /// No description provided for @contribute_donate_title.
  ///
  /// In en, this message translates to:
  /// **'Donate'**
  String get contribute_donate_title;

  /// No description provided for @contribute_donate_header.
  ///
  /// In en, this message translates to:
  /// **'Donate to Open Food Facts'**
  String get contribute_donate_header;

  /// No description provided for @contribute_enroll_alpha_warning.
  ///
  /// In en, this message translates to:
  /// **'Please acknowledge that with the internal alpha version, complete loss of data is possible, and the app may become unusable at any time !'**
  String get contribute_enroll_alpha_warning;

  /// Button label: Shows a list of products which aren't completed
  ///
  /// In en, this message translates to:
  /// **'Products to be completed'**
  String get contribute_improve_ProductsToBeCompleted;

  /// Button label + page title: Ways to improve the database
  ///
  /// In en, this message translates to:
  /// **'Improving'**
  String get contribute_improve_header;

  /// No description provided for @contribute_improve_text.
  ///
  /// In en, this message translates to:
  /// **'The database is the core of the project. It\'s easy and very quick to help. You can download the mobile app for your phone, and start adding or improving products.\n\nOn the other hand, Open Food Facts website offers many ways to contribute: '**
  String get contribute_improve_text;

  /// Button label + pop up window title: Shows information about helping by translating
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get contribute_translate_header;

  /// label for a tile that is on the contribute page linking to the Data Quality wiki page
  ///
  /// In en, this message translates to:
  /// **'Data Quality'**
  String get contribute_data_quality;

  /// Button label: Opens the Crowdin translation portal
  ///
  /// In en, this message translates to:
  /// **'Start Translating'**
  String get contribute_translate_link_text;

  /// No description provided for @contribute_translate_text.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts is a global project, containing products from more than 160 countries. Open Food Facts is translated into dozens of languages, with constantly evolving content.'**
  String get contribute_translate_text;

  /// No description provided for @contribute_translate_text_2.
  ///
  /// In en, this message translates to:
  /// **'Translations is one of the key tasks of the project'**
  String get contribute_translate_text_2;

  /// No description provided for @contribute_join_skill_pool.
  ///
  /// In en, this message translates to:
  /// **'Contribute your skills to Open Food Facts. Join the skill pool!'**
  String get contribute_join_skill_pool;

  /// No description provided for @contribute_share_header.
  ///
  /// In en, this message translates to:
  /// **'Share Open Food Facts with your friends'**
  String get contribute_share_header;

  /// Content that will be shared, don't forget to include the URL
  ///
  /// In en, this message translates to:
  /// **'I wanted to let you know about the app I\'ve been using, Open Food Facts, which allows you to get the health and environmental impacts of your food, in a personalised way. It works by scanning the barcodes on the packaging. Finally it\'s free, does not require registration, and you can even help increase the number of products deciphered. Here\'s the link to get it for your phone: https://openfoodfacts.app'**
  String get contribute_share_content;

  /// Label for option to contribute prices using GDPR export from loyalty cards
  ///
  /// In en, this message translates to:
  /// **'Contribute prices by requesting a GDPR export of your loyalty cards data'**
  String get contribute_prices_gdpr;

  /// Button label shown on a product, clicking the button opens a card with unanswered product questions, users can answer these to contribute to Open Food Facts and gain rewards.
  ///
  /// In en, this message translates to:
  /// **'Tap here to answer questions'**
  String get tap_to_answer;

  /// Hint for accessibility readers to answer Robotoff questions.
  ///
  /// In en, this message translates to:
  /// **'Tap here to answer questions about this product'**
  String get tap_to_answer_hint;

  /// Hint for accessibility readers while Robotoff questions are loaded
  ///
  /// In en, this message translates to:
  /// **'Please wait while questions about this product are loaded'**
  String get robotoff_questions_loading_hint;

  /// Dialog shown to users after they have answered a question, while the answer is being saved in the BE.
  ///
  /// In en, this message translates to:
  /// **'Saving your answer'**
  String get saving_answer;

  /// Button description shown on a product, clicking the button opens a card with unanswered product questions, users can answer these to contribute to Open Food Facts.
  ///
  /// In en, this message translates to:
  /// **'Become an actor of food transparency'**
  String get contribute_to_get_rewards;

  /// No description provided for @question_sign_in_text.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your Open Food Facts account to get credit for your contributions'**
  String get question_sign_in_text;

  /// No description provided for @question_yes_button_accessibility_value.
  ///
  /// In en, this message translates to:
  /// **'Answer with yes'**
  String get question_yes_button_accessibility_value;

  /// No description provided for @question_no_button_accessibility_value.
  ///
  /// In en, this message translates to:
  /// **'Answer with no'**
  String get question_no_button_accessibility_value;

  /// No description provided for @question_skip_button_accessibility_value.
  ///
  /// In en, this message translates to:
  /// **'Skip this question'**
  String get question_skip_button_accessibility_value;

  /// No description provided for @tap_to_edit_search.
  ///
  /// In en, this message translates to:
  /// **'Tap to edit search'**
  String get tap_to_edit_search;

  /// Page title: Page where the ranking preferences can be changed
  ///
  /// In en, this message translates to:
  /// **'My preferences'**
  String get myPreferences;

  /// The Message to be displayed if the user does not have an account and wants to contribute
  ///
  /// In en, this message translates to:
  /// **'Create your account and join the Open Food Facts community to help build food knowledge all over the world!'**
  String get account_create_message;

  /// Join which is actually Signup
  ///
  /// In en, this message translates to:
  /// **'Join us'**
  String get join_us;

  /// No description provided for @myPreferences_profile_title.
  ///
  /// In en, this message translates to:
  /// **'Your Profile'**
  String get myPreferences_profile_title;

  /// No description provided for @myPreferences_profile_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your Open Food Facts contributor account.'**
  String get myPreferences_profile_subtitle;

  /// No description provided for @myPreferences_settings_title.
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get myPreferences_settings_title;

  /// No description provided for @myPreferences_settings_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Dark mode, Languages…'**
  String get myPreferences_settings_subtitle;

  /// No description provided for @myPreferences_not_configured_yet.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t set any preference yet.'**
  String get myPreferences_not_configured_yet;

  /// No description provided for @myPreferences_food_title.
  ///
  /// In en, this message translates to:
  /// **'Food Preferences'**
  String get myPreferences_food_title;

  /// No description provided for @myPreferences_food_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what information about food matters most to you.'**
  String get myPreferences_food_subtitle;

  /// No description provided for @myPreferences_food_compatibility_explainer.
  ///
  /// In en, this message translates to:
  /// **'Choose what information about food matters most to you, in order to rank food according to your preferences, see the information you care about first, and get a compatibility summary.'**
  String get myPreferences_food_compatibility_explainer;

  /// Privacy reassurance, shown next to a lock icon under the food preferences explanation, both in the onboarding and in the food preferences page
  ///
  /// In en, this message translates to:
  /// **'Those food preferences stay on your device, and are not associated with your Open Food Facts contributor account if you have one.'**
  String get myPreferences_food_privacy;

  /// No description provided for @myPreferences_beauty_title.
  ///
  /// In en, this message translates to:
  /// **'Preferences for cosmetics'**
  String get myPreferences_beauty_title;

  /// No description provided for @myPreferences_beauty_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what information about cosmetics products matters most to you.'**
  String get myPreferences_beauty_subtitle;

  /// No description provided for @myPreferences_product_title.
  ///
  /// In en, this message translates to:
  /// **'Preferences for other products'**
  String get myPreferences_product_title;

  /// No description provided for @myPreferences_product_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what information about other products matters most to you.'**
  String get myPreferences_product_subtitle;

  /// No description provided for @myPreferences_pet_food_title.
  ///
  /// In en, this message translates to:
  /// **'Preferences for pet food'**
  String get myPreferences_pet_food_title;

  /// No description provided for @myPreferences_pet_food_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what information about pet food matters most to you.'**
  String get myPreferences_pet_food_subtitle;

  /// Pop up title: Reassuring if the food preferences should really be reset
  ///
  /// In en, this message translates to:
  /// **'Reset your food preferences?'**
  String get confirmResetPreferences;

  /// Message of the bottom sheet asking if the food preferences should really be reset
  ///
  /// In en, this message translates to:
  /// **'All your choices will go back to their default importance.'**
  String get confirmResetPreferences_message;

  /// Button of the bottom sheet asking if the food preferences should really be reset: close it without resetting
  ///
  /// In en, this message translates to:
  /// **'Keep my preferences'**
  String get confirmResetPreferences_keep;

  /// When you press this button, all products (in list or category) are sorted according to your preferences.
  ///
  /// In en, this message translates to:
  /// **'My personalised ranking'**
  String get myPersonalizedRanking;

  /// No description provided for @ranking_tab_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get ranking_tab_all;

  /// No description provided for @ranking_subtitle_match_yes.
  ///
  /// In en, this message translates to:
  /// **'A great match for you'**
  String get ranking_subtitle_match_yes;

  /// No description provided for @ranking_subtitle_match_no.
  ///
  /// In en, this message translates to:
  /// **'Very poor match'**
  String get ranking_subtitle_match_no;

  /// No description provided for @ranking_subtitle_match_maybe.
  ///
  /// In en, this message translates to:
  /// **'Unknown match'**
  String get ranking_subtitle_match_maybe;

  /// Action button label: Refresh the list with your new preferences
  ///
  /// In en, this message translates to:
  /// **'Refresh the list with your new preferences'**
  String get refresh_with_new_preferences;

  /// Snackbar title: Shows that the modified settings have been applied
  ///
  /// In en, this message translates to:
  /// **'Reloaded with your new preferences'**
  String get reloaded_with_new_preferences;

  /// BottomNavigationBarLabel: For the profile and personal preferences page
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get profile_navbar_label;

  /// BottomNavigationBarLabel: For the scanning of products
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan_navbar_label;

  /// BottomNavigationBarLabel: For the history and compare mode
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history_navbar_label;

  /// BottomNavigationBarLabel: For the lists
  ///
  /// In en, this message translates to:
  /// **'Lists'**
  String get list_navbar_label;

  /// From a product list, there's a category filter: this is its title
  ///
  /// In en, this message translates to:
  /// **'Filter by category'**
  String get category;

  /// Top meta-entry on a category filter
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get category_all;

  /// No description provided for @category_search.
  ///
  /// In en, this message translates to:
  /// **'(category search)'**
  String get category_search;

  /// A button that opens a menu where you can filter within categories. Juices => Apple juices/Orange juices
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// Page title: List type: Products in the scan session
  ///
  /// In en, this message translates to:
  /// **'Products from the Scan screen'**
  String get scan;

  /// Page title: List type: Products in the whole scan history
  ///
  /// In en, this message translates to:
  /// **'Scan history'**
  String get scan_history;

  /// Hint text of a search text input field
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Help text of a search text input field. Please respect the line break.
  ///
  /// In en, this message translates to:
  /// **'Search a product,\na brand or a barcode'**
  String get search_product_help;

  /// Title of the OxF selector.
  ///
  /// In en, this message translates to:
  /// **'Search filter'**
  String get search_filter;

  /// No description provided for @search_history.
  ///
  /// In en, this message translates to:
  /// **'Search history'**
  String get search_history;

  /// Title of the list of the locations previously selected, displayed above the search history
  ///
  /// In en, this message translates to:
  /// **'Location history'**
  String get search_history_locations;

  /// Menu entry of a location in the search history: selects it as the search result
  ///
  /// In en, this message translates to:
  /// **'Select this shop'**
  String get search_location_select;

  /// Title of the menu of a location in the search history
  ///
  /// In en, this message translates to:
  /// **'Shop: {name}'**
  String search_location_menu_title(String name);

  /// Menu entry of a location in the search history: removes it from the history
  ///
  /// In en, this message translates to:
  /// **'Remove from history'**
  String get search_location_remove;

  /// Tooltip of the heart of a location in the search history, when it is not a favorite
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get search_location_favorite_add;

  /// Tooltip of the heart of a location in the search history, when it is a favorite
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get search_location_favorite_remove;

  /// Hint text of a search store text input field
  ///
  /// In en, this message translates to:
  /// **'Search for a store'**
  String get search_store;

  /// Help text of a search store text input field. Please inject a line break if suitable.
  ///
  /// In en, this message translates to:
  /// **'Hint: add the city or the country'**
  String get search_store_help;

  /// No description provided for @tap_for_more.
  ///
  /// In en, this message translates to:
  /// **'Tap to see more info…'**
  String get tap_for_more;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get product;

  /// Message when the brand is not available
  ///
  /// In en, this message translates to:
  /// **'Unknown brand'**
  String get unknownBrand;

  /// Message when the quantity is not available
  ///
  /// In en, this message translates to:
  /// **'Unknown quantity'**
  String get unknownQuantity;

  /// Message when the product name is not available
  ///
  /// In en, this message translates to:
  /// **'Unknown product name'**
  String get unknownProductName;

  /// Refresh the cached product
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get label_refresh;

  /// Reload a page
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get label_reload;

  /// No description provided for @image.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get image;

  /// Button label: For adding a picture of the front of a product
  ///
  /// In en, this message translates to:
  /// **'Front photo'**
  String get front_photo;

  /// Accessibility label for images that are outdated (image type may be front/ingredients/nutrition…)
  ///
  /// In en, this message translates to:
  /// **'{imageType} (this image may be outdated)'**
  String outdated_image_accessibility_label(Object imageType);

  /// A label for outdated images
  ///
  /// In en, this message translates to:
  /// **'may be outdated'**
  String get outdated_image_short_label;

  /// No description provided for @ingredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get ingredients;

  /// No description provided for @ingredients_editing_instructions.
  ///
  /// In en, this message translates to:
  /// **'Keep the original order. Indicate the percentage when specified. Separate with a comma or hyphen and use parentheses for ingredients of an ingredient.'**
  String get ingredients_editing_instructions;

  /// No description provided for @ingredients_editing_error.
  ///
  /// In en, this message translates to:
  /// **'Failed to save the ingredients.'**
  String get ingredients_editing_error;

  /// No description provided for @ingredients_editing_image_error.
  ///
  /// In en, this message translates to:
  /// **'Failed to get a new ingredients image.'**
  String get ingredients_editing_image_error;

  /// No description provided for @ingredients_editing_title.
  ///
  /// In en, this message translates to:
  /// **'Edit Ingredients'**
  String get ingredients_editing_title;

  /// Button label: For adding a picture of the Ingredients of a product
  ///
  /// In en, this message translates to:
  /// **'Ingredients photo'**
  String get ingredients_photo;

  /// No description provided for @packaging_editing_instructions.
  ///
  /// In en, this message translates to:
  /// **'List all packaging parts separated by a comma or line feed, with their amount (e.g. 1 or 6) type (e.g. bottle, box, can), material (e.g. plastic, metal, aluminium) and if available their size (e.g. 33cl) and recycling instructions.\nExample: 1 glass bottle to recycle, 1 plastic cork to throw away'**
  String get packaging_editing_instructions;

  /// No description provided for @packaging_editing_error.
  ///
  /// In en, this message translates to:
  /// **'Failed to save the packaging.'**
  String get packaging_editing_error;

  /// No description provided for @packaging_editing_image_error.
  ///
  /// In en, this message translates to:
  /// **'Failed to get a new packaging image.'**
  String get packaging_editing_image_error;

  /// No description provided for @packaging_editing_title.
  ///
  /// In en, this message translates to:
  /// **'Edit Packaging'**
  String get packaging_editing_title;

  /// No description provided for @nutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get nutrition;

  /// Button label: For adding a picture of the nutrition facts of a product
  ///
  /// In en, this message translates to:
  /// **'Nutrition facts photo'**
  String get nutrition_facts_photo;

  /// Title of the button where users can edit the nutrition facts of a product
  ///
  /// In en, this message translates to:
  /// **'Edit Nutrition Facts'**
  String get nutrition_facts_editing_title;

  /// Button label: For adding a picture of the packaging of a product
  ///
  /// In en, this message translates to:
  /// **'Recycling instructions'**
  String get packaging_information;

  /// No description provided for @packaging_information_photo.
  ///
  /// In en, this message translates to:
  /// **'Recycling instructions photo'**
  String get packaging_information_photo;

  /// No description provided for @missing_product.
  ///
  /// In en, this message translates to:
  /// **'You found a new product!'**
  String get missing_product;

  /// No description provided for @add_product_take_photos.
  ///
  /// In en, this message translates to:
  /// **'Take photos of the packaging to add this product to Open Food Facts'**
  String get add_product_take_photos;

  /// No description provided for @add_product_take_photos_descriptive.
  ///
  /// In en, this message translates to:
  /// **'Please take some photos first. You may always complete the product at a later time.'**
  String get add_product_take_photos_descriptive;

  /// No description provided for @add_product_information_button_label.
  ///
  /// In en, this message translates to:
  /// **'Add product information'**
  String get add_product_information_button_label;

  /// No description provided for @new_product.
  ///
  /// In en, this message translates to:
  /// **'New Product'**
  String get new_product;

  /// Title of a dialog that informs the user that a barcode doesn't exist in the database
  ///
  /// In en, this message translates to:
  /// **'New product found!'**
  String get new_product_found_title;

  /// Please keep the ** syntax to make the text bold
  ///
  /// In en, this message translates to:
  /// **'Our collaborative database contains more than **3 million products**, but this barcode doesn\'t exist: '**
  String get new_product_found_text;

  /// No description provided for @new_product_found_button.
  ///
  /// In en, this message translates to:
  /// **'Add this product'**
  String get new_product_found_button;

  /// Alert dialog title when a user landed on the 'add new product' page, didn't input anything and tried to leave the page.
  ///
  /// In en, this message translates to:
  /// **'Leave this page?'**
  String get new_product_leave_title;

  /// Alert dialog message when a user landed on the 'add new product' page, didn't input anything and tried to leave the page.
  ///
  /// In en, this message translates to:
  /// **'It looks like you didn\'t input anything. Do you really want to leave this page?'**
  String get new_product_leave_message;

  /// Button in the 'Leave this page?' bottom sheet of the 'add new product' page, to leave the page.
  ///
  /// In en, this message translates to:
  /// **'Leave this page'**
  String get new_product_leave_confirm_button;

  /// Button in the 'Leave this page?' bottom sheet of the 'add new product' page, to stay on the page.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get new_product_leave_keep_editing_button;

  /// Please keep it short, like less than 100 characters. Explanatory text of the dialog when the user searched for an unknown barcode.
  ///
  /// In en, this message translates to:
  /// **'Please take photos of the packaging to add this product to our common database'**
  String get new_product_dialog_description;

  /// A description for accessibility of two images side by side: a Nutri-Score and an Green Score.
  ///
  /// In en, this message translates to:
  /// **'An illustration with unknown Nutri-Score and Green Score'**
  String get new_product_dialog_illustration_description;

  /// No description provided for @front_packaging_photo_button_label.
  ///
  /// In en, this message translates to:
  /// **'Front packaging photo'**
  String get front_packaging_photo_button_label;

  /// Button clicking on which confirms the picture of the front of product that user just took.
  ///
  /// In en, this message translates to:
  /// **'Confirm upload of Front packaging photo'**
  String get confirm_front_packaging_photo_button_label;

  /// No description provided for @confirm_button_label.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm_button_label;

  /// No description provided for @send_image_button_label.
  ///
  /// In en, this message translates to:
  /// **'Send image'**
  String get send_image_button_label;

  /// Action being performed on the crop page
  ///
  /// In en, this message translates to:
  /// **'Saving the image…'**
  String get crop_page_action_saving;

  /// Action being performed on the crop page
  ///
  /// In en, this message translates to:
  /// **'Cropping the image…'**
  String get crop_page_action_cropping;

  /// Action being performed on the crop page
  ///
  /// In en, this message translates to:
  /// **'Saving a local version…'**
  String get crop_page_action_local;

  /// No description provided for @crop_page_action_local_failed_title.
  ///
  /// In en, this message translates to:
  /// **'Oops… there\'s something with your photo!'**
  String get crop_page_action_local_failed_title;

  /// No description provided for @crop_page_action_local_failed_message.
  ///
  /// In en, this message translates to:
  /// **'We are unable to process the image locally, before sending it to our server. Please try again later or contact-us if the issue persists.'**
  String get crop_page_action_local_failed_message;

  /// Button which allows users to retake a photo.
  ///
  /// In en, this message translates to:
  /// **'Retake a photo'**
  String get crop_page_action_retake;

  /// Title of a dialog warning the user that the image is too small for upload
  ///
  /// In en, this message translates to:
  /// **'The image is too small!'**
  String get crop_page_too_small_image_title;

  /// Message of a dialog warning the user that the image is too small for upload
  ///
  /// In en, this message translates to:
  /// **'The minimum size in pixels for picture upload is {expectedMinWidth}x{expectedMinHeight}. The current picture is {actualWidth}x{actualHeight}.'**
  String crop_page_too_small_image_message(
    int expectedMinWidth,
    int expectedMinHeight,
    int actualWidth,
    int actualHeight,
  );

  /// Action being performed on the crop page
  ///
  /// In en, this message translates to:
  /// **'Preparing a call to the server…'**
  String get crop_page_action_server;

  /// No description provided for @front_packaging_photo_title.
  ///
  /// In en, this message translates to:
  /// **'Front Packaging Photo'**
  String get front_packaging_photo_title;

  /// No description provided for @ingredients_photo_title.
  ///
  /// In en, this message translates to:
  /// **'Ingredients Photo'**
  String get ingredients_photo_title;

  /// No description provided for @nutritional_facts_photo_title.
  ///
  /// In en, this message translates to:
  /// **'Nutrition Facts Photo'**
  String get nutritional_facts_photo_title;

  /// No description provided for @recycling_photo_title.
  ///
  /// In en, this message translates to:
  /// **'Recycling instructions Photo'**
  String get recycling_photo_title;

  /// No description provided for @take_photo_title.
  ///
  /// In en, this message translates to:
  /// **'Take a picture'**
  String get take_photo_title;

  /// No description provided for @take_more_photo_title.
  ///
  /// In en, this message translates to:
  /// **'Take more pictures'**
  String get take_more_photo_title;

  /// No description provided for @front_photo_uploaded.
  ///
  /// In en, this message translates to:
  /// **'Front photo uploaded'**
  String get front_photo_uploaded;

  /// No description provided for @ingredients_photo_button_label.
  ///
  /// In en, this message translates to:
  /// **'Ingredients photo'**
  String get ingredients_photo_button_label;

  /// No description provided for @ingredients_photo_uploaded.
  ///
  /// In en, this message translates to:
  /// **'Ingredients photo uploaded'**
  String get ingredients_photo_uploaded;

  /// No description provided for @nutrition_cache_loading_error.
  ///
  /// In en, this message translates to:
  /// **'Unable to load nutrients from cache'**
  String get nutrition_cache_loading_error;

  /// No description provided for @nutritional_facts_photo_button_label.
  ///
  /// In en, this message translates to:
  /// **'Nutrition facts photo'**
  String get nutritional_facts_photo_button_label;

  /// No description provided for @nutritional_facts_input_button_label.
  ///
  /// In en, this message translates to:
  /// **'Fill nutrition facts'**
  String get nutritional_facts_input_button_label;

  /// No description provided for @nutritional_facts_added.
  ///
  /// In en, this message translates to:
  /// **'Nutrition facts added'**
  String get nutritional_facts_added;

  /// No description provided for @categories_added.
  ///
  /// In en, this message translates to:
  /// **'Categories added'**
  String get categories_added;

  /// No description provided for @new_product_title_nutriscore.
  ///
  /// In en, this message translates to:
  /// **'Compute the Nutri-Score'**
  String get new_product_title_nutriscore;

  /// No description provided for @new_product_subtitle_nutriscore.
  ///
  /// In en, this message translates to:
  /// **'Help us by filling at least a category and nutritional values'**
  String get new_product_subtitle_nutriscore;

  /// No description provided for @new_product_title_environmental_score.
  ///
  /// In en, this message translates to:
  /// **'Compute the Green Score'**
  String get new_product_title_environmental_score;

  /// No description provided for @new_product_subtitle_environmental_score.
  ///
  /// In en, this message translates to:
  /// **'Get it by filling at least a category'**
  String get new_product_subtitle_environmental_score;

  /// No description provided for @new_product_additional_environmental_score.
  ///
  /// In en, this message translates to:
  /// **'Make Green Score computation more precise with origins, packaging & more'**
  String get new_product_additional_environmental_score;

  /// No description provided for @new_product_title_nova.
  ///
  /// In en, this message translates to:
  /// **'Compute the food processing level (NOVA)'**
  String get new_product_title_nova;

  /// No description provided for @new_product_subtitle_nova.
  ///
  /// In en, this message translates to:
  /// **'Get it by filling the food category and ingredients'**
  String get new_product_subtitle_nova;

  /// No description provided for @new_product_desc_nova_unknown.
  ///
  /// In en, this message translates to:
  /// **'Food processing level unknown'**
  String get new_product_desc_nova_unknown;

  /// No description provided for @new_product_title_pictures.
  ///
  /// In en, this message translates to:
  /// **'New product'**
  String get new_product_title_pictures;

  /// No description provided for @new_product_title_pictures_details.
  ///
  /// In en, this message translates to:
  /// **'Please take the following photos and the Open Food Facts engine can work out the rest!'**
  String get new_product_title_pictures_details;

  /// No description provided for @new_product_title_misc.
  ///
  /// In en, this message translates to:
  /// **'And some basic data…'**
  String get new_product_title_misc;

  /// Thank you message on the end of new product page, after finish adding a new product.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your contribution “{username}”!'**
  String new_product_done_msg(String username);

  /// No description provided for @new_product_done_msg_no_user.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your contribution!'**
  String get new_product_done_msg_no_user;

  /// Button at the end of new product page, that takes you to completed product
  ///
  /// In en, this message translates to:
  /// **'Discover the completed product'**
  String get new_product_done_button_label;

  /// No description provided for @hey_incomplete_product_message.
  ///
  /// In en, this message translates to:
  /// **'Tap to answer 3 questions NOW to compute Nutri-Score, Green Score & Ultra-processing (NOVA)!'**
  String get hey_incomplete_product_message;

  /// No description provided for @hey_incomplete_product_message_beauty.
  ///
  /// In en, this message translates to:
  /// **'Tap now to answer 2 questions to help analyze this cosmetic!'**
  String get hey_incomplete_product_message_beauty;

  /// No description provided for @hey_incomplete_product_message_pet_food.
  ///
  /// In en, this message translates to:
  /// **'Tap now to answer 3 questions to help analyze this pet food product!'**
  String get hey_incomplete_product_message_pet_food;

  /// No description provided for @hey_incomplete_product_message_product.
  ///
  /// In en, this message translates to:
  /// **'Tap now to help complete this product!'**
  String get hey_incomplete_product_message_product;

  /// No description provided for @nutritional_facts_photo_uploaded.
  ///
  /// In en, this message translates to:
  /// **'Nutrition facts photo uploaded'**
  String get nutritional_facts_photo_uploaded;

  /// No description provided for @recycling_photo_button_label.
  ///
  /// In en, this message translates to:
  /// **'Recycling photo'**
  String get recycling_photo_button_label;

  /// No description provided for @recycling_photo_uploaded.
  ///
  /// In en, this message translates to:
  /// **'Recycling photo uploaded'**
  String get recycling_photo_uploaded;

  /// No description provided for @take_more_photo_button_label.
  ///
  /// In en, this message translates to:
  /// **'Take more pictures'**
  String get take_more_photo_button_label;

  /// No description provided for @other_photo_uploaded.
  ///
  /// In en, this message translates to:
  /// **'Miscellaneous photo uploaded'**
  String get other_photo_uploaded;

  /// Button clicking on which allows users to retake the last photo they took.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get retake_photo_button_label;

  /// Progress indicator when the users takes a photo
  ///
  /// In en, this message translates to:
  /// **'Selecting photo'**
  String get selecting_photo;

  /// Message when a new picture is uploading to the server
  ///
  /// In en, this message translates to:
  /// **'Uploading photo to the server'**
  String get uploading_image;

  /// Message when a new front picture is being uploaded to the server
  ///
  /// In en, this message translates to:
  /// **'Uploading front image to Open Food Facts'**
  String get uploading_image_type_front;

  /// Message when a new ingredients picture is being uploaded to the server
  ///
  /// In en, this message translates to:
  /// **'Uploading ingredients image to Open Food Facts'**
  String get uploading_image_type_ingredients;

  /// Message when a new nutrition picture is being uploaded to the server
  ///
  /// In en, this message translates to:
  /// **'Uploading nutrition image to Open Food Facts'**
  String get uploading_image_type_nutrition;

  /// Message when a new packaging picture is being uploaded to the server
  ///
  /// In en, this message translates to:
  /// **'Uploading packaging image to Open Food Facts'**
  String get uploading_image_type_packaging;

  /// Message when a new other picture is being uploaded to the server
  ///
  /// In en, this message translates to:
  /// **'Uploading other image to Open Food Facts'**
  String get uploading_image_type_other;

  /// Message when a new picture is being uploaded to the server
  ///
  /// In en, this message translates to:
  /// **'Uploading image to Open Food Facts'**
  String get uploading_image_type_generic;

  /// No description provided for @score_add_missing_ingredients.
  ///
  /// In en, this message translates to:
  /// **'Add missing ingredients'**
  String get score_add_missing_ingredients;

  /// No description provided for @score_add_missing_packaging_image.
  ///
  /// In en, this message translates to:
  /// **'Add missing packaging image'**
  String get score_add_missing_packaging_image;

  /// No description provided for @score_add_missing_nutrition_facts.
  ///
  /// In en, this message translates to:
  /// **'Add missing nutrition facts'**
  String get score_add_missing_nutrition_facts;

  /// No description provided for @score_add_missing_product_traces.
  ///
  /// In en, this message translates to:
  /// **'Add missing product traces'**
  String get score_add_missing_product_traces;

  /// No description provided for @score_add_missing_product_category.
  ///
  /// In en, this message translates to:
  /// **'Select a category'**
  String get score_add_missing_product_category;

  /// No description provided for @score_add_missing_precise_product_category.
  ///
  /// In en, this message translates to:
  /// **'Select a more precise category'**
  String get score_add_missing_precise_product_category;

  /// No description provided for @score_add_missing_product_countries.
  ///
  /// In en, this message translates to:
  /// **'Add missing product countries'**
  String get score_add_missing_product_countries;

  /// No description provided for @score_add_missing_product_emb.
  ///
  /// In en, this message translates to:
  /// **'Add missing product traceability codes'**
  String get score_add_missing_product_emb;

  /// No description provided for @score_add_missing_product_labels.
  ///
  /// In en, this message translates to:
  /// **'Add missing product labels'**
  String get score_add_missing_product_labels;

  /// No description provided for @score_add_missing_product_origins.
  ///
  /// In en, this message translates to:
  /// **'Add missing product origins'**
  String get score_add_missing_product_origins;

  /// No description provided for @score_add_missing_product_stores.
  ///
  /// In en, this message translates to:
  /// **'Add missing product stores'**
  String get score_add_missing_product_stores;

  /// No description provided for @score_add_missing_product_brands.
  ///
  /// In en, this message translates to:
  /// **'Add missing product brands'**
  String get score_add_missing_product_brands;

  /// No description provided for @score_update_nutrition_facts.
  ///
  /// In en, this message translates to:
  /// **'Update nutrition facts'**
  String get score_update_nutrition_facts;

  /// No description provided for @nutrition_page_title.
  ///
  /// In en, this message translates to:
  /// **'Nutrition Facts'**
  String get nutrition_page_title;

  /// No description provided for @nutrition_page_nutritional_info_title.
  ///
  /// In en, this message translates to:
  /// **'Nutritional information'**
  String get nutrition_page_nutritional_info_title;

  /// No description provided for @nutrition_page_nutritional_info_label.
  ///
  /// In en, this message translates to:
  /// **'Values specified on the product:'**
  String get nutrition_page_nutritional_info_label;

  /// No description provided for @nutrition_page_nutritional_info_value_positive.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get nutrition_page_nutritional_info_value_positive;

  /// No description provided for @nutrition_page_nutritional_info_value_negative.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get nutrition_page_nutritional_info_value_negative;

  /// No description provided for @nutrition_page_nutritional_info_open_photo.
  ///
  /// In en, this message translates to:
  /// **'Open photo'**
  String get nutrition_page_nutritional_info_open_photo;

  /// Title for the help section about Nutritional information
  ///
  /// In en, this message translates to:
  /// **'Good practices: Nutritional information'**
  String get nutrition_page_nutritional_info_explanation_title;

  /// Text explaining when to set the nutritional information to NO
  ///
  /// In en, this message translates to:
  /// **'Sometimes nutrition facts are **not specified on the packaging** or on a document given with the product. In this case, and only in this case, you can set the value to **NO**.'**
  String get nutrition_page_nutritional_info_explanation_info1;

  /// Label to let the user choose between per 100g or per serving
  ///
  /// In en, this message translates to:
  /// **'Nutritional values:'**
  String get nutrition_page_serving_type_label;

  /// No description provided for @nutrition_page_per_100g.
  ///
  /// In en, this message translates to:
  /// **'per 100g'**
  String get nutrition_page_per_100g;

  /// No description provided for @nutrition_page_per_100g_100ml.
  ///
  /// In en, this message translates to:
  /// **'per 100g/ml'**
  String get nutrition_page_per_100g_100ml;

  /// No description provided for @nutrition_page_per_serving.
  ///
  /// In en, this message translates to:
  /// **'per serving'**
  String get nutrition_page_per_serving;

  /// No description provided for @nutrition_page_add_nutrient.
  ///
  /// In en, this message translates to:
  /// **'Add a nutrient'**
  String get nutrition_page_add_nutrient;

  /// No description provided for @nutrition_page_serving_size.
  ///
  /// In en, this message translates to:
  /// **'Serving size'**
  String get nutrition_page_serving_size;

  /// No description provided for @nutrition_page_serving_size_hint.
  ///
  /// In en, this message translates to:
  /// **'Input a serving size (eg: 100g)'**
  String get nutrition_page_serving_size_hint;

  /// Title for the help section about Nutritional information
  ///
  /// In en, this message translates to:
  /// **'Good practices: Serving size'**
  String get nutrition_page_serving_size_explanation_title;

  /// Text explaining why the serving size is important
  ///
  /// In en, this message translates to:
  /// **'This value helps to **make a proportional calculation of each nutrient per serving size**.'**
  String get nutrition_page_serving_size_explanation_info1;

  /// Text explaining why the serving size is important
  ///
  /// In en, this message translates to:
  /// **'**Allowed units** are: kg, g, mg, µg, oz, l, dl, cl, ml, fl.oz, fl oz, г, мг, кг, л, дл, кл, мл, 毫克, 公斤, 毫升, 公升, 吨.'**
  String get nutrition_page_serving_size_explanation_info2;

  /// Example of a correct serving size
  ///
  /// In en, this message translates to:
  /// **'**60 g**, **60g** or **60 G** (prefer the first one)'**
  String get nutrition_page_serving_size_explanation_good_example1;

  /// Example of a correct serving size
  ///
  /// In en, this message translates to:
  /// **'**1000 ml** or **1L**'**
  String get nutrition_page_serving_size_explanation_good_example2;

  /// Example of an incorrect serving size
  ///
  /// In en, this message translates to:
  /// **'Invalid unit'**
  String get nutrition_page_serving_size_explanation_bad_example1_explanation;

  /// Example of an incorrect serving size
  ///
  /// In en, this message translates to:
  /// **'30 **gr**'**
  String get nutrition_page_serving_size_explanation_bad_example1_example;

  /// Example of an incorrect serving size
  ///
  /// In en, this message translates to:
  /// **'Invalid units'**
  String get nutrition_page_serving_size_explanation_bad_example2_explanation;

  /// Example of an incorrect serving size
  ///
  /// In en, this message translates to:
  /// **'9 **candies** and 2 **biscuits**'**
  String get nutrition_page_serving_size_explanation_bad_example2_example;

  /// Example of an incorrect serving size
  ///
  /// In en, this message translates to:
  /// **'Missing unit'**
  String get nutrition_page_serving_size_explanation_bad_example3_explanation;

  /// Example of an incorrect serving size
  ///
  /// In en, this message translates to:
  /// **'**30**'**
  String get nutrition_page_serving_size_explanation_bad_example3_example;

  /// No description provided for @nutrition_page_invalid_number.
  ///
  /// In en, this message translates to:
  /// **'Invalid number'**
  String get nutrition_page_invalid_number;

  /// No description provided for @nutrition_page_update_running.
  ///
  /// In en, this message translates to:
  /// **'Updating the product on the server…'**
  String get nutrition_page_update_running;

  /// No description provided for @nutrition_page_update_done.
  ///
  /// In en, this message translates to:
  /// **'Product updated!'**
  String get nutrition_page_update_done;

  /// Button label: Use the product quantity as serving size (nutrition page)
  ///
  /// In en, this message translates to:
  /// **'Use the product quantity as serving size'**
  String get nutrition_page_take_serving_size_from_product_quantity;

  /// Error message when the nutrition facts photo can't be loaded
  ///
  /// In en, this message translates to:
  /// **'Unable to load the photo'**
  String get nutrition_page_photo_error;

  /// No description provided for @more_photos.
  ///
  /// In en, this message translates to:
  /// **'More interesting photos'**
  String get more_photos;

  /// No description provided for @view_more_photo_button.
  ///
  /// In en, this message translates to:
  /// **'View all existing photos for this product'**
  String get view_more_photo_button;

  /// No description provided for @no_settings_found.
  ///
  /// In en, this message translates to:
  /// **'No settings found'**
  String get no_settings_found;

  /// No description provided for @no_product_found.
  ///
  /// In en, this message translates to:
  /// **'No product found'**
  String get no_product_found;

  /// Explanation shown when no product is found for a search
  ///
  /// In en, this message translates to:
  /// **'Your search for\n**\"{search}\"**\ndid not match any results.'**
  String no_product_found_explanation(String search);

  /// No description provided for @no_product_found_try_world_results.
  ///
  /// In en, this message translates to:
  /// **'Do you want to run this same search in **our global database** instead?'**
  String get no_product_found_try_world_results;

  /// No description provided for @no_location_found.
  ///
  /// In en, this message translates to:
  /// **'No location found'**
  String get no_location_found;

  /// No description provided for @not_found.
  ///
  /// In en, this message translates to:
  /// **'not found:'**
  String get not_found;

  /// Confirmation, that the product data of a cached product is queried again
  ///
  /// In en, this message translates to:
  /// **'Refreshing product'**
  String get refreshing_product;

  /// Confirmation, that the product data refresh is done
  ///
  /// In en, this message translates to:
  /// **'Product refreshed'**
  String get product_refreshed;

  /// No description provided for @product_image_accessibility_label.
  ///
  /// In en, this message translates to:
  /// **'Image taken on {date}'**
  String product_image_accessibility_label(String date);

  /// No description provided for @product_image_outdated_accessibility_label.
  ///
  /// In en, this message translates to:
  /// **'Image taken on {date}. This image may be outdated'**
  String product_image_outdated_accessibility_label(String date);

  /// No description provided for @product_image_outdated.
  ///
  /// In en, this message translates to:
  /// **'This image may be outdated'**
  String get product_image_outdated;

  /// No description provided for @product_image_outdated_explanations_title.
  ///
  /// In en, this message translates to:
  /// **'This image may be outdated'**
  String get product_image_outdated_explanations_title;

  /// Please keep the ** syntax to make the text bold
  ///
  /// In en, this message translates to:
  /// **'This image was taken more than a year ago.\n**Please check that it\'s still up-to-date**.\n\nThis is **just a warning**. If the content is still the same, you can ignore this message.'**
  String get product_image_outdated_explanations_content;

  /// Action on the photo gallery to replace an existing picture
  ///
  /// In en, this message translates to:
  /// **'Replace photo ({type})'**
  String product_image_action_replace_photo(String type);

  /// Action on the photo gallery to add a photo (eg: ingredients)
  ///
  /// In en, this message translates to:
  /// **'Add a photo ({type})'**
  String product_image_action_add_photo(String type);

  /// Replace the existing picture with a new one
  ///
  /// In en, this message translates to:
  /// **'Take a new picture'**
  String get product_image_action_take_new_picture;

  /// Take a picture (eg: for ingredients) when there is no one
  ///
  /// In en, this message translates to:
  /// **'Take a picture'**
  String get product_image_action_take_picture;

  /// Replace the existing picture with one from the device's gallery
  ///
  /// In en, this message translates to:
  /// **'Select from your phone\'s gallery'**
  String get product_image_action_from_gallery;

  /// Replace the existing picture with one from the product's photos
  ///
  /// In en, this message translates to:
  /// **'Select from the product photos'**
  String get product_image_action_choose_existing_photo;

  /// Label for the photo details
  ///
  /// In en, this message translates to:
  /// **'Information about the photo'**
  String get product_image_details_label;

  /// Text to indicate that the image was taken by the producer
  ///
  /// In en, this message translates to:
  /// **'From the producer'**
  String get product_image_details_from_producer;

  /// The name of the contributor who uploaded the image
  ///
  /// In en, this message translates to:
  /// **'Contributor'**
  String get product_image_details_contributor;

  /// The name of the contributor (and also the owner field) who uploaded the image
  ///
  /// In en, this message translates to:
  /// **'Contributor (producer)'**
  String get product_image_details_contributor_producer;

  /// Text to indicate the date of the image
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get product_image_details_date;

  /// Text to indicate the date of the image is unknown
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get product_image_details_date_unknown;

  /// Description for accessibility of the Open Food Facts logo on the homepage
  ///
  /// In en, this message translates to:
  /// **'Welcome to Open Food Facts'**
  String get homepage_main_card_logo_description;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please keep it.
  ///
  /// In en, this message translates to:
  /// **'**Scan** a barcode or\n**search** for a product'**
  String get homepage_main_card_subheading;

  /// No description provided for @homepage_main_card_search_field_hint.
  ///
  /// In en, this message translates to:
  /// **'Search for a product'**
  String get homepage_main_card_search_field_hint;

  /// Description for accessibility of the search field on the homepage
  ///
  /// In en, this message translates to:
  /// **'Start search'**
  String get homepage_main_card_search_field_tooltip;

  /// Accessibility label for the title of a news
  ///
  /// In en, this message translates to:
  /// **'Latest news: {news_title}'**
  String scan_tagline_news_item_accessibility(String news_title);

  /// No description provided for @tagline_app_review.
  ///
  /// In en, this message translates to:
  /// **'Do you like the app?'**
  String get tagline_app_review;

  /// No description provided for @tagline_app_review_button_positive.
  ///
  /// In en, this message translates to:
  /// **'I love it! 😍'**
  String get tagline_app_review_button_positive;

  /// No description provided for @tagline_app_review_button_negative.
  ///
  /// In en, this message translates to:
  /// **'Not really…'**
  String get tagline_app_review_button_negative;

  /// No description provided for @tagline_app_review_button_later.
  ///
  /// In en, this message translates to:
  /// **'Ask me later'**
  String get tagline_app_review_button_later;

  /// No description provided for @tagline_feed_news_button.
  ///
  /// In en, this message translates to:
  /// **'Know more'**
  String get tagline_feed_news_button;

  /// Second line of the home news card when a funding campaign publishes its figures: the campaign goal. The value arrives already formatted by the app, so do not add currency symbols, digits or separators.
  ///
  /// In en, this message translates to:
  /// **'of {goal}'**
  String tagline_feed_funding_goal(String goal);

  /// Third line of the home news card when a funding campaign publishes its figures: how much money is still missing. The amount arrives already formatted by the app.
  ///
  /// In en, this message translates to:
  /// **'{shortfall} short'**
  String tagline_feed_funding_shortfall(String shortfall);

  /// How long a funding campaign still runs, shown on the home news card next to the missing amount.
  ///
  /// In en, this message translates to:
  /// **'{months,plural, =1{one month left} other{{months} months left}}'**
  String tagline_feed_funding_months_left(int months);

  /// No description provided for @app_review_negative_modal_title.
  ///
  /// In en, this message translates to:
  /// **'You don\'t like our app?'**
  String get app_review_negative_modal_title;

  /// No description provided for @app_review_negative_modal_text.
  ///
  /// In en, this message translates to:
  /// **'Could you take a few seconds to tell us why?'**
  String get app_review_negative_modal_text;

  /// No description provided for @app_review_negative_modal_positive_button.
  ///
  /// In en, this message translates to:
  /// **'Yes, absolutely!'**
  String get app_review_negative_modal_positive_button;

  /// No description provided for @app_review_negative_modal_negative_button.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get app_review_negative_modal_negative_button;

  /// The product data couldn't be refreshed
  ///
  /// In en, this message translates to:
  /// **'Could not refresh product'**
  String get could_not_refresh;

  /// No description provided for @product_internet_error_modal_title.
  ///
  /// In en, this message translates to:
  /// **'An error has occurred!'**
  String get product_internet_error_modal_title;

  /// No description provided for @product_internet_error_modal_message.
  ///
  /// In en, this message translates to:
  /// **'We are unable to fetch information about this product due to a network error. Please check your internet connection and try again.\n\nInternal error:\n{error}'**
  String product_internet_error_modal_message(String error);

  /// The title for showing product properties, aka folksonomy data
  ///
  /// In en, this message translates to:
  /// **'Product properties'**
  String get product_tags_title;

  /// Message to show if there are no product properties found
  ///
  /// In en, this message translates to:
  /// **'No product properties found. Properties can be used to describe products in more details, in a flexible way.'**
  String get no_product_tags_found_message;

  /// No description provided for @product_tags_empty.
  ///
  /// In en, this message translates to:
  /// **'No properties'**
  String get product_tags_empty;

  /// No description provided for @product_tags_explanation.
  ///
  /// In en, this message translates to:
  /// **'By adding properties (key/value) to a product, you help enrich it.'**
  String get product_tags_explanation;

  /// No description provided for @add_tag.
  ///
  /// In en, this message translates to:
  /// **'Add a property'**
  String get add_tag;

  /// No description provided for @add_tags.
  ///
  /// In en, this message translates to:
  /// **'Add properties'**
  String get add_tags;

  /// No description provided for @add_edit_tags.
  ///
  /// In en, this message translates to:
  /// **'Add or edit properties'**
  String get add_edit_tags;

  /// No description provided for @edit_tag.
  ///
  /// In en, this message translates to:
  /// **'Edit property'**
  String get edit_tag;

  /// No description provided for @remove_tag.
  ///
  /// In en, this message translates to:
  /// **'Remove property'**
  String get remove_tag;

  /// No description provided for @tag_key.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get tag_key;

  /// No description provided for @tag_keys.
  ///
  /// In en, this message translates to:
  /// **'Properties'**
  String get tag_keys;

  /// No description provided for @tag_key_uneditable.
  ///
  /// In en, this message translates to:
  /// **'Property (uneditable)'**
  String get tag_key_uneditable;

  /// No description provided for @tag_key_input_hint.
  ///
  /// In en, this message translates to:
  /// **'Input a property'**
  String get tag_key_input_hint;

  /// No description provided for @tag_value.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get tag_value;

  /// No description provided for @tag_values.
  ///
  /// In en, this message translates to:
  /// **'Values'**
  String get tag_values;

  /// No description provided for @tag_value_input_hint.
  ///
  /// In en, this message translates to:
  /// **'Input a value'**
  String get tag_value_input_hint;

  /// No description provided for @tag_key_item.
  ///
  /// In en, this message translates to:
  /// **'Property:'**
  String get tag_key_item;

  /// No description provided for @tag_value_item.
  ///
  /// In en, this message translates to:
  /// **'Value:'**
  String get tag_value_item;

  /// No description provided for @tag_key_explanations.
  ///
  /// In en, this message translates to:
  /// **'A key must be lowercase and without any spaces.'**
  String get tag_key_explanations;

  /// No description provided for @tag_key_already_exists.
  ///
  /// In en, this message translates to:
  /// **'A tag with a property {property} already exists!'**
  String tag_key_already_exists(String property);

  /// No description provided for @product_internet_error.
  ///
  /// In en, this message translates to:
  /// **'Impossible to fetch information about this product due to a network error.'**
  String get product_internet_error;

  /// Cached results from: x time ago (time ago should not be added to the string)
  ///
  /// In en, this message translates to:
  /// **'Show results from:'**
  String get cached_results_from;

  /// Button looking for the other products within the same category. Less than 30 characters
  ///
  /// In en, this message translates to:
  /// **'Find alternatives'**
  String get product_search_same_category;

  /// Button looking for the other products within the same category. Just the verb compare
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get product_search_same_category_short;

  /// Button looking for the other products within the same category. Just the verb compare
  ///
  /// In en, this message translates to:
  /// **'This feature can only be used for products with a category.\n\nPlease edit the product to add a category.'**
  String get product_search_same_category_error;

  /// Message for ProductImprovement.ADD_CATEGORY
  ///
  /// In en, this message translates to:
  /// **'Add a category to calculate the Nutri-Score.'**
  String get product_improvement_add_category;

  /// Message for ProductImprovement.ADD_NUTRITION_FACTS
  ///
  /// In en, this message translates to:
  /// **'Add nutrition facts to calculate the Nutri-Score.'**
  String get product_improvement_add_nutrition_facts;

  /// Message for ProductImprovement.ADD_NUTRITION_FACTS_AND_CATEGORY
  ///
  /// In en, this message translates to:
  /// **'Add nutrition facts and a category to calculate the Nutri-Score.'**
  String get product_improvement_add_nutrition_facts_and_category;

  /// Message for ProductImprovement.CATEGORIES_BUT_NO_NUTRISCORE
  ///
  /// In en, this message translates to:
  /// **'The Nutri-Score for this product can\'t be calculated, which may be due to e.g. a non-standard category. If this is considered an error, please contact us.'**
  String get product_improvement_categories_but_no_nutriscore;

  /// Message for ProductImprovement.OBSOLETE_NUTRITION_IMAGE
  ///
  /// In en, this message translates to:
  /// **'The nutrition image is obsolete: please refresh it.'**
  String get product_improvement_obsolete_nutrition_image;

  /// Message for ProductImprovement.ORIGINS_TO_BE_COMPLETED
  ///
  /// In en, this message translates to:
  /// **'The Green Score takes into account the origins of the ingredients. Please take a photo of the ingredient list and/or any geographic claim or edit the product, so they can be taken into account.'**
  String get product_improvement_origins_to_be_completed;

  /// Label shown above a selector where the user can select their country (in the preferences)
  ///
  /// In en, this message translates to:
  /// **'Please choose a country'**
  String get country_chooser_label;

  /// Label shown above a selector where the user can select their currency (in the preferences)
  ///
  /// In en, this message translates to:
  /// **'Please choose a currency'**
  String get currency_chooser_label;

  /// Title of the sheet proposing to change the currency after the user changed the country
  ///
  /// In en, this message translates to:
  /// **'Change currency?'**
  String get currency_change_sheet_title;

  /// Message of the currency change sheet, stating the new country (shown in bold with the ** markers)
  ///
  /// In en, this message translates to:
  /// **'Your country is now set to **{country}**.'**
  String currency_change_sheet_country(String country);

  /// Question of the currency change sheet, shown above the current and the new currencies
  ///
  /// In en, this message translates to:
  /// **'Would you like to change the default currency in the app:'**
  String get currency_change_sheet_question;

  /// Action of the currency change sheet to switch to the currency of the new country
  ///
  /// In en, this message translates to:
  /// **'Use {newCurrency}'**
  String currency_change_sheet_action_approve(String newCurrency);

  /// Action of the currency change sheet to keep the current currency
  ///
  /// In en, this message translates to:
  /// **'Continue with {currency}'**
  String currency_change_sheet_action_keep(String currency);

  /// Screen reader label of the row showing the current and the new currencies in the currency change sheet
  ///
  /// In en, this message translates to:
  /// **'From {currency} to {newCurrency}'**
  String currency_change_sheet_summary_semantics(
    String currency,
    String newCurrency,
  );

  /// The label shown above a selector where the user can select their country (in the onboarding)
  ///
  /// In en, this message translates to:
  /// **'Please choose a country:'**
  String get onboarding_country_chooser_label;

  /// Label to use in the settings to change the user country
  ///
  /// In en, this message translates to:
  /// **'Your country'**
  String get country_chooser_label_from_settings;

  /// No description provided for @country_selection_explanation.
  ///
  /// In en, this message translates to:
  /// **'Some environmental features are location-specific'**
  String get country_selection_explanation;

  /// Product got removed from comparison list
  ///
  /// In en, this message translates to:
  /// **'Product removed from comparison'**
  String get product_removed_comparison;

  /// Native App Settings in app settings
  ///
  /// In en, this message translates to:
  /// **'Native App Settings'**
  String get native_app_settings;

  /// Native App description in app settings
  ///
  /// In en, this message translates to:
  /// **'Open systems settings for Open Food Facts'**
  String get native_app_description;

  /// Product got removed from history
  ///
  /// In en, this message translates to:
  /// **'Product removed from history'**
  String get product_removed_history;

  /// Product got removed from list
  ///
  /// In en, this message translates to:
  /// **'Product removed from list'**
  String get product_removed_list;

  /// Could not remove product from a list
  ///
  /// In en, this message translates to:
  /// **'Could not remove product'**
  String get product_could_not_remove;

  /// No description provided for @no_product_in_section.
  ///
  /// In en, this message translates to:
  /// **'There is no product in this section'**
  String get no_product_in_section;

  /// No description provided for @recently_seen_products.
  ///
  /// In en, this message translates to:
  /// **'All viewed products'**
  String get recently_seen_products;

  /// Clears a product list (short label)
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// Clears a product list (long label)
  ///
  /// In en, this message translates to:
  /// **'Empty the list'**
  String get clear_long;

  /// No description provided for @really_clear.
  ///
  /// In en, this message translates to:
  /// **'Do you really want to delete this list?'**
  String get really_clear;

  /// This product has a x percent match with your preferences
  ///
  /// In en, this message translates to:
  /// **'{percent}% match'**
  String pct_match(Object percent);

  /// Cached results from: x days ago
  ///
  /// In en, this message translates to:
  /// **'{count,plural,  =1{one day ago} other{{count} days ago}}'**
  String plural_ago_days(num count);

  /// Cached results from: x hours ago
  ///
  /// In en, this message translates to:
  /// **'{count,plural,  =1{one hour ago} other{{count} hours ago}}'**
  String plural_ago_hours(num count);

  /// Cached results from: x minutes ago
  ///
  /// In en, this message translates to:
  /// **'{count,plural,  =0{less than a minute ago} =1{one minute ago} other{{count} minutes ago}}'**
  String plural_ago_minutes(num count);

  /// Cached results from: x months ago
  ///
  /// In en, this message translates to:
  /// **'{count,plural,  =1{one month ago} other{{count} months ago}}'**
  String plural_ago_months(num count);

  /// Cached results from: x weeks ago
  ///
  /// In en, this message translates to:
  /// **'{count,plural,  =1{one week ago} other{{count} weeks ago}}'**
  String plural_ago_weeks(num count);

  /// Button label to open a page to compare all selected products to each other
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =1{Compare one Product} other{Compare {count} Products}}'**
  String plural_compare_x_products(num count);

  /// Page title with the number of selected items
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =0{No selected product} =1{One selected product} other{{count} selected products}}'**
  String multiselect_title(num count);

  /// Button to switch to 'compare products mode'
  ///
  /// In en, this message translates to:
  /// **'Compare selected products'**
  String get compare_products_mode;

  /// Button to switch to 'delete products'
  ///
  /// In en, this message translates to:
  /// **'Delete selected products'**
  String get delete_products_mode;

  /// Button to switch to 'select all products'
  ///
  /// In en, this message translates to:
  /// **'Select all products'**
  String get select_all_products_mode;

  /// Button to switch to 'select no products'
  ///
  /// In en, this message translates to:
  /// **'Select none'**
  String get select_none_products_mode;

  /// AppBar title when in comparison mode
  ///
  /// In en, this message translates to:
  /// **'Compare products'**
  String get compare_products_appbar_title;

  /// AppBar subtitle when in comparison mode
  ///
  /// In en, this message translates to:
  /// **'Please select at least two products'**
  String get compare_products_appbar_subtitle;

  /// AppBar title of the side by side comparison page (always at least 2 products)
  ///
  /// In en, this message translates to:
  /// **'{count,plural, other{Compare {count} products}}'**
  String compare_products_count_title(int count);

  /// Title of the row with the compatibility score of each product (with the user's food preferences), on the side by side comparison page
  ///
  /// In en, this message translates to:
  /// **'Personal compatibility score'**
  String get compare_products_compatibility_score;

  /// No description provided for @retry_button_label.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry_button_label;

  /// No description provided for @connect_with_us.
  ///
  /// In en, this message translates to:
  /// **'Connect with us'**
  String get connect_with_us;

  /// No description provided for @tiktok.
  ///
  /// In en, this message translates to:
  /// **'Follow us on TikTok'**
  String get tiktok;

  /// No description provided for @tiktok_link.
  ///
  /// In en, this message translates to:
  /// **'https://www.tiktok.com/@openfoodfacts'**
  String get tiktok_link;

  /// No description provided for @instagram.
  ///
  /// In en, this message translates to:
  /// **'Follow us on Instagram'**
  String get instagram;

  /// No description provided for @instagram_link.
  ///
  /// In en, this message translates to:
  /// **'https://instagram.com/open.food.facts'**
  String get instagram_link;

  /// No description provided for @twitter.
  ///
  /// In en, this message translates to:
  /// **'Follow us on X (formerly Twitter)'**
  String get twitter;

  /// No description provided for @twitter_link.
  ///
  /// In en, this message translates to:
  /// **'https://www.twitter.com/openfoodfacts'**
  String get twitter_link;

  /// No description provided for @mastodon.
  ///
  /// In en, this message translates to:
  /// **'Follow us on Mastodon'**
  String get mastodon;

  /// No description provided for @mastodon_link.
  ///
  /// In en, this message translates to:
  /// **'https://mastodon.social/@openfoodfacts'**
  String get mastodon_link;

  /// No description provided for @bsky.
  ///
  /// In en, this message translates to:
  /// **'Follow us on BlueSky'**
  String get bsky;

  /// No description provided for @bsky_link.
  ///
  /// In en, this message translates to:
  /// **'https://bsky.app/profile/openfoodfacts.bsky.social'**
  String get bsky_link;

  /// No description provided for @blog.
  ///
  /// In en, this message translates to:
  /// **'Blog'**
  String get blog;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @discover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// No description provided for @how_to_contribute.
  ///
  /// In en, this message translates to:
  /// **'How to Contribute'**
  String get how_to_contribute;

  /// Hint popup indicating the card is clickable during onboarding
  ///
  /// In en, this message translates to:
  /// **'Your can tap on any part of the card to get more details about what you see. Try it now!'**
  String get hint_knowledge_panel_message;

  /// Title for the camera permission's page (onboarding)
  ///
  /// In en, this message translates to:
  /// **'Camera access'**
  String get permissions_page_title;

  /// first paragraph for the camera permission's page (onboarding)
  ///
  /// In en, this message translates to:
  /// **'To scan barcodes with your phone\'s camera, please Authorise the access.'**
  String get permissions_page_body1;

  /// second paragraph for the camera permission's page (onboarding)
  ///
  /// In en, this message translates to:
  /// **'If you change your mind, this option can be enabled and disabled at any time from the settings.'**
  String get permissions_page_body2;

  /// Contact form content for Android devices
  ///
  /// In en, this message translates to:
  /// **'OS: Android (SDK Int: {sdkInt} / Release: {release})\nModel: {model}\nProduct: {product}\nDevice: {device}\nBrand:{brand}'**
  String contact_form_body_android(
    int? sdkInt,
    String? release,
    String? model,
    String? product,
    String? device,
    String? brand,
  );

  /// Contact form content for iOS devices
  ///
  /// In en, this message translates to:
  /// **'OS: iOS ({version})\nModel: {model}\nLocalised model: {localizedModel}'**
  String contact_form_body_ios(
    String? version,
    String? model,
    String? localizedModel,
  );

  /// Contact form content
  ///
  /// In en, this message translates to:
  /// **'{osContent}\nApp version:{appVersion}\nApp build number:{appBuildNumber}\nApp package name:{appPackageName}'**
  String contact_form_body(
    String osContent,
    String appVersion,
    String appBuildNumber,
    String appPackageName,
  );

  /// No description provided for @authorize_button_label.
  ///
  /// In en, this message translates to:
  /// **'Authorise'**
  String get authorize_button_label;

  /// No description provided for @refuse_button_label.
  ///
  /// In en, this message translates to:
  /// **'Refuse'**
  String get refuse_button_label;

  /// No description provided for @ask_me_later_button_label.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get ask_me_later_button_label;

  /// Are you sure?
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get are_you_sure;

  /// When we show information from for example Wikipedia or health authorities, this is the button label to open the source website
  ///
  /// In en, this message translates to:
  /// **'Go further on {sourceName}'**
  String knowledge_panel_text_source(String sourceName);

  /// No description provided for @onboarding_home_welcome_text1.
  ///
  /// In en, this message translates to:
  /// **'Welcome !'**
  String get onboarding_home_welcome_text1;

  /// Onboarding home screen welcome text, text surrounded by * will be bold
  ///
  /// In en, this message translates to:
  /// **'The app that helps you choose food that is good for **you** and the **planet**!'**
  String get onboarding_home_welcome_text2;

  /// No description provided for @onboarding_continue_button.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboarding_continue_button;

  /// Title for the onboarding loading dialog
  ///
  /// In en, this message translates to:
  /// **'Loading your first example product'**
  String get onboarding_welcome_loading_dialog_title;

  /// Warning message displayed in the rare cases when the users try to edit the onboarding example product
  ///
  /// In en, this message translates to:
  /// **'Sorry, it\'s our example product, you cannot edit it :)'**
  String get onboarding_welcome_warning;

  /// Your ranking screen title
  ///
  /// In en, this message translates to:
  /// **'Your ranking'**
  String get product_list_your_ranking;

  /// No description provided for @product_list_empty_icon_desc.
  ///
  /// In en, this message translates to:
  /// **'History not available'**
  String get product_list_empty_icon_desc;

  /// When the history list is empty, title of the message explaining to start scanning
  ///
  /// In en, this message translates to:
  /// **'Start scanning'**
  String get product_list_empty_title;

  /// When the history list is empty, body of the message explaining to start scanning
  ///
  /// In en, this message translates to:
  /// **'Scanned products will appear here and you can check detailed information about them'**
  String get product_list_empty_message;

  /// Message to show while loading previous scanned items
  ///
  /// In en, this message translates to:
  /// **'Refreshing {count,plural,  =0{product} =1{product} other{products}} in your history'**
  String product_list_reloading_in_progress_multiple(num count);

  /// Message to show once previous scanned items are loaded
  ///
  /// In en, this message translates to:
  /// **'{count,plural,  =0{Product} =1{Product} other{Products}} refresh complete'**
  String product_list_reloading_success_multiple(num count);

  /// No description provided for @product_list_compare_side_by_side.
  ///
  /// In en, this message translates to:
  /// **'Compare side by side'**
  String get product_list_compare_side_by_side;

  /// Default loading dialog title
  ///
  /// In en, this message translates to:
  /// **'Downloading data'**
  String get loading_dialog_default_title;

  /// Default loading dialog error message
  ///
  /// In en, this message translates to:
  /// **'Could not download data'**
  String get loading_dialog_default_error_message;

  /// Delete account button (user profile)
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get account_delete;

  /// Subject of the webview open when the user wants to delete his account
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get account_delete_title;

  /// User account (if connected)
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get user_profile;

  /// When the user is not connected
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get user_profile_title_guest;

  /// No description provided for @user_profile_subtitle_guest.
  ///
  /// In en, this message translates to:
  /// **'Sign-in or sign-up to join the Open Food Facts community'**
  String get user_profile_subtitle_guest;

  /// User login (when it's an email)
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts login: {email}'**
  String user_profile_title_id_email(String email);

  /// User login (when it's an id)
  ///
  /// In en, this message translates to:
  /// **'Welcome {id}!'**
  String user_profile_title_id_default(String id);

  /// Email subject for an account deletion
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get email_subject_account_deletion;

  /// Email body for an account deletion
  ///
  /// In en, this message translates to:
  /// **'Hi there, please delete my Open Food Facts account: {userId}'**
  String email_body_account_deletion(String userId);

  /// No description provided for @settings_app_app.
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get settings_app_app;

  /// No description provided for @settings_app_data.
  ///
  /// In en, this message translates to:
  /// **'Features & Crash monitoring'**
  String get settings_app_data;

  /// No description provided for @settings_app_camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get settings_app_camera;

  /// No description provided for @settings_app_products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get settings_app_products;

  /// No description provided for @settings_app_miscellaneous.
  ///
  /// In en, this message translates to:
  /// **'Miscellaneous'**
  String get settings_app_miscellaneous;

  /// Title for the Camera play sound toggle
  ///
  /// In en, this message translates to:
  /// **'Play a sound on scan'**
  String get camera_play_sound_title;

  /// SubTitle for the Camera play sound toggle
  ///
  /// In en, this message translates to:
  /// **'Will beep on each successful scan'**
  String get camera_play_sound_subtitle;

  /// Accessibility label for the camera window
  ///
  /// In en, this message translates to:
  /// **'Scan a barcode with your camera'**
  String get camera_window_accessibility_label;

  /// Title for the Haptic feedback toggle
  ///
  /// In en, this message translates to:
  /// **'Vibration & Haptics'**
  String get app_haptic_feedback_title;

  /// SubTitle for the Haptic feedback toggle
  ///
  /// In en, this message translates to:
  /// **'Vibrations after executing some actions (barcode decoded, product removed…).'**
  String get app_haptic_feedback_subtitle;

  /// Title for the Crash reporting toggle
  ///
  /// In en, this message translates to:
  /// **'Report us bugs and crashes'**
  String get crash_reporting_toggle_title;

  /// SubTitle for the Crash reporting toggle
  ///
  /// In en, this message translates to:
  /// **'When enabled, crash reports are automatically submitted to Open Food Facts\' error tracking system, so that bugs can be fixed and thus improve the app.'**
  String get crash_reporting_toggle_subtitle;

  /// No description provided for @send_anonymous_data_toggle_title.
  ///
  /// In en, this message translates to:
  /// **'Report us feature usage'**
  String get send_anonymous_data_toggle_title;

  /// No description provided for @send_anonymous_data_toggle_subtitle.
  ///
  /// In en, this message translates to:
  /// **'When enabled, strictly anonymous information regarding feature usage will be sent to the Open Food Facts servers, so that we can understand how features are used in order to improve them. Otherwise, a 0 id will be sent.'**
  String get send_anonymous_data_toggle_subtitle;

  /// Toolbar Title while editing a photo (Android only)
  ///
  /// In en, this message translates to:
  /// **'Edit Photo'**
  String get product_edit_photo_title;

  /// When the camera/photo permission failed to be acquired (!= denied)
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get permission_photo_error;

  /// No description provided for @permission_photo_denied_title.
  ///
  /// In en, this message translates to:
  /// **'Allow camera use to scan barcodes'**
  String get permission_photo_denied_title;

  /// When the camera/photo permission is denied by user
  ///
  /// In en, this message translates to:
  /// **'For an enhanced experience, please allow {appName} to access your camera. You will be able to directly scan barcodes.'**
  String permission_photo_denied_message(String appName);

  /// When the camera/photo permission is denied by user
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get permission_photo_denied_button;

  /// No description provided for @permission_photo_denied_dialog_settings_title.
  ///
  /// In en, this message translates to:
  /// **'Permission denied'**
  String get permission_photo_denied_dialog_settings_title;

  /// No description provided for @permission_photo_denied_dialog_settings_message.
  ///
  /// In en, this message translates to:
  /// **'As you\'ve previously denied the camera permission, you must allow it manually from the Settings.'**
  String get permission_photo_denied_dialog_settings_message;

  /// No description provided for @permission_photo_denied_dialog_settings_button_open.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get permission_photo_denied_dialog_settings_button_open;

  /// No description provided for @permission_photo_denied_dialog_settings_button_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get permission_photo_denied_dialog_settings_button_cancel;

  /// Message for the user when no camera was detected, replacing the barcode scanner
  ///
  /// In en, this message translates to:
  /// **'No camera detected'**
  String get permission_photo_none_found;

  /// When the camera/photo permission is denied by user
  ///
  /// In en, this message translates to:
  /// **'No camera access granted'**
  String get permission_photo_denied;

  /// Button to show a list of product pictures
  ///
  /// In en, this message translates to:
  /// **'Show product pictures'**
  String get show_product_pictures;

  /// Edit product button label
  ///
  /// In en, this message translates to:
  /// **'Edit product'**
  String get edit_product_label;

  /// When a product has pending edits (being sent to the server), there is a message on the edit page (here is the title of the message).
  ///
  /// In en, this message translates to:
  /// **'Uploading your edits…'**
  String get edit_product_pending_operations_banner_title;

  /// When a product has pending edits (being sent to the server), there is a message on the edit page. Please keep the ** syntax to make the text bold.
  ///
  /// In en, this message translates to:
  /// **'Your edits are being **sent in the background** (or later in case of error).\nYou can continue editing other product fields.'**
  String get edit_product_pending_operations_banner_message;

  /// When a product has pending edits (being sent to the server), there is a message on the edit page. Please keep the ** syntax to make the text bold.
  ///
  /// In en, this message translates to:
  /// **'Your edits are being **sent in the background** (or later in case of error).'**
  String get edit_product_pending_operations_banner_short_message;

  /// Edit product button short label (only the verb)
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit_product_label_short;

  /// Help text for the input field. Eg 'How to enter stores?'
  ///
  /// In en, this message translates to:
  /// **'How to enter \"{value}\"?'**
  String edit_product_form_item_help(String value);

  /// Error message when the user tries to submit an empty value
  ///
  /// In en, this message translates to:
  /// **'Please enter a non-empty value!'**
  String get edit_product_form_item_error_empty;

  /// Error message when the user tries to re-submit an existing value
  ///
  /// In en, this message translates to:
  /// **'This value is already there!'**
  String get edit_product_form_item_error_existing;

  /// Tooltip to show when the user long presses the (+) button on a brand
  ///
  /// In en, this message translates to:
  /// **'Add a new brand'**
  String get edit_product_form_item_add_action_brand;

  /// Tooltip to show when the user long presses the (+) button on a label
  ///
  /// In en, this message translates to:
  /// **'Add a new label'**
  String get edit_product_form_item_add_action_label;

  /// Tooltip to show when the user long presses the (+) button on a store
  ///
  /// In en, this message translates to:
  /// **'Add a new store'**
  String get edit_product_form_item_add_action_store;

  /// Tooltip to show when the user long presses the (+) button on an origin
  ///
  /// In en, this message translates to:
  /// **'Add a new origin'**
  String get edit_product_form_item_add_action_origin;

  /// Tooltip to show when the user long presses the (+) button on a traceability code
  ///
  /// In en, this message translates to:
  /// **'Add a new traceability code'**
  String get edit_product_form_item_add_action_emb_code;

  /// Tooltip to show when the user long presses the (+) button on a country
  ///
  /// In en, this message translates to:
  /// **'Add a new country'**
  String get edit_product_form_item_add_action_country;

  /// Tooltip to show when the user long presses the (+) button on a category
  ///
  /// In en, this message translates to:
  /// **'Add a new category'**
  String get edit_product_form_item_add_action_category;

  /// Tooltip to show when the user long presses the (+) button on a trace
  ///
  /// In en, this message translates to:
  /// **'Add a new trace'**
  String get edit_product_form_item_add_action_trace;

  /// Tooltip to show when the user long presses the (+) button on a suggestion
  ///
  /// In en, this message translates to:
  /// **'Add suggestion'**
  String get edit_product_form_item_add_suggestion;

  /// Tooltip to show when the user long presses the (-) button on a suggestion
  ///
  /// In en, this message translates to:
  /// **'Deny suggestion'**
  String get edit_product_form_item_deny_suggestion;

  /// Product edition - Basic Details - Title
  ///
  /// In en, this message translates to:
  /// **'Basic details'**
  String get edit_product_form_item_details_title;

  /// Product edition - Basic Details - Subtitle
  ///
  /// In en, this message translates to:
  /// **'Product name, brand, quantity'**
  String get edit_product_form_item_details_subtitle;

  /// Product edition - Other Details - Title
  ///
  /// In en, this message translates to:
  /// **'Additional details'**
  String get edit_product_form_item_other_details_title;

  /// Product edition - Other Details - Subtitle
  ///
  /// In en, this message translates to:
  /// **'Website…'**
  String get edit_product_form_item_other_details_subtitle;

  /// Product edition - Photos - Title
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get edit_product_form_item_photos_title;

  /// Product edition - Photos - SubTitle
  ///
  /// In en, this message translates to:
  /// **'Add or refresh photos'**
  String get edit_product_form_item_photos_subtitle;

  /// Product edition - Labels - Title
  ///
  /// In en, this message translates to:
  /// **'Labels & Certifications'**
  String get edit_product_form_item_labels_title;

  /// Product edition - Labels - SubTitle
  ///
  /// In en, this message translates to:
  /// **'Environmental, Quality labels…'**
  String get edit_product_form_item_labels_subtitle;

  /// Product edition - Labels - input textfield hint
  ///
  /// In en, this message translates to:
  /// **'Input a label (eg: NutriScore)'**
  String get edit_product_form_item_labels_hint;

  /// Product edition - Labels - input textfield label
  ///
  /// In en, this message translates to:
  /// **'label'**
  String get edit_product_form_item_labels_type;

  /// Product edition - Labels - explanation
  ///
  /// In en, this message translates to:
  /// **'Good practices: Labels'**
  String get edit_product_form_item_labels_explanation_title;

  /// Product edition - Labels - explanation
  ///
  /// In en, this message translates to:
  /// **'Any characteristic of the product **which is factual** and different from the other fields.'**
  String get edit_product_form_item_labels_explanation_info1;

  /// Product edition - Labels - explanation
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score, NOVA…'**
  String get edit_product_form_item_labels_explanation_good_examples_1;

  /// Product edition - Labels - explanation
  ///
  /// In en, this message translates to:
  /// **'Made in Belgium, produced in Brittany…'**
  String get edit_product_form_item_labels_explanation_good_examples_2;

  /// Product edition - Labels - explanation
  ///
  /// In en, this message translates to:
  /// **'ISO 9001, ISO 22000…'**
  String get edit_product_form_item_labels_explanation_good_examples_3;

  /// Product edition - Labels - explanation
  ///
  /// In en, this message translates to:
  /// **'Rich in fiber, source of iron…'**
  String get edit_product_form_item_labels_explanation_good_examples_4;

  /// Product edition - Labels - explanation
  ///
  /// In en, this message translates to:
  /// **'Fair trade, Max Havelaar…'**
  String get edit_product_form_item_labels_explanation_good_examples_5;

  /// Product edition - Stores - Title
  ///
  /// In en, this message translates to:
  /// **'Stores'**
  String get edit_product_form_item_stores_title;

  /// Product edition - Stores - input textfield hint
  ///
  /// In en, this message translates to:
  /// **'Input a store'**
  String get edit_product_form_item_stores_hint;

  /// Product edition - Stores - input textfield type
  ///
  /// In en, this message translates to:
  /// **'store'**
  String get edit_product_form_item_stores_type;

  /// Product edition - Stores - Explanation
  ///
  /// In en, this message translates to:
  /// **'Good practices: Stores'**
  String get edit_product_form_item_stores_explanation_title;

  /// Product edition - Stores - Explanation
  ///
  /// In en, this message translates to:
  /// **'Input the store where you bought the product.'**
  String get edit_product_form_item_stores_explanation_info1;

  /// An example of store (you can change it with a more accurate one)
  ///
  /// In en, this message translates to:
  /// **'Walmart'**
  String get edit_product_form_item_stores_explanation_good_examples_1;

  /// An example of store (you can change it with a more accurate one)
  ///
  /// In en, this message translates to:
  /// **'Carrefour'**
  String get edit_product_form_item_stores_explanation_good_examples_2;

  /// An example of store (you can change it with a more accurate one)
  ///
  /// In en, this message translates to:
  /// **'Lidl'**
  String get edit_product_form_item_stores_explanation_good_examples_3;

  /// Product edition - Origins - Title
  ///
  /// In en, this message translates to:
  /// **'Origins'**
  String get edit_product_form_item_origins_title;

  /// Product edition - Origins - input textfield hint
  ///
  /// In en, this message translates to:
  /// **'Input an origin (eg: Germany)'**
  String get edit_product_form_item_origins_hint;

  /// Product edition - Origins - input textfield type
  ///
  /// In en, this message translates to:
  /// **'country'**
  String get edit_product_form_item_origins_type;

  /// Product edition - Origins - input explainer, part 1
  ///
  /// In en, this message translates to:
  /// **'Good practices: Origins'**
  String get edit_product_form_item_origins_explanation_title;

  /// Product edition - Origins - input explainer, part 1
  ///
  /// In en, this message translates to:
  /// **'Add **any indications of origins you can find on the packaging**.\nYou need not worry about origins indicated directly in the ingredient list.'**
  String get edit_product_form_item_origins_explanation_info1;

  /// Product edition - Origins - input explainer, part 2
  ///
  /// In en, this message translates to:
  /// **'Beef from Argentina'**
  String get edit_product_form_item_origins_explanation_good_examples_1;

  /// Product edition - Origins - input explainer, part 2
  ///
  /// In en, this message translates to:
  /// **'The soy does not come from the European Union'**
  String get edit_product_form_item_origins_explanation_good_examples_2;

  /// Product edition - Countries - Title
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get edit_product_form_item_countries_title;

  /// Product edition - Countries - input textfield hint
  ///
  /// In en, this message translates to:
  /// **'Input a country (eg: Germany)'**
  String get edit_product_form_item_countries_hint;

  /// Product edition - Countries - input textfield type
  ///
  /// In en, this message translates to:
  /// **'country'**
  String get edit_product_form_item_countries_type;

  /// Product edition - Countries - explanations
  ///
  /// In en, this message translates to:
  /// **'Good practices: Countries'**
  String get edit_product_form_item_countries_explanations_title;

  /// Product edition - Countries - explanations
  ///
  /// In en, this message translates to:
  /// **'**Countries where the product is widely available** (not including stores specialising in foreign products).'**
  String get edit_product_form_item_countries_explanations_info1;

  /// Product edition - Traceability codes - Title
  ///
  /// In en, this message translates to:
  /// **'Traceability codes'**
  String get edit_product_form_item_emb_codes_title;

  /// Product edition - Traceability Codes - input textfield hint
  ///
  /// In en, this message translates to:
  /// **'Input a code (eg: EMB 53062, FR 62.448.034 CE, 84 R 20, 33 RECOLTANT 522…)'**
  String get edit_product_form_item_emb_codes_hint;

  /// Product edition - Traceability Codes - input textfield type
  ///
  /// In en, this message translates to:
  /// **'traceability code'**
  String get edit_product_form_item_emb_codes_type;

  /// Title for the help section about traceability codes
  ///
  /// In en, this message translates to:
  /// **'Good practices: Traceability codes'**
  String get edit_product_form_item_emb_help_title;

  /// Text explaining how to write a traceability code
  ///
  /// In en, this message translates to:
  /// **'In this section, you can input codes related to **packaging marks**, **identification marks** or **health marks**.'**
  String get edit_product_form_item_emb_help_info1;

  /// Explanation about EMB/EC… codes
  ///
  /// In en, this message translates to:
  /// **'Examples of traceability codes'**
  String get edit_product_form_item_emb_help_info2_title;

  /// Explanation about EC codes
  ///
  /// In en, this message translates to:
  /// **'**EC codes** used in the European Community to identify food producers or packagers:'**
  String get edit_product_form_item_emb_help_info2_item1_text;

  /// Example of an EC code (you can change with a valid code in another european country)
  ///
  /// In en, this message translates to:
  /// **'FR\n72.264.002\nCE'**
  String get edit_product_form_item_emb_help_info2_item1_example;

  /// Example of an EC code (shouldn't be translated)
  ///
  /// In en, this message translates to:
  /// **'**FR**: country code of **France**\n**72.264.002**: geographic data\n**CE**: European Community'**
  String get edit_product_form_item_emb_help_info2_item1_explanation;

  /// Explanation about EMB codes
  ///
  /// In en, this message translates to:
  /// **'**EMB codes** used in France:'**
  String get edit_product_form_item_emb_help_info2_item2_text;

  /// Example of an EMB code
  ///
  /// In en, this message translates to:
  /// **'EMB 72264'**
  String get edit_product_form_item_emb_help_info2_item2_explanation;

  /// Product edition - Traces - Title
  ///
  /// In en, this message translates to:
  /// **'Traces'**
  String get edit_product_form_item_traces_title;

  /// Product edition - Traces - input textfield hint
  ///
  /// In en, this message translates to:
  /// **'trace'**
  String get edit_product_form_item_traces_hint;

  /// Product edition - Traces - input textfield type
  ///
  /// In en, this message translates to:
  /// **'Input a trace (eg: Soy beans)'**
  String get edit_product_form_item_traces_type;

  /// Product edition - Categories - Title
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get edit_product_form_item_categories_title;

  /// Product edition - Categories - input textfield hint
  ///
  /// In en, this message translates to:
  /// **'category'**
  String get edit_product_form_item_categories_hint;

  /// Product edition - Categories - input textfield type
  ///
  /// In en, this message translates to:
  /// **'Input a category (eg: Orange juice)'**
  String get edit_product_form_item_categories_type;

  /// Product edition - Categories - input explainer, title
  ///
  /// In en, this message translates to:
  /// **'Good practices: Categories'**
  String get edit_product_form_item_categories_explanation_title;

  /// Product edition - Categories - input explainer, part 1
  ///
  /// In en, this message translates to:
  /// **'Indicate **only the most specific category**.\nParent categories will be automatically added.'**
  String get edit_product_form_item_categories_explanation_info1;

  /// Product edition - Categories - input explainer, part 2
  ///
  /// In en, this message translates to:
  /// **'Missing category?'**
  String get edit_product_form_item_categories_explanation_info2_title;

  /// Product edition - Categories - input explainer, part 2
  ///
  /// In en, this message translates to:
  /// **'In case a category is **not available in autocomplete**, feel free to add it anyway.\nThis will help us improve Open Food Facts in your country.'**
  String get edit_product_form_item_categories_explanation_info2_content;

  /// Product edition - Categories - input explainer, part 3
  ///
  /// In en, this message translates to:
  /// **'Sardines in olive oil'**
  String get edit_product_form_item_categories_explanation_good_examples_1;

  /// Product edition - Categories - input explainer, part 3
  ///
  /// In en, this message translates to:
  /// **'Orange juice from concentrate'**
  String get edit_product_form_item_categories_explanation_good_examples_2;

  /// No description provided for @edit_product_form_item_exit_title.
  ///
  /// In en, this message translates to:
  /// **'Quit without saving?'**
  String get edit_product_form_item_exit_title;

  /// No description provided for @edit_product_form_item_exit_confirmation.
  ///
  /// In en, this message translates to:
  /// **'Do you want to save your changes before leaving this page?'**
  String get edit_product_form_item_exit_confirmation;

  /// No description provided for @edit_product_form_item_exit_confirmation_positive_button.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get edit_product_form_item_exit_confirmation_positive_button;

  /// No description provided for @edit_product_form_item_exit_confirmation_negative_button.
  ///
  /// In en, this message translates to:
  /// **'Discard changes'**
  String get edit_product_form_item_exit_confirmation_negative_button;

  /// Product edition - Ingredients - Title (note: this section was previously called Ingredients & Origins)
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get edit_product_form_item_ingredients_title;

  /// Product edition - Ingredients - Pinch to zoom icon explanation
  ///
  /// In en, this message translates to:
  /// **'Zoom in and out by pinching the screen'**
  String get edit_product_form_item_ingredients_pinch_to_zoom_tooltip;

  /// Product edition - Ingredients - Pinch to zoom explanation title
  ///
  /// In en, this message translates to:
  /// **'Zoom in and out the photo'**
  String get edit_product_form_item_ingredients_pinch_to_zoom_title;

  /// Product edition - Ingredients - Pinch to zoom explanation message
  ///
  /// In en, this message translates to:
  /// **'Using the **Pinch-to-zoom gesture**, you can zoom in or out the photo:'**
  String get edit_product_form_item_ingredients_pinch_to_zoom_message;

  /// No description provided for @edit_product_form_item_add_valid_item_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get edit_product_form_item_add_valid_item_tooltip;

  /// No description provided for @edit_product_form_item_add_invalid_item_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Please enter a text first'**
  String get edit_product_form_item_add_invalid_item_tooltip;

  /// No description provided for @edit_product_form_item_remove_item_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get edit_product_form_item_remove_item_tooltip;

  /// The user can edit an existing item. This action will save the change.
  ///
  /// In en, this message translates to:
  /// **'Save your edit'**
  String get edit_product_form_item_save_edit_item_tooltip;

  /// The user can edit an existing item. This action will cancel the change (and return to the initial value).
  ///
  /// In en, this message translates to:
  /// **'Cancel your edit'**
  String get edit_product_form_item_cancel_edit_item_tooltip;

  /// Product edition - Packaging - Title
  ///
  /// In en, this message translates to:
  /// **'Recycling instructions photo'**
  String get edit_product_form_item_packaging_title;

  /// Product edition - Nutrition facts - Title
  ///
  /// In en, this message translates to:
  /// **'Nutrition facts'**
  String get edit_product_form_item_nutrition_facts_title;

  /// Product edition - Nutrition facts - SubTitle
  ///
  /// In en, this message translates to:
  /// **'Nutrition, alcohol content…'**
  String get edit_product_form_item_nutrition_facts_subtitle;

  /// Title for the help section about Nutritional facts
  ///
  /// In en, this message translates to:
  /// **'Good practices: Nutrition facts'**
  String get edit_product_form_item_nutrition_facts_explanation_title;

  /// Text explaining the selector of nutritional values.
  ///
  /// In en, this message translates to:
  /// **'Nutritional values'**
  String get edit_product_form_item_nutrition_facts_explanation_info1_title;

  /// Text explaining the selector of nutritional values.
  ///
  /// In en, this message translates to:
  /// **'First, select if the **values are provided**:'**
  String get edit_product_form_item_nutrition_facts_explanation_info1_content;

  /// Text explaining how to input nutritional values.
  ///
  /// In en, this message translates to:
  /// **'Nutrition facts'**
  String get edit_product_form_item_nutrition_facts_explanation_info2_title;

  /// Text explaining how to input nutritional values.
  ///
  /// In en, this message translates to:
  /// **'Then, input the nutritional values **as indicated on the packaging**. If there is no value, you can click on the \"Eye\" icon.'**
  String get edit_product_form_item_nutrition_facts_explanation_info2_content;

  /// Text explaining what to input when a nutritional value is missing.
  ///
  /// In en, this message translates to:
  /// **'Missing field?'**
  String get edit_product_form_item_nutrition_facts_explanation_info3_title;

  /// Text explaining what to input when a nutritional value is missing.
  ///
  /// In en, this message translates to:
  /// **'If an entry is missing, you can **click on the \"Plus\" icon** to add it (eg: vitamin D, magnesium…).'**
  String get edit_product_form_item_nutrition_facts_explanation_info3_content;

  /// Product edition - Nutrition facts - Save button
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit_product_form_save;

  /// Product edition - Ingredients - Title
  ///
  /// In en, this message translates to:
  /// **'Ingredients photo'**
  String get edit_product_ingredients_photo_title;

  /// Product edition - Ingredients - Title
  ///
  /// In en, this message translates to:
  /// **'List of ingredients'**
  String get edit_product_ingredients_list_title;

  /// Product edition - Packaging - Title
  ///
  /// In en, this message translates to:
  /// **'Packaging photo'**
  String get edit_product_packaging_photo_title;

  /// Product edition - Packaging - Title
  ///
  /// In en, this message translates to:
  /// **'Packaging list'**
  String get edit_product_packaging_list_title;

  /// When there are no data to display
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get no_data_available;

  /// Title of a product field: website
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get product_field_website_title;

  /// Title of the button where users can edit the origins of a product
  ///
  /// In en, this message translates to:
  /// **'Edit Origins'**
  String get origins_editing_title;

  /// No description provided for @completed_basic_details_btn_text.
  ///
  /// In en, this message translates to:
  /// **'Complete basic details'**
  String get completed_basic_details_btn_text;

  /// No description provided for @not_implemented_snackbar_text.
  ///
  /// In en, this message translates to:
  /// **'Not implemented yet'**
  String get not_implemented_snackbar_text;

  /// No description provided for @category_picker_page_appbar_text.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get category_picker_page_appbar_text;

  /// Ingredients edition - Extract ingredients
  ///
  /// In en, this message translates to:
  /// **'Extract ingredients from the photo'**
  String get edit_ingredients_extract_ingredients_btn_text;

  /// Ingredients edition - Extract ingredients (short label)
  ///
  /// In en, this message translates to:
  /// **'Extract ingredients'**
  String get edit_ingredients_extract_ingredients_btn_text_short;

  /// Ingredients edition - Extracting ingredients
  ///
  /// In en, this message translates to:
  /// **'Extracting ingredients\nfrom the photo'**
  String get edit_ingredients_extracting_ingredients_btn_text;

  /// Ingredients edition - Loading photo from the server
  ///
  /// In en, this message translates to:
  /// **'Loading photo…'**
  String get edit_ingredients_loading_photo_btn_text;

  /// Ingredients edition - Dialog explaining why the photo is loading - Title
  ///
  /// In en, this message translates to:
  /// **'Why do I see this message?'**
  String get edit_ingredients_loading_photo_help_dialog_title;

  /// Ingredients edition - Dialog explaining why the photo is loading - Content
  ///
  /// In en, this message translates to:
  /// **'To use the \"Extract ingredients\" feature, the photo needs to be uploaded first.\n\nPlease wait a few seconds or enter them manually.'**
  String get edit_ingredients_loading_photo_help_dialog_body;

  /// Ingredients edition - Refresh photo
  ///
  /// In en, this message translates to:
  /// **'Refresh photo'**
  String get edit_ingredients_refresh_photo_btn_text;

  /// Packaging edition - OCR-Extract packaging
  ///
  /// In en, this message translates to:
  /// **'Extract packaging\nfrom the photo'**
  String get edit_packaging_extract_btn_text;

  /// Packaging edition - OCR-Extract packaging (short label)
  ///
  /// In en, this message translates to:
  /// **'Extract packaging'**
  String get edit_packaging_extract_btn_text_short;

  /// Packaging edition - OCR-Extracting packaging
  ///
  /// In en, this message translates to:
  /// **'Extracting packaging from the photo'**
  String get edit_packaging_extracting_btn_text;

  /// Packaging edition - Loading photo from the server
  ///
  /// In en, this message translates to:
  /// **'Loading photo…'**
  String get edit_packaging_loading_photo_btn_text;

  /// Packaging edition - Dialog explaining why the photo is loading - Title
  ///
  /// In en, this message translates to:
  /// **'Why do I see this message?'**
  String get edit_packaging_loading_photo_help_dialog_title;

  /// Packaging edition - Dialog explaining why the photo is loading - Content
  ///
  /// In en, this message translates to:
  /// **'To use the \"Extract packaging\" feature, the photo needs to be uploaded first.\n\nPlease wait a few seconds or enter them manually.'**
  String get edit_packaging_loading_photo_help_dialog_body;

  /// Packaging edition - Refresh photo
  ///
  /// In en, this message translates to:
  /// **'Refresh photo'**
  String get edit_packaging_refresh_photo_btn_text;

  /// OCR extraction - message for failed
  ///
  /// In en, this message translates to:
  /// **'Failed to detect text in image.'**
  String get edit_ocr_extract_failed;

  /// OCR extraction - title for disabled
  ///
  /// In en, this message translates to:
  /// **'No picture!'**
  String get edit_ocr_extract_disabled_title;

  /// OCR extraction - message for disabled
  ///
  /// In en, this message translates to:
  /// **'In order to use the text extraction feature, you must first take a photo.'**
  String get edit_ocr_extract_disabled_message;

  /// Title of the 'new user list' dialog
  ///
  /// In en, this message translates to:
  /// **'New list of products'**
  String get user_list_dialog_new_title;

  /// Title of the 'rename user list' dialog
  ///
  /// In en, this message translates to:
  /// **'Rename list'**
  String get user_list_dialog_rename_title;

  /// Subtitle of a paragraph about user lists in a product context
  ///
  /// In en, this message translates to:
  /// **'Lists'**
  String get user_list_subtitle_product;

  /// Label for the user lists (when the user wants to add a product to a list)
  ///
  /// In en, this message translates to:
  /// **'Your lists'**
  String get user_list_title;

  /// Label for the dialog to add a product to a list
  ///
  /// In en, this message translates to:
  /// **'Add the product to your lists'**
  String get user_list_add_product;

  /// Short label of a 'create a new list' button
  ///
  /// In en, this message translates to:
  /// **'Create a new list'**
  String get user_list_button_new;

  /// Content displayed when there is no list
  ///
  /// In en, this message translates to:
  /// **'No list available yet!\nPlease start by creating one.'**
  String get user_list_empty_label;

  /// Short label of an 'add to list' button from a product context
  ///
  /// In en, this message translates to:
  /// **'Add to list'**
  String get user_list_button_add_product;

  /// Message when products have been successfully added to a list
  ///
  /// In en, this message translates to:
  /// **'Added to list'**
  String get added_to_list_msg;

  /// Short label of a 'clear your history list' popup
  ///
  /// In en, this message translates to:
  /// **'Clear your history'**
  String get user_list_popup_clear;

  /// Short label of a 'rename list' popup
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get user_list_popup_rename;

  /// Hint of a user list name text-field in a 'user list' dialog
  ///
  /// In en, this message translates to:
  /// **'My list'**
  String get user_list_name_hint;

  /// Validation error about the name that cannot be empty
  ///
  /// In en, this message translates to:
  /// **'Name is mandatory'**
  String get user_list_name_error_empty;

  /// Validation error about the name that is already used for another list
  ///
  /// In en, this message translates to:
  /// **'That name is already used'**
  String get user_list_name_error_already;

  /// Validation error about the renamed name that is the same as the initial list name
  ///
  /// In en, this message translates to:
  /// **'That is the same name'**
  String get user_list_name_error_same;

  /// A hint to indicate that the user should input a name of a list
  ///
  /// In en, this message translates to:
  /// **'Name of the list'**
  String get user_list_name_input_hint;

  /// Label for buttons that try to repeat a failed action
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get try_again;

  /// Label that presents a error
  ///
  /// In en, this message translates to:
  /// **'There was an error'**
  String get there_was_an_error;

  /// Label when no category is available
  ///
  /// In en, this message translates to:
  /// **'No category found for {items}'**
  String category_picker_no_category_found_message(String items);

  /// Explanation for the icon to switch between cameras
  ///
  /// In en, this message translates to:
  /// **'Switch between back and front camera'**
  String get camera_toggle_camera;

  /// Explanation for the icon to turn on/off the flash
  ///
  /// In en, this message translates to:
  /// **'Turn ON or OFF the flash of the camera'**
  String get camera_toggle_flash;

  /// Enable flash (tooltip)
  ///
  /// In en, this message translates to:
  /// **'Enable flash'**
  String get camera_enable_flash;

  /// Disable flash (tooltip)
  ///
  /// In en, this message translates to:
  /// **'Disable flash'**
  String get camera_disable_flash;

  /// Title of the dialog explaining that an error happened while enabling/disabling the flash of the camera
  ///
  /// In en, this message translates to:
  /// **'An error occurred!'**
  String get camera_flash_error_dialog_title;

  /// Content of the dialog explaining that an error happened while enabling/disabling the flash of the camera
  ///
  /// In en, this message translates to:
  /// **'An error occurred while changing the state of your flash. Please ensure your smartphone has not the torch already enabled.'**
  String get camera_flash_error_dialog_message;

  /// Button label when no category is available
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get category_picker_no_category_found_button;

  /// A hint for screen readers to explain how external links work
  ///
  /// In en, this message translates to:
  /// **'Click to open in your browser or in the application (if installed)'**
  String get user_preferences_item_accessibility_hint;

  /// User dev preferences - Title
  ///
  /// In en, this message translates to:
  /// **'DEV Mode'**
  String get dev_preferences_screen_title;

  /// User dev preferences - Subtitle
  ///
  /// In en, this message translates to:
  /// **'Access experimental features and development tools'**
  String get dev_preferences_screen_subtitle;

  /// User dev preferences - Reset onboarding - Title
  ///
  /// In en, this message translates to:
  /// **'Restart onboarding'**
  String get dev_preferences_reset_onboarding_title;

  /// User dev preferences - Reset onboarding - Subtitle
  ///
  /// In en, this message translates to:
  /// **'You then have to restart the App to see it again.'**
  String get dev_preferences_reset_onboarding_subtitle;

  /// User dev preferences - Environment (prod/test) switcher - Title
  ///
  /// In en, this message translates to:
  /// **'Switch between openfoodfacts.org (PROD) and test env'**
  String get dev_preferences_environment_switch_title;

  /// User dev preferences - Info about test environment - Title
  ///
  /// In en, this message translates to:
  /// **'Test environment parameters'**
  String get dev_preferences_test_environment_title;

  /// User dev preferences - Info about test environment - Value
  ///
  /// In en, this message translates to:
  /// **'Base URL for current test env: {url}'**
  String dev_preferences_test_environment_subtitle(String url);

  /// User dev preferences - Info about test environment - Dialog title
  ///
  /// In en, this message translates to:
  /// **'Test environment host'**
  String get dev_preferences_test_environment_dialog_title;

  /// User dev preferences - Enable ML Kit - Title
  ///
  /// In en, this message translates to:
  /// **'Use ML Kit'**
  String get dev_preferences_ml_kit_title;

  /// User dev preferences - Enable ML Kit - Subtitle
  ///
  /// In en, this message translates to:
  /// **'then you have to restart this app'**
  String get dev_preferences_ml_kit_subtitle;

  /// User dev preferences - Additional buttons on product page - Title
  ///
  /// In en, this message translates to:
  /// **'Additional button on product page'**
  String get dev_preferences_product_additional_features_title;

  /// User dev preferences - Additional buttons on product page - Subtitle
  ///
  /// In en, this message translates to:
  /// **'Edit ingredients via a knowledge panel button'**
  String get dev_preferences_edit_ingredients_title;

  /// User dev preferences - Export history - Title
  ///
  /// In en, this message translates to:
  /// **'Export History'**
  String get dev_preferences_export_history_title;

  /// User dev preferences - Export history - Item - Error
  ///
  /// In en, this message translates to:
  /// **'exception'**
  String get dev_preferences_export_history_progress_error;

  /// User dev preferences - Export history - Item - Found
  ///
  /// In en, this message translates to:
  /// **'product found'**
  String get dev_preferences_export_history_progress_found;

  /// User dev preferences - Export history - Item - Not found
  ///
  /// In en, this message translates to:
  /// **'product NOT found'**
  String get dev_preferences_export_history_progress_not_found;

  /// User dev preferences - Export history - Dialog title
  ///
  /// In en, this message translates to:
  /// **'Export history'**
  String get dev_preferences_export_history_dialog_title;

  /// User dev preferences - Positive button label
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get dev_preferences_button_positive;

  /// User dev preferences - Negative button label
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get dev_preferences_button_negative;

  /// No description provided for @dev_preferences_migration_title.
  ///
  /// In en, this message translates to:
  /// **'Data migration from V1'**
  String get dev_preferences_migration_title;

  /// No description provided for @dev_preferences_migration_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String dev_preferences_migration_subtitle(String status);

  /// No description provided for @dev_preferences_migration_status_already_done.
  ///
  /// In en, this message translates to:
  /// **'success or fresh install'**
  String get dev_preferences_migration_status_already_done;

  /// No description provided for @dev_preferences_migration_status_success.
  ///
  /// In en, this message translates to:
  /// **'success'**
  String get dev_preferences_migration_status_success;

  /// No description provided for @dev_preferences_migration_status_error.
  ///
  /// In en, this message translates to:
  /// **'error'**
  String get dev_preferences_migration_status_error;

  /// No description provided for @dev_preferences_migration_status_in_progress.
  ///
  /// In en, this message translates to:
  /// **'in progress'**
  String get dev_preferences_migration_status_in_progress;

  /// No description provided for @dev_preferences_migration_status_required.
  ///
  /// In en, this message translates to:
  /// **'required (click to start)'**
  String get dev_preferences_migration_status_required;

  /// No description provided for @dev_preferences_migration_status_not_started.
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get dev_preferences_migration_status_not_started;

  /// User dev preferences - Import history - Subtitle
  ///
  /// In en, this message translates to:
  /// **'Will clear history and put 3 products in there'**
  String get dev_preferences_import_history_subtitle;

  /// News dev preferences - Custom URL for news - Title
  ///
  /// In en, this message translates to:
  /// **'Custom URL for news'**
  String get dev_preferences_news_custom_url_title;

  /// News dev preferences - Custom URL for news - Title
  ///
  /// In en, this message translates to:
  /// **'URL of the JSON file:'**
  String get dev_preferences_news_custom_url_subtitle;

  /// Message to show when the custom news URL is not set
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get dev_preferences_news_custom_url_empty_value;

  /// News dev preferences - Status - Title
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get dev_preferences_news_provider_status_title;

  /// News dev preferences - Custom URL for news - Subtitle
  ///
  /// In en, this message translates to:
  /// **'Last refresh: {date}'**
  String dev_preferences_news_provider_status_subtitle(String date);

  /// No description provided for @product_type_label_food.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get product_type_label_food;

  /// No description provided for @product_type_label_beauty.
  ///
  /// In en, this message translates to:
  /// **'Personal care'**
  String get product_type_label_beauty;

  /// No description provided for @product_type_label_pet_food.
  ///
  /// In en, this message translates to:
  /// **'Pet food'**
  String get product_type_label_pet_food;

  /// No description provided for @product_type_label_product.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get product_type_label_product;

  /// No description provided for @product_type_label_unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get product_type_label_unknown;

  /// No description provided for @product_type_selection_title.
  ///
  /// In en, this message translates to:
  /// **'Product type'**
  String get product_type_selection_title;

  /// No description provided for @product_type_selection_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Select the type of this product'**
  String get product_type_selection_subtitle;

  /// Error message about product type that needs to be set
  ///
  /// In en, this message translates to:
  /// **'You need to select a product type first!'**
  String get product_type_selection_empty;

  /// Error message about product type that cannot be set again
  ///
  /// In en, this message translates to:
  /// **'You cannot change the product type ({productType})!'**
  String product_type_selection_already(String productType);

  /// No description provided for @prices_app_dev_mode_flag.
  ///
  /// In en, this message translates to:
  /// **'Shortcut to Prices app on product page'**
  String get prices_app_dev_mode_flag;

  /// No description provided for @prices_app_button.
  ///
  /// In en, this message translates to:
  /// **'Go to Prices app'**
  String get prices_app_button;

  /// No description provided for @prices_website_button.
  ///
  /// In en, this message translates to:
  /// **'Open on the Open Prices website'**
  String get prices_website_button;

  /// No description provided for @prices_bulk_proof_upload_select.
  ///
  /// In en, this message translates to:
  /// **'Add price tags directly from gallery'**
  String get prices_bulk_proof_upload_select;

  /// No description provided for @prices_bulk_proof_upload_warning.
  ///
  /// In en, this message translates to:
  /// **'Once you\'ve selected images, you won\'t be able to edit them!'**
  String get prices_bulk_proof_upload_warning;

  /// No description provided for @prices_bulk_proof_upload_warning_ai.
  ///
  /// In en, this message translates to:
  /// **'AI will run on your proofs to extract prices.'**
  String get prices_bulk_proof_upload_warning_ai;

  /// No description provided for @prices_bulk_proof_upload_community_switch.
  ///
  /// In en, this message translates to:
  /// **'Allow the community to validate prices extracted by AI.'**
  String get prices_bulk_proof_upload_community_switch;

  /// No description provided for @prices_bulk_proof_upload_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Multiple Price Tags'**
  String get prices_bulk_proof_upload_subtitle;

  /// No description provided for @prices_bulk_proof_upload_title.
  ///
  /// In en, this message translates to:
  /// **'Bulk Proof Upload'**
  String get prices_bulk_proof_upload_title;

  /// No description provided for @prices_bulk_proof_upload_step_selecting.
  ///
  /// In en, this message translates to:
  /// **'Selecting files'**
  String get prices_bulk_proof_upload_step_selecting;

  /// No description provided for @prices_bulk_proof_upload_step_starting.
  ///
  /// In en, this message translates to:
  /// **'Starting the upload'**
  String get prices_bulk_proof_upload_step_starting;

  /// A message stating the current copy step
  ///
  /// In en, this message translates to:
  /// **'Locally copying file #{index}/{count}'**
  String prices_bulk_proof_upload_step_copying(int index, int count);

  /// A message stating the current upload step
  ///
  /// In en, this message translates to:
  /// **'Preparing upload #{index}/{count}'**
  String prices_bulk_proof_upload_step_preparing(int index, int count);

  /// A message stating the current error step
  ///
  /// In en, this message translates to:
  /// **'Failed at image #{index}/{count}'**
  String prices_bulk_proof_upload_step_error(int index, int count);

  /// No description provided for @prices_generic_title.
  ///
  /// In en, this message translates to:
  /// **'Prices'**
  String get prices_generic_title;

  /// No description provided for @prices_add_n_prices.
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =1{Add a price} other{Add {count} prices}}'**
  String prices_add_n_prices(num count);

  /// No description provided for @prices_send_n_prices.
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =1{Send the price} other{Send {count} prices}}'**
  String prices_send_n_prices(num count);

  /// No description provided for @prices_add_an_item.
  ///
  /// In en, this message translates to:
  /// **'Add an item'**
  String get prices_add_an_item;

  /// No description provided for @prices_add_a_price.
  ///
  /// In en, this message translates to:
  /// **'Add a price'**
  String get prices_add_a_price;

  /// No description provided for @prices_add_a_receipt.
  ///
  /// In en, this message translates to:
  /// **'Add a receipt'**
  String get prices_add_a_receipt;

  /// No description provided for @prices_add_price_tags.
  ///
  /// In en, this message translates to:
  /// **'Add price tags'**
  String get prices_add_price_tags;

  /// Error message about barcode being already there
  ///
  /// In en, this message translates to:
  /// **'This barcode ({barcode}) is already in the list!'**
  String prices_barcode_already(String barcode);

  /// No description provided for @prices_barcode_search_not_found.
  ///
  /// In en, this message translates to:
  /// **'Product not found'**
  String get prices_barcode_search_not_found;

  /// No description provided for @prices_barcode_search_none_yet.
  ///
  /// In en, this message translates to:
  /// **'No product yet'**
  String get prices_barcode_search_none_yet;

  /// Dialog title about barcode look-up
  ///
  /// In en, this message translates to:
  /// **'Looking for {barcode}'**
  String prices_barcode_search_running(String barcode);

  /// No description provided for @prices_barcode_enter.
  ///
  /// In en, this message translates to:
  /// **'Enter the Barcode'**
  String get prices_barcode_enter;

  /// No description provided for @prices_category_enter.
  ///
  /// In en, this message translates to:
  /// **'Item without barcode'**
  String get prices_category_enter;

  /// Title for PricePer.kilogram
  ///
  /// In en, this message translates to:
  /// **'Price per kilogram'**
  String get prices_per_kilogram;

  /// Title for PricePer.unit
  ///
  /// In en, this message translates to:
  /// **'Price per unit'**
  String get prices_per_unit;

  /// Short title for PricePer.kilogram
  ///
  /// In en, this message translates to:
  /// **' / kg'**
  String get prices_per_kilogram_short;

  /// Short title for PricePer.unit
  ///
  /// In en, this message translates to:
  /// **' / unit'**
  String get prices_per_unit_short;

  /// No description provided for @prices_category_title.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get prices_category_title;

  /// No description provided for @prices_category_mandatory.
  ///
  /// In en, this message translates to:
  /// **'Mandatory'**
  String get prices_category_mandatory;

  /// No description provided for @prices_category_optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get prices_category_optional;

  /// No description provided for @prices_origins_title.
  ///
  /// In en, this message translates to:
  /// **'Origins'**
  String get prices_origins_title;

  /// No description provided for @prices_category_error_mandatory.
  ///
  /// In en, this message translates to:
  /// **'The category is mandatory'**
  String get prices_category_error_mandatory;

  /// No description provided for @prices_barcode_reader_action.
  ///
  /// In en, this message translates to:
  /// **'Barcode reader'**
  String get prices_barcode_reader_action;

  /// No description provided for @prices_view_prices.
  ///
  /// In en, this message translates to:
  /// **'View the prices'**
  String get prices_view_prices;

  /// No description provided for @prices_list_title.
  ///
  /// In en, this message translates to:
  /// **'Price list'**
  String get prices_list_title;

  /// Label for the number of prices in the list (please inject the line break at the middle)
  ///
  /// In en, this message translates to:
  /// **'Number of\nprices'**
  String get prices_list_count;

  /// Button to add a new price in the list (please inject the line break at the middle)
  ///
  /// In en, this message translates to:
  /// **'Add a\nnew price'**
  String get prices_list_add_new_price;

  /// No description provided for @prices_list_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No price yet!'**
  String get prices_list_empty_title;

  /// No description provided for @prices_list_empty_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Be the first to add one:\nBy scanning a **receipt** or a **price tag**!'**
  String get prices_list_empty_subtitle;

  /// No description provided for @prices_entry_shop_not_found.
  ///
  /// In en, this message translates to:
  /// **'Unknown store'**
  String get prices_entry_shop_not_found;

  /// Title of the menu for a price entry
  ///
  /// In en, this message translates to:
  /// **'Price entry from \"{user}\"'**
  String prices_entry_menu_title(String user);

  /// No description provided for @prices_entry_menu_open_product.
  ///
  /// In en, this message translates to:
  /// **'View product details'**
  String get prices_entry_menu_open_product;

  /// No description provided for @prices_entry_menu_open_product_prices.
  ///
  /// In en, this message translates to:
  /// **'View all prices for this product'**
  String get prices_entry_menu_open_product_prices;

  /// No description provided for @prices_entry_menu_open_proof.
  ///
  /// In en, this message translates to:
  /// **'View proof'**
  String get prices_entry_menu_open_proof;

  /// No description provided for @prices_entry_menu_my_prices.
  ///
  /// In en, this message translates to:
  /// **'View my other prices'**
  String get prices_entry_menu_my_prices;

  /// No description provided for @prices_entry_menu_author_prices.
  ///
  /// In en, this message translates to:
  /// **'View other prices by the author'**
  String get prices_entry_menu_author_prices;

  /// No description provided for @prices_entry_menu_shop_prices.
  ///
  /// In en, this message translates to:
  /// **'View other prices from the shop'**
  String get prices_entry_menu_shop_prices;

  /// A card summarizing the number of prices for a product
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =1{1 price} other{{count} prices}} for {product}'**
  String prices_product_accessibility_summary(int count, String product);

  /// Number of prices for one-page result
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =0{No price yet} =1{Only one price} other{All {count} prices}}'**
  String prices_list_length_one_page(int count);

  /// Number of prices for one-page result
  ///
  /// In en, this message translates to:
  /// **'Latest {pageSize} prices (total: {total})'**
  String prices_list_length_many_pages(int pageSize, int total);

  /// Accessibility label for a price entry
  ///
  /// In en, this message translates to:
  /// **'Price: {price} / Store: \"{location}\" / Published on {date} by \"{user}\"'**
  String prices_entry_accessibility_label(
    String price,
    String location,
    String date,
    String user,
  );

  /// Button to open the proofs of a user
  ///
  /// In en, this message translates to:
  /// **'Open proofs of \"{user}\"'**
  String prices_open_user_proofs(String user);

  /// Button to open a proof
  ///
  /// In en, this message translates to:
  /// **'Open price proof'**
  String get prices_open_proof;

  /// Number of proofs for one-page result
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =0{No proof yet} =1{Only one proof} other{All {count} proofs}}'**
  String prices_proofs_list_length_one_page(int count);

  /// Number of proofs for one-page result
  ///
  /// In en, this message translates to:
  /// **'Latest {pageSize} proofs (total: {total})'**
  String prices_proofs_list_length_many_pages(int pageSize, int total);

  /// No description provided for @prices_users_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No contributor yet!'**
  String get prices_users_empty_title;

  /// No description provided for @prices_users_empty_explanation.
  ///
  /// In en, this message translates to:
  /// **'Be the first to add a price!'**
  String get prices_users_empty_explanation;

  /// Number of users for one-page result
  ///
  /// In en, this message translates to:
  /// **'Top {pageSize} contributors (total: {total})'**
  String prices_users_list_length_many_pages(int pageSize, int total);

  /// No description provided for @prices_locations_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No shop yet!'**
  String get prices_locations_empty_title;

  /// No description provided for @prices_locations_empty_explanation.
  ///
  /// In en, this message translates to:
  /// **'Be the first to add a price!'**
  String get prices_locations_empty_explanation;

  /// Number of locations for one-page result
  ///
  /// In en, this message translates to:
  /// **'Top {pageSize} locations (total: {total})'**
  String prices_locations_list_length_many_pages(int pageSize, int total);

  /// Number of proofs, for a button
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =0{No proof} =1{One proof} other{{count} proofs}}'**
  String prices_button_count_proof(int count);

  /// Number of products, for a button
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =0{No product} =1{One product} other{{count} products}}'**
  String prices_button_count_product(int count);

  /// Number of users, for a button
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =0{No user} =1{One user} other{{count} users}}'**
  String prices_button_count_user(int count);

  /// Number of prices, for a button
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =0{No price} =1{One price} other{{count} prices}}'**
  String prices_button_count_price(int count);

  /// No description provided for @prices_amount_existing_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Price previously added'**
  String get prices_amount_existing_subtitle;

  /// No description provided for @prices_amount_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get prices_amount_subtitle;

  /// No description provided for @prices_amount_is_discounted.
  ///
  /// In en, this message translates to:
  /// **'Is discounted?'**
  String get prices_amount_is_discounted;

  /// No description provided for @prices_amount_price_normal.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get prices_amount_price_normal;

  /// No description provided for @prices_amount_price_discounted.
  ///
  /// In en, this message translates to:
  /// **'Discounted price'**
  String get prices_amount_price_discounted;

  /// No description provided for @prices_amount_price_not_discounted.
  ///
  /// In en, this message translates to:
  /// **'Original price'**
  String get prices_amount_price_not_discounted;

  /// No description provided for @prices_amount_no_product.
  ///
  /// In en, this message translates to:
  /// **'One product is missing!'**
  String get prices_amount_no_product;

  /// No description provided for @prices_amount_price_incorrect.
  ///
  /// In en, this message translates to:
  /// **'Incorrect value'**
  String get prices_amount_price_incorrect;

  /// No description provided for @prices_amount_price_mandatory.
  ///
  /// In en, this message translates to:
  /// **'Mandatory value'**
  String get prices_amount_price_mandatory;

  /// No description provided for @prices_amount_update_currency.
  ///
  /// In en, this message translates to:
  /// **'Update currency'**
  String get prices_amount_update_currency;

  /// No description provided for @prices_currency_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get prices_currency_subtitle;

  /// No description provided for @prices_date_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get prices_date_subtitle;

  /// No description provided for @prices_location_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get prices_location_subtitle;

  /// No description provided for @prices_location_find.
  ///
  /// In en, this message translates to:
  /// **'Find a shop'**
  String get prices_location_find;

  /// No description provided for @prices_location_mandatory.
  ///
  /// In en, this message translates to:
  /// **'You need to select a shop!'**
  String get prices_location_mandatory;

  /// No description provided for @prices_location_search_broader.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find what you were looking for? Let\'s try a broader search!'**
  String get prices_location_search_broader;

  /// No description provided for @prices_location_open_map.
  ///
  /// In en, this message translates to:
  /// **'View the shop on the map'**
  String get prices_location_open_map;

  /// No description provided for @prices_location_edit.
  ///
  /// In en, this message translates to:
  /// **'Select another shop'**
  String get prices_location_edit;

  /// No description provided for @prices_proof_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Proof'**
  String get prices_proof_subtitle;

  /// No description provided for @prices_proof_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No proof yet!'**
  String get prices_proof_empty_title;

  /// No description provided for @prices_proof_empty_explanation.
  ///
  /// In en, this message translates to:
  /// **'Start by adding a photo of a **receipt** or a **price tag**!'**
  String get prices_proof_empty_explanation;

  /// No description provided for @prices_proof_find.
  ///
  /// In en, this message translates to:
  /// **'Select a proof'**
  String get prices_proof_find;

  /// No description provided for @prices_proof_change.
  ///
  /// In en, this message translates to:
  /// **'Change proof'**
  String get prices_proof_change;

  /// No description provided for @prices_proof_receipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get prices_proof_receipt;

  /// No description provided for @prices_proof_price_tag.
  ///
  /// In en, this message translates to:
  /// **'Price tag'**
  String get prices_proof_price_tag;

  /// No description provided for @prices_proof_mandatory.
  ///
  /// In en, this message translates to:
  /// **'You need to select a proof!'**
  String get prices_proof_mandatory;

  /// No description provided for @prices_add_validation_error.
  ///
  /// In en, this message translates to:
  /// **'Validation error'**
  String get prices_add_validation_error;

  /// No description provided for @prices_privacy_warning_title.
  ///
  /// In en, this message translates to:
  /// **'Privacy warning'**
  String get prices_privacy_warning_title;

  /// Very small text, in the context of prices, to say that the product is unknown
  ///
  /// In en, this message translates to:
  /// **'Unknown product'**
  String get prices_unknown_product;

  /// No description provided for @prices_privacy_warning_main_message.
  ///
  /// In en, this message translates to:
  /// **'Prices **will be public**, along with the store they refer to.\n\nThat might allow people who know about your Open Food Facts pseudonym to:\n'**
  String get prices_privacy_warning_main_message;

  /// No description provided for @prices_privacy_warning_message_bullet_1.
  ///
  /// In en, this message translates to:
  /// **'Infer in which area you live'**
  String get prices_privacy_warning_message_bullet_1;

  /// No description provided for @prices_privacy_warning_message_bullet_2.
  ///
  /// In en, this message translates to:
  /// **'Know what you are buying'**
  String get prices_privacy_warning_message_bullet_2;

  /// No description provided for @prices_privacy_warning_sub_message.
  ///
  /// In en, this message translates to:
  /// **'If you are uneasy with that, please change your pseudonym, or create a new Open Food Facts account and log into the app with it.'**
  String get prices_privacy_warning_sub_message;

  /// No description provided for @i_refuse.
  ///
  /// In en, this message translates to:
  /// **'I refuse'**
  String get i_refuse;

  /// No description provided for @i_accept.
  ///
  /// In en, this message translates to:
  /// **'I accept'**
  String get i_accept;

  /// No description provided for @prices_currency_change_proposal_title.
  ///
  /// In en, this message translates to:
  /// **'Change the currency?'**
  String get prices_currency_change_proposal_title;

  /// Message to ask the user if they want to change the currency
  ///
  /// In en, this message translates to:
  /// **'Your current currency is **{currency}**. Would you like to change it to **{newCurrency}**?'**
  String prices_currency_change_proposal_message(
    String currency,
    String newCurrency,
  );

  /// Button to approve the currency change
  ///
  /// In en, this message translates to:
  /// **'Yes, use {newCurrency}'**
  String prices_currency_change_proposal_action_approve(String newCurrency);

  /// Button to cancel the currency change
  ///
  /// In en, this message translates to:
  /// **'No, keep {currency}'**
  String prices_currency_change_proposal_action_cancel(String currency);

  /// Menu item to open the Open Prices guide
  ///
  /// In en, this message translates to:
  /// **'Know more about Open Prices'**
  String get prices_menu_know_more;

  /// No description provided for @prices_discount_type.
  ///
  /// In en, this message translates to:
  /// **'Discount type'**
  String get prices_discount_type;

  /// No description provided for @prices_discount_type_quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity discount'**
  String get prices_discount_type_quantity;

  /// No description provided for @prices_discount_type_sale.
  ///
  /// In en, this message translates to:
  /// **'Sale'**
  String get prices_discount_type_sale;

  /// No description provided for @prices_discount_type_seasonal.
  ///
  /// In en, this message translates to:
  /// **'Seasonal'**
  String get prices_discount_type_seasonal;

  /// No description provided for @prices_discount_type_loyalty_program.
  ///
  /// In en, this message translates to:
  /// **'Loyalty program'**
  String get prices_discount_type_loyalty_program;

  /// No description provided for @prices_discount_type_expires_soon.
  ///
  /// In en, this message translates to:
  /// **'Expires soon'**
  String get prices_discount_type_expires_soon;

  /// No description provided for @prices_discount_type_pick_it_yourself.
  ///
  /// In en, this message translates to:
  /// **'Pick it yourself'**
  String get prices_discount_type_pick_it_yourself;

  /// No description provided for @prices_discount_type_second_hand.
  ///
  /// In en, this message translates to:
  /// **'Second hand'**
  String get prices_discount_type_second_hand;

  /// No description provided for @prices_discount_type_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get prices_discount_type_other;

  /// Short description of a discount type, under its name in the discount type menu
  ///
  /// In en, this message translates to:
  /// **'Tiered pricing, bundles, 2nd at -50%'**
  String get prices_discount_type_quantity_subtitle;

  /// Short description of a discount type, under its name in the discount type menu
  ///
  /// In en, this message translates to:
  /// **'Special offers'**
  String get prices_discount_type_sale_subtitle;

  /// Short description of a discount type, under its name in the discount type menu
  ///
  /// In en, this message translates to:
  /// **'End of line, sales, one-off arrivals'**
  String get prices_discount_type_seasonal_subtitle;

  /// Short description of a discount type, under its name in the discount type menu
  ///
  /// In en, this message translates to:
  /// **'Card benefit, cashback, loyalty price'**
  String get prices_discount_type_loyalty_program_subtitle;

  /// Short description of a discount type, under its name in the discount type menu
  ///
  /// In en, this message translates to:
  /// **'Short date, anti-waste, clearance'**
  String get prices_discount_type_expires_soon_subtitle;

  /// Short description of a discount type, under its name in the discount type menu
  ///
  /// In en, this message translates to:
  /// **'On-site harvest, direct from the producer, 5% off for pick-up (click & collect)'**
  String get prices_discount_type_pick_it_yourself_subtitle;

  /// Short description of a discount type, under its name in the discount type menu
  ///
  /// In en, this message translates to:
  /// **'Second hand, refurbished, already used'**
  String get prices_discount_type_second_hand_subtitle;

  /// Short description of a discount type, under its name in the discount type menu
  ///
  /// In en, this message translates to:
  /// **'Other reason for a price reduction'**
  String get prices_discount_type_other_subtitle;

  /// User dev preferences - Import history - Result successful
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get dev_preferences_import_history_result_success;

  /// No description provided for @dev_mode_section_server.
  ///
  /// In en, this message translates to:
  /// **'Server configuration'**
  String get dev_mode_section_server;

  /// No description provided for @dev_mode_section_news.
  ///
  /// In en, this message translates to:
  /// **'News provider configuration'**
  String get dev_mode_section_news;

  /// No description provided for @dev_mode_section_product_page.
  ///
  /// In en, this message translates to:
  /// **'Product page'**
  String get dev_mode_section_product_page;

  /// No description provided for @dev_mode_section_ui.
  ///
  /// In en, this message translates to:
  /// **'User Interface'**
  String get dev_mode_section_ui;

  /// No description provided for @dev_mode_section_experimental_features.
  ///
  /// In en, this message translates to:
  /// **'Experimental features'**
  String get dev_mode_section_experimental_features;

  /// User dev preferences - Disable Green Score - Title
  ///
  /// In en, this message translates to:
  /// **'Exclude Green Score'**
  String get dev_mode_hide_environmental_score_title;

  /// User dev preferences - Enable Spellchecker on OCR screens - Title
  ///
  /// In en, this message translates to:
  /// **'Use a spellchecker for OCR screens'**
  String get dev_mode_spellchecker_for_ocr_title;

  /// User dev preferences - Enable Spellchecker on OCR screens - Subtitle
  ///
  /// In en, this message translates to:
  /// **'(Ingredients and packaging)'**
  String get dev_mode_spellchecker_for_ocr_subtitle;

  /// User dev preferences - Reset app language - Title
  ///
  /// In en, this message translates to:
  /// **'Reset app language'**
  String get dev_mode_reset_app_language_title;

  /// User dev preferences - Add cards - Title
  ///
  /// In en, this message translates to:
  /// **'Add cards'**
  String get dev_mode_add_demo_cards_language_title;

  /// User dev preferences - Switch server environment (Open Prices) - Title
  ///
  /// In en, this message translates to:
  /// **'Switch between prices.openfoodfacts.org (PROD) and test env'**
  String get dev_mode_openprices_switch_env_title;

  /// A tooltip to explain the Pen button near a search term -> it allows to reuse the item
  ///
  /// In en, this message translates to:
  /// **'Reuse and edit this search'**
  String get search_history_item_edit_tooltip;

  /// A tooltip to explain the Remove button near a search term
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get search_history_item_remove_tooltip;

  /// Product search list - No more results available
  ///
  /// In en, this message translates to:
  /// **'You\'ve downloaded all the {totalSize} products.'**
  String product_search_no_more_results(int totalSize);

  /// Product search list - Button to download more results
  ///
  /// In en, this message translates to:
  /// **'Download {count} more products\nAlready downloaded {downloaded} out of {totalSize}.'**
  String product_search_button_download_more(
    int count,
    int downloaded,
    int totalSize,
  );

  /// This message will be displayed when a search is in progress.
  ///
  /// In en, this message translates to:
  /// **'Your search of {search} is in progress.\n\nPlease wait a few seconds…'**
  String product_search_loading_message(Object search);

  /// Product search list - Error message shown when loading the next page of results fails
  ///
  /// In en, this message translates to:
  /// **'Could not load more results'**
  String get product_search_could_not_load_more_results;

  /// User search (contributor): list tile title
  ///
  /// In en, this message translates to:
  /// **'Products I added'**
  String get user_search_contributor_title;

  /// User search (informer): list tile title
  ///
  /// In en, this message translates to:
  /// **'Products I edited'**
  String get user_search_informer_title;

  /// User search (photographer): list tile title
  ///
  /// In en, this message translates to:
  /// **'Products I photographed'**
  String get user_search_photographer_title;

  /// User search (to be completed): list tile title
  ///
  /// In en, this message translates to:
  /// **'My to-be-completed products'**
  String get user_search_to_be_completed_title;

  /// User prices: list tile title
  ///
  /// In en, this message translates to:
  /// **'My prices'**
  String get user_search_prices_title;

  /// User proofs: list tile title
  ///
  /// In en, this message translates to:
  /// **'My proofs'**
  String get user_search_proofs_title;

  /// User proof: page title
  ///
  /// In en, this message translates to:
  /// **'My proof'**
  String get user_search_proof_title;

  /// Proof viewer: page title (when not the user proof)
  ///
  /// In en, this message translates to:
  /// **'Proof from \"{user}\"'**
  String search_proof_title(String user);

  /// No description provided for @proof_action_open_external.
  ///
  /// In en, this message translates to:
  /// **'Open the image in an external browser'**
  String get proof_action_open_external;

  /// No description provided for @proof_action_experimental_assistant.
  ///
  /// In en, this message translates to:
  /// **'Experimental - open proof assistant'**
  String get proof_action_experimental_assistant;

  /// User prices (everybody except me): list tile title
  ///
  /// In en, this message translates to:
  /// **'Contributor prices: {user}'**
  String user_any_search_prices_title(String user);

  /// Latest prices: list tile title
  ///
  /// In en, this message translates to:
  /// **'Latest Prices added'**
  String get all_search_prices_latest_title;

  /// Top price users: list tile title
  ///
  /// In en, this message translates to:
  /// **'Top price contributors'**
  String get all_search_prices_top_user_title;

  /// Top price locations: list tile title
  ///
  /// In en, this message translates to:
  /// **'Stores with the most prices'**
  String get all_search_prices_top_location_title;

  /// No description provided for @prices_contribution_assistant.
  ///
  /// In en, this message translates to:
  /// **'Price Contribution Assistant'**
  String get prices_contribution_assistant;

  /// List of prices to validate
  ///
  /// In en, this message translates to:
  /// **'Price Validation Assistant'**
  String get prices_validation_assistant;

  /// Community challenges of open prices
  ///
  /// In en, this message translates to:
  /// **'Challenges'**
  String get prices_challenges_page;

  /// Upload multiple proofs
  ///
  /// In en, this message translates to:
  /// **'Add Multiple Proofs'**
  String get prices_multiple_proof_addition_system;

  /// Top price locations: list tile title
  ///
  /// In en, this message translates to:
  /// **'Prices in a store'**
  String get all_search_prices_top_location_single_title;

  /// Top price products: list tile title
  ///
  /// In en, this message translates to:
  /// **'Products with the most prices'**
  String get all_search_prices_top_product_title;

  /// All products to be completed: list tile title
  ///
  /// In en, this message translates to:
  /// **'All to-be-completed products'**
  String get all_search_to_be_completed_title;

  /// Help categorize products in your country: list tile title
  ///
  /// In en, this message translates to:
  /// **'Help categorise products in your country'**
  String get categorize_products_country_title;

  /// Product edition - FAB actions - retake a picture
  ///
  /// In en, this message translates to:
  /// **'Retake photo'**
  String get edit_product_action_retake_picture;

  /// Product edition - FAB actions - take a picture
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get edit_product_action_take_picture;

  /// Product edition - FAB actions - confirm
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get edit_product_action_confirm;

  /// User consent for terms of use (line 1)
  ///
  /// In en, this message translates to:
  /// **'I agree to the Open Food Facts '**
  String get signup_page_terms_of_use_line1;

  /// User consent for terms of use (line 2)
  ///
  /// In en, this message translates to:
  /// **'terms of use and contribution'**
  String get signup_page_terms_of_use_line2;

  /// Consent Analytics icon semantics label
  ///
  /// In en, this message translates to:
  /// **'Analytics icon'**
  String get analytics_consent_image_semantic_label;

  /// Knowledge panel page template - Error while loading future
  ///
  /// In en, this message translates to:
  /// **'Fatal Error: {error}'**
  String knowledge_panel_page_loading_error(Object? error);

  /// Preferences page - Error while loading future
  ///
  /// In en, this message translates to:
  /// **'Fatal Error: {error}'**
  String preferences_page_loading_error(Object? error);

  /// Summary card - Button to add details about the product
  ///
  /// In en, this message translates to:
  /// **'Complete basic details'**
  String get summary_card_button_add_basic_details;

  /// Edit photo button label
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit_photo_button_label;

  /// Edit 'unselect photo' button label
  ///
  /// In en, this message translates to:
  /// **'Unselect photo'**
  String get edit_photo_unselect_button_label;

  /// Button of the bottom sheet asking to confirm that a photo should be unselected: close it without unselecting
  ///
  /// In en, this message translates to:
  /// **'Keep the photo'**
  String get confirm_keep_photo;

  /// Edit 'select existing image' button label
  ///
  /// In en, this message translates to:
  /// **'Select an existing image'**
  String get edit_photo_select_existing_button_label;

  /// Page title
  ///
  /// In en, this message translates to:
  /// **'Existing images'**
  String get edit_photo_select_existing_all_label;

  /// Page title
  ///
  /// In en, this message translates to:
  /// **'Select an image by clicking on it'**
  String get edit_photo_select_existing_all_subtitle;

  /// Dialog label
  ///
  /// In en, this message translates to:
  /// **'Retrieving existing images…'**
  String get edit_photo_select_existing_download_label;

  /// Error message
  ///
  /// In en, this message translates to:
  /// **'There are no images previously uploaded related to this product.'**
  String get edit_photo_select_existing_downloaded_none;

  /// Warning message: for this product and this field, there are 'translated' images, but not in that language
  ///
  /// In en, this message translates to:
  /// **'No image in that language yet'**
  String get edit_photo_language_not_this_one;

  /// Warning message: for this product and this field, there are no images at all, in any language
  ///
  /// In en, this message translates to:
  /// **'No image yet'**
  String get edit_photo_language_none;

  /// Categories picker screen title
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get category_picker_screen_title;

  /// No description provided for @basic_details.
  ///
  /// In en, this message translates to:
  /// **'Basic Details'**
  String get basic_details;

  /// No description provided for @product_name.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get product_name;

  /// Title for the section to edit the product name (in multiple languages)
  ///
  /// In en, this message translates to:
  /// **'Product Names'**
  String get product_names;

  /// Button to add a new translation for the product name
  ///
  /// In en, this message translates to:
  /// **'Add a new translation'**
  String get add_basic_details_product_name_add_translation;

  /// Warning message displayed on top of new translations for the product name
  ///
  /// In en, this message translates to:
  /// **'Before validating, please ensure you only add a translation **if the language is present on the packaging**'**
  String get add_basic_details_product_name_warning_translations;

  /// Button to view the front photo of the product (on top of the screen)
  ///
  /// In en, this message translates to:
  /// **'View front photo'**
  String get add_basic_details_product_name_open_photo;

  /// Button to take a photo of the front of the product (when there is no photo yet)
  ///
  /// In en, this message translates to:
  /// **'Take front photo'**
  String get add_basic_details_product_name_take_photo;

  /// Placeholder when the product name text-field is empty
  ///
  /// In en, this message translates to:
  /// **'Input the name of the product (eg: Nutella)'**
  String get add_basic_details_product_name_hint;

  /// Placeholder when the product name text-field is empty for cosmetics
  ///
  /// In en, this message translates to:
  /// **'Input the name of the product (eg: Micellar Water)'**
  String get add_basic_details_product_name_hint_beauty;

  /// Placeholder when the product name text-field is empty for pet food
  ///
  /// In en, this message translates to:
  /// **'Input the name of the product (eg: Dry Cat Food)'**
  String get add_basic_details_product_name_hint_pet_food;

  /// Placeholder when the product name text-field is empty for other products
  ///
  /// In en, this message translates to:
  /// **'Input the name of the product (eg: Ballpoint Pen)'**
  String get add_basic_details_product_name_hint_product;

  /// Title of the dialog to change the main language of the product name
  ///
  /// In en, this message translates to:
  /// **'Change the default language?'**
  String get add_basic_details_product_name_change_main_language_title;

  /// Content of the dialog to change the main language of the product name. Please keep the language surrounded by ** and "
  ///
  /// In en, this message translates to:
  /// **'Do you want the product\'s default language to be set to ‘{language}’?'**
  String add_basic_details_product_name_change_main_language_text(
    String language,
  );

  /// Title for the section with good examples
  ///
  /// In en, this message translates to:
  /// **'Good examples'**
  String get explanation_section_good_examples;

  /// Title for the section with bad examples
  ///
  /// In en, this message translates to:
  /// **'Bad examples'**
  String get explanation_section_bad_examples;

  /// Title for the help section about the product name
  ///
  /// In en, this message translates to:
  /// **'Good practices: Product name'**
  String get add_basic_details_product_name_help_title;

  /// Text explaining how to write the product name
  ///
  /// In en, this message translates to:
  /// **'The product name is the **main name printed on the packaging**. It can be a registered trademark.'**
  String get add_basic_details_product_name_help_info1;

  /// Text explaining how to write the product name
  ///
  /// In en, this message translates to:
  /// **'**Note:** Please don\'t add a translation **if the language is not present on the packaging**.'**
  String get add_basic_details_product_name_help_info2;

  /// A 1st good example for the product name (you can change it if necessary)
  ///
  /// In en, this message translates to:
  /// **'Nesquik'**
  String get add_basic_details_product_name_help_good_examples_1;

  /// A 1st good example for the product name (beauty)
  ///
  /// In en, this message translates to:
  /// **'Nivea Soft'**
  String get add_basic_details_product_name_help_good_examples_1_beauty;

  /// A 1st good example for the product name (pet food)
  ///
  /// In en, this message translates to:
  /// **'Pedigree Dentastix'**
  String get add_basic_details_product_name_help_good_examples_1_pet_food;

  /// A 1st good example for the product name (other products)
  ///
  /// In en, this message translates to:
  /// **'BIC Cristal'**
  String get add_basic_details_product_name_help_good_examples_1_product;

  /// A 2nd good example for the product name (you can change it if necessary)
  ///
  /// In en, this message translates to:
  /// **'Tomato Ketchup'**
  String get add_basic_details_product_name_help_good_examples_2;

  /// A 2nd good example for the product name (beauty)
  ///
  /// In en, this message translates to:
  /// **'Moisturizing Cream'**
  String get add_basic_details_product_name_help_good_examples_2_beauty;

  /// A 2nd good example for the product name (pet food)
  ///
  /// In en, this message translates to:
  /// **'Adult Salmon & Rice'**
  String get add_basic_details_product_name_help_good_examples_2_pet_food;

  /// A 2nd good example for the product name (other products)
  ///
  /// In en, this message translates to:
  /// **'AA Batteries'**
  String get add_basic_details_product_name_help_good_examples_2_product;

  /// Explanation for the first bad example
  ///
  /// In en, this message translates to:
  /// **'Don\'t include the brand in the name'**
  String get add_basic_details_product_name_help_bad_examples_1_explanation;

  /// First bad example for the product name
  ///
  /// In en, this message translates to:
  /// **'Tomato Ketchup **by Heinz**'**
  String get add_basic_details_product_name_help_bad_examples_1_example;

  /// First bad example for the product name (beauty)
  ///
  /// In en, this message translates to:
  /// **'Moisturizing Cream **by Nivea**'**
  String get add_basic_details_product_name_help_bad_examples_1_example_beauty;

  /// First bad example for the product name (pet food)
  ///
  /// In en, this message translates to:
  /// **'Adult Salmon & Rice **by Purina**'**
  String
  get add_basic_details_product_name_help_bad_examples_1_example_pet_food;

  /// First bad example for the product name (other products)
  ///
  /// In en, this message translates to:
  /// **'AA Batteries **by Duracell**'**
  String get add_basic_details_product_name_help_bad_examples_1_example_product;

  /// Explanation for the second bad example
  ///
  /// In en, this message translates to:
  /// **'Don\'t use symbols ®, ™, © or similar'**
  String get add_basic_details_product_name_help_bad_examples_2_explanation;

  /// Second bad example for the product name
  ///
  /// In en, this message translates to:
  /// **'Nesquik**®**'**
  String get add_basic_details_product_name_help_bad_examples_2_example;

  /// Second bad example for the product name (beauty)
  ///
  /// In en, this message translates to:
  /// **'Nivea Soft**®**'**
  String get add_basic_details_product_name_help_bad_examples_2_example_beauty;

  /// Second bad example for the product name (pet food)
  ///
  /// In en, this message translates to:
  /// **'Pedigree Dentastix**®**'**
  String
  get add_basic_details_product_name_help_bad_examples_2_example_pet_food;

  /// Second bad example for the product name (other products)
  ///
  /// In en, this message translates to:
  /// **'BIC Cristal**®**'**
  String get add_basic_details_product_name_help_bad_examples_2_example_product;

  /// The number of other translations for a product name (count is always >= 1)
  ///
  /// In en, this message translates to:
  /// **'{count,plural, one{{count} other translation} other{{count} other translations}}'**
  String add_basic_details_product_name_other_translations(int count);

  /// No description provided for @brand_name.
  ///
  /// In en, this message translates to:
  /// **'Brand name'**
  String get brand_name;

  /// No description provided for @brand_names.
  ///
  /// In en, this message translates to:
  /// **'Brand names'**
  String get brand_names;

  /// No description provided for @add_basic_details_brand_name_error.
  ///
  /// In en, this message translates to:
  /// **'Please enter the brand name'**
  String get add_basic_details_brand_name_error;

  /// Placeholder for the brand name input
  ///
  /// In en, this message translates to:
  /// **'Input brands (eg: Ferrero)'**
  String get add_basic_details_brand_names_hint;

  /// Placeholder for the brand name input (beauty)
  ///
  /// In en, this message translates to:
  /// **'Input brands (eg: L\'Oréal, Nivea…)'**
  String get add_basic_details_brand_names_hint_beauty;

  /// Placeholder for the brand name input (pet food)
  ///
  /// In en, this message translates to:
  /// **'Input brands (eg: Purina, Whiskas…)'**
  String get add_basic_details_brand_names_hint_pet_food;

  /// Placeholder for the brand name input (other products)
  ///
  /// In en, this message translates to:
  /// **'Input brands (eg: BIC, Philips…)'**
  String get add_basic_details_brand_names_hint_product;

  /// Title for the help section about the product brands
  ///
  /// In en, this message translates to:
  /// **'Good practices: Brands'**
  String get add_basic_details_product_brand_help_title;

  /// Text explaining how to write brands
  ///
  /// In en, this message translates to:
  /// **'Input **all the brands of the product**.'**
  String get add_basic_details_product_brand_help_info1;

  /// Text explaining how to write brands
  ///
  /// In en, this message translates to:
  /// **'Main brand'**
  String get add_basic_details_product_brand_help_info2_title;

  /// Text explaining how to write brands
  ///
  /// In en, this message translates to:
  /// **'The **main brand**, generally clearly displayed on the front pack, should be **entered first**.'**
  String get add_basic_details_product_brand_help_info2_content;

  /// Text explaining how to write brands
  ///
  /// In en, this message translates to:
  /// **'Other brands'**
  String get add_basic_details_product_brand_help_info3_title;

  /// Text explaining how to write brands
  ///
  /// In en, this message translates to:
  /// **'When sold **by a big company**:'**
  String get add_basic_details_product_brand_help_info3_item1_text;

  /// Text explaining how to write brands
  ///
  /// In en, this message translates to:
  /// **'**Actimel** is sold by **Danone**'**
  String get add_basic_details_product_brand_help_info3_item1_explanation;

  /// Text explaining how to write brands (beauty)
  ///
  /// In en, this message translates to:
  /// **'**Garnier** is sold by **L\'Oréal**'**
  String
  get add_basic_details_product_brand_help_info3_item1_explanation_beauty;

  /// Text explaining how to write brands (pet food)
  ///
  /// In en, this message translates to:
  /// **'**Felix** is sold by **Purina**'**
  String
  get add_basic_details_product_brand_help_info3_item1_explanation_pet_food;

  /// Text explaining how to write brands (other products)
  ///
  /// In en, this message translates to:
  /// **'**Duracell** is sold by **Berkshire Hathaway**'**
  String
  get add_basic_details_product_brand_help_info3_item1_explanation_product;

  /// Text explaining how to write brands
  ///
  /// In en, this message translates to:
  /// **'When sold with its brand **translated in multiple languages**:'**
  String get add_basic_details_product_brand_help_info3_item2_text;

  /// Text explaining how to write brands
  ///
  /// In en, this message translates to:
  /// **'**Nature Valley** is sometimes written **Val Nature**'**
  String get add_basic_details_product_brand_help_info3_item2_explanation;

  /// A 1st good example for the brand name (you can change it if necessary)
  ///
  /// In en, this message translates to:
  /// **'Nutella'**
  String get add_basic_details_product_brand_help_good_examples_1;

  /// A 1st good example for the brand name (beauty)
  ///
  /// In en, this message translates to:
  /// **'L\'Oréal'**
  String get add_basic_details_product_brand_help_good_examples_1_beauty;

  /// A 1st good example for the brand name (pet food)
  ///
  /// In en, this message translates to:
  /// **'Purina'**
  String get add_basic_details_product_brand_help_good_examples_1_pet_food;

  /// A 1st good example for the brand name (other products)
  ///
  /// In en, this message translates to:
  /// **'BIC'**
  String get add_basic_details_product_brand_help_good_examples_1_product;

  /// A 2nd good example for the brand name (you can change it if necessary)
  ///
  /// In en, this message translates to:
  /// **'Oreo, Mondelez'**
  String get add_basic_details_product_brand_help_good_examples_2;

  /// A 2nd good example for the brand name (beauty)
  ///
  /// In en, this message translates to:
  /// **'Garnier, L\'Oréal'**
  String get add_basic_details_product_brand_help_good_examples_2_beauty;

  /// A 2nd good example for the brand name (pet food)
  ///
  /// In en, this message translates to:
  /// **'Felix, Purina'**
  String get add_basic_details_product_brand_help_good_examples_2_pet_food;

  /// A 2nd good example for the brand name (other products)
  ///
  /// In en, this message translates to:
  /// **'Philips'**
  String get add_basic_details_product_brand_help_good_examples_2_product;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity and weight'**
  String get quantity;

  /// No description provided for @add_basic_details_quantity_hint.
  ///
  /// In en, this message translates to:
  /// **'Input the weight and if needed the quantity (eg : 4x100g)'**
  String get add_basic_details_quantity_hint;

  /// Title for the help section about the product quantity
  ///
  /// In en, this message translates to:
  /// **'Good practices: Quantity'**
  String get add_basic_details_product_quantity_help_title;

  /// Text explaining how to write quantity
  ///
  /// In en, this message translates to:
  /// **'Copy the value indicated on the product and **don\'t forget the units**.'**
  String get add_basic_details_product_quantity_help_info1;

  /// A 1st good example for the quantity (you can change it if necessary)
  ///
  /// In en, this message translates to:
  /// **'**230g** or **230 g**'**
  String get add_basic_details_product_quantity_help_good_examples_1;

  /// A 2nd good example for the quantity (you can change it if necessary)
  ///
  /// In en, this message translates to:
  /// **'**6** (for 6 eggs)'**
  String get add_basic_details_product_quantity_help_good_examples_2;

  /// A 2nd good example for the quantity (you can change it if necessary)
  ///
  /// In en, this message translates to:
  /// **'**3 x 150g**\n(for a product with 3 boxes, each of 150g)'**
  String get add_basic_details_product_quantity_help_good_examples_3;

  /// No description provided for @barcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get barcode;

  /// Displaying the raw barcode with label
  ///
  /// In en, this message translates to:
  /// **'Barcode: {barcode}'**
  String barcode_barcode(String barcode);

  /// No description provided for @barcode_invalid_error.
  ///
  /// In en, this message translates to:
  /// **'Invalid barcode'**
  String get barcode_invalid_error;

  /// No description provided for @basic_details_add_success.
  ///
  /// In en, this message translates to:
  /// **'Basic details added successfully'**
  String get basic_details_add_success;

  /// Error message when error occurs while submitting basic details
  ///
  /// In en, this message translates to:
  /// **'Unable to add basic details. Please try again after some time'**
  String get basic_details_add_error;

  /// No description provided for @clear_search.
  ///
  /// In en, this message translates to:
  /// **'Clear your search'**
  String get clear_search;

  /// Asking about whether to clear the history list or not
  ///
  /// In en, this message translates to:
  /// **'You\'re about to clear your entire history: are you sure you want to continue?'**
  String get confirm_clear;

  /// Button of the bottom sheet asking to confirm the removal of products from a list: close it without removing anything
  ///
  /// In en, this message translates to:
  /// **'Keep the products'**
  String get confirm_keep_products;

  /// No description provided for @alert_clear_selected_user_list.
  ///
  /// In en, this message translates to:
  /// **'You\'re about to clear selected items in your history'**
  String get alert_clear_selected_user_list;

  /// No description provided for @confirm_clear_selected_user_list.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to continue?'**
  String get confirm_clear_selected_user_list;

  /// No description provided for @alert_select_items_to_clear.
  ///
  /// In en, this message translates to:
  /// **'Please select one or more items to clear'**
  String get alert_select_items_to_clear;

  /// Asking about whether to clear the list or not
  ///
  /// In en, this message translates to:
  /// **'You\'re about to clear this list ({name}): are you sure you want to continue?'**
  String confirm_clear_user_list(String name);

  /// Title when asking about whether to delete the list or not
  ///
  /// In en, this message translates to:
  /// **'Delete the list?'**
  String get confirm_delete_user_list_title;

  /// Message when asking about whether to delete the list or not
  ///
  /// In en, this message translates to:
  /// **'You\'re about to delete the list \"{name}\".\nAre you sure you want to continue?'**
  String confirm_delete_user_list_message(String name);

  /// Button of the bottom sheet asking to confirm the deletion of a list: close it without deleting
  ///
  /// In en, this message translates to:
  /// **'Keep the list'**
  String get confirm_delete_user_list_keep;

  /// Button of the bottom sheet asking to confirm the deletion of a list: delete it
  ///
  /// In en, this message translates to:
  /// **'Delete the list'**
  String get confirm_delete_user_list_delete;

  /// Used when user selects a food preference. example: Vegan importance; mandatory
  ///
  /// In en, this message translates to:
  /// **'{name} importance: {id}'**
  String importance_label(String name, String id);

  /// Title about the user lists in the user preferences
  ///
  /// In en, this message translates to:
  /// **'Lists'**
  String get user_list_all_title;

  /// Small message when there are no user lists
  ///
  /// In en, this message translates to:
  /// **'Create your first list'**
  String get user_list_all_empty;

  /// Top title for the selection of a list
  ///
  /// In en, this message translates to:
  /// **'Select a list'**
  String get product_list_select;

  /// Length of a user product list
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =0{Empty list} =1{One product} other{{count} products}}'**
  String user_list_length(num count);

  /// Label for the add list button
  ///
  /// In en, this message translates to:
  /// **'Add list'**
  String get add_list_label;

  /// Tooltip (message displayed on long press) to open the user food preferences
  ///
  /// In en, this message translates to:
  /// **'Edit your food preferences'**
  String get open_food_preferences_tooltip;

  /// Label for the add photo button
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get add_photo_button_label;

  /// Label for the add PACKAGING photo button
  ///
  /// In en, this message translates to:
  /// **'Take photos of any packaging/recycling information'**
  String get add_packaging_photo_button_label;

  /// Label for the add ORIGIN photo button
  ///
  /// In en, this message translates to:
  /// **'Take photos of any origin information'**
  String get add_origin_photo_button_label;

  /// Label for the add EMB photo button
  ///
  /// In en, this message translates to:
  /// **'Take photos of any traceability code information'**
  String get add_emb_photo_button_label;

  /// Label for the add LABELS photo button
  ///
  /// In en, this message translates to:
  /// **'Take photos of any labels & certifications information'**
  String get add_label_photo_button_label;

  /// Title for the image source chooser
  ///
  /// In en, this message translates to:
  /// **'Choose image source'**
  String get choose_image_source_title;

  /// Body for the image source chooser
  ///
  /// In en, this message translates to:
  /// **'Please choose a image source'**
  String get choose_image_source_body;

  /// Label for the gallery image source
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery_source_label;

  /// On iOS, the user has refused to give the permission (title of the dialog)
  ///
  /// In en, this message translates to:
  /// **'Access denied'**
  String get gallery_source_access_denied_dialog_title;

  /// On iOS, the user has refused to give the permission
  ///
  /// In en, this message translates to:
  /// **'Unfortunately, the application can\'t access your gallery, as you have previously denied the permission.\n\nPlease go to the app settings in your phone Settings -> Photos'**
  String get gallery_source_access_denied_dialog_message_ios;

  /// Button to open the app settings
  ///
  /// In en, this message translates to:
  /// **'Open the Settings'**
  String get gallery_source_access_denied_dialog_button;

  /// Button label for sharing something on another app. For example sharing the link to a product via Email
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// The content which is send, when sharing a 'food' product
  ///
  /// In en, this message translates to:
  /// **'Have a look at this product on Open Food Facts: {url}'**
  String share_product_text(String url);

  /// The content which is send, when sharing a 'beauty' product
  ///
  /// In en, this message translates to:
  /// **'Have a look at this product on Open Beauty Facts: {url}'**
  String share_product_text_beauty(String url);

  /// The content which is send, when sharing a 'pet food' product
  ///
  /// In en, this message translates to:
  /// **'Have a look at this product on Open PetFood Facts: {url}'**
  String share_product_text_pet_food(String url);

  /// The content which is send, when sharing a 'products' product
  ///
  /// In en, this message translates to:
  /// **'Have a look at this product on Open Products Facts: {url}'**
  String share_product_text_product(String url);

  /// The content which is send, when sharing a product list
  ///
  /// In en, this message translates to:
  /// **'Have a look at my list of products on Open Food Facts: {url}'**
  String share_product_list_text(String url);

  /// Button label for taking a new photo (= there's already one)
  ///
  /// In en, this message translates to:
  /// **'Take a new picture'**
  String get capture;

  /// Button label for taking a new photo (= the first one)
  ///
  /// In en, this message translates to:
  /// **'Take a picture'**
  String get capture_new_picture;

  /// Button label for choosing a photo from gallery
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get choose_from_gallery;

  /// Message when a photo is queued for upload
  ///
  /// In en, this message translates to:
  /// **'The image will be uploaded in the background as soon as possible.'**
  String get image_upload_queued;

  /// Message when an added price is queued for the server
  ///
  /// In en, this message translates to:
  /// **'The price will be sent to the server as soon as possible.'**
  String get add_price_queued;

  /// Snackbar message when a full refresh is started
  ///
  /// In en, this message translates to:
  /// **'Starting the refresh of all the products locally stored'**
  String get background_task_title_full_refresh;

  /// Snackbar message when server action for folksonomy updates is started
  ///
  /// In en, this message translates to:
  /// **'Starting to perform the server actions for folksonomy updates stored locally'**
  String get background_task_title_folksonomy;

  /// Snackbar message when a download of the most popular products is started
  ///
  /// In en, this message translates to:
  /// **'Starting the download of the most popular products'**
  String get background_task_title_top_n;

  /// Label for expanding nutrition facts table in application setting
  ///
  /// In en, this message translates to:
  /// **'Expand nutrition facts table'**
  String get expand_nutrition_facts;

  /// No description provided for @expand_nutrition_facts_body.
  ///
  /// In en, this message translates to:
  /// **'Keep the nutrition facts table expanded'**
  String get expand_nutrition_facts_body;

  /// Label for expanding nutrition facts table in application setting
  ///
  /// In en, this message translates to:
  /// **'Expand ingredients'**
  String get expand_ingredients;

  /// No description provided for @expand_ingredients_body.
  ///
  /// In en, this message translates to:
  /// **'Keep the ingredients panel expanded'**
  String get expand_ingredients_body;

  /// Message when there is no internet connection
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get no_internet_connection;

  /// Label describing the current source of the results: the entire world. Keep it short
  ///
  /// In en, this message translates to:
  /// **'Entire world'**
  String get world_results_label;

  /// Label for the action button that displays the results from the entire world
  ///
  /// In en, this message translates to:
  /// **'Extend your search to the world'**
  String get world_results_action;

  /// Copy to clipboard button description
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy_to_clipboard;

  /// Paste the content of the clipboard
  ///
  /// In en, this message translates to:
  /// **'Paste from clipboard'**
  String get paste_from_clipboard;

  /// No data available in your clipboard
  ///
  /// In en, this message translates to:
  /// **'No data available in your clipboard'**
  String get no_data_available_in_clipboard;

  /// No description provided for @clipboard_barcode_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy barcode to clipboard'**
  String get clipboard_barcode_copy;

  /// Snackbar label after clipboard copy
  ///
  /// In en, this message translates to:
  /// **'Barcode {barcode} copied to the clipboard!'**
  String clipboard_barcode_copied(Object barcode);

  /// No description provided for @open_product_website.
  ///
  /// In en, this message translates to:
  /// **'Open this product on the website'**
  String get open_product_website;

  /// Choose Application Language
  ///
  /// In en, this message translates to:
  /// **'Your language'**
  String get language_picker_label;

  /// Choose Application Country
  ///
  /// In en, this message translates to:
  /// **'Your country'**
  String get country_picker_label;

  /// Choose Application Country
  ///
  /// In en, this message translates to:
  /// **'Your currency'**
  String get currency_picker_label;

  /// Label for the email title
  ///
  /// In en, this message translates to:
  /// **'Help with OpenFoodFacts'**
  String get help_with_openfoodfacts;

  /// Message when a product is scheduled for background update
  ///
  /// In en, this message translates to:
  /// **'The product will be updated in the background as soon as possible.'**
  String get product_task_background_schedule;

  /// Title for the dialog when no email client is installed on the device
  ///
  /// In en, this message translates to:
  /// **'No email apps!'**
  String get no_email_client_available_dialog_title;

  /// Content for the dialog when no email client is installed on the device
  ///
  /// In en, this message translates to:
  /// **'Please send us manually an email to mobile@openfoodfacts.org'**
  String get no_email_client_available_dialog_content;

  /// No description provided for @all_images.
  ///
  /// In en, this message translates to:
  /// **'All Images'**
  String get all_images;

  /// No description provided for @selected_images.
  ///
  /// In en, this message translates to:
  /// **'Selected Images'**
  String get selected_images;

  /// Tooltip (message visible with a long-press) on a product item in the carousel
  ///
  /// In en, this message translates to:
  /// **'Remove product'**
  String get product_card_remove_product_tooltip;

  /// Text to pronounce by the Accessibility tool when a new barcode is decoded
  ///
  /// In en, this message translates to:
  /// **'New barcode scanned: {barcode}'**
  String scan_announce_new_barcode(String barcode);

  /// Tooltip (message visible with a long-press) on the Clear button on top of the scanner
  ///
  /// In en, this message translates to:
  /// **'Remove all products from the carousel'**
  String get scan_header_clear_button_tooltip;

  /// Tooltip (message visible with a long-press) on the Compare button on top of the scanner, when there is just one product scanned
  ///
  /// In en, this message translates to:
  /// **'Please scan at least two products to compare them'**
  String get scan_header_compare_button_invalid_state_tooltip;

  /// Tooltip (message visible with a long-press) on the Compare button on top of the scanner, when there is at least two products
  ///
  /// In en, this message translates to:
  /// **'Click to compare the products you have scanned'**
  String get scan_header_compare_button_valid_state_tooltip;

  /// Title when a product is loading (carousel card). Please ensure to keep the line break.
  ///
  /// In en, this message translates to:
  /// **'You have scanned\nthe barcode:'**
  String get scan_product_loading;

  /// Message when a product is loading (carousel card). Please ensure to keep the line break.
  ///
  /// In en, this message translates to:
  /// **'We\'re looking for this product!\nPlease wait a few seconds…'**
  String get scan_product_loading_initial;

  /// Message when a product is long to load (carousel card). Please ensure to keep the line break.
  ///
  /// In en, this message translates to:
  /// **'We\'re still looking for this product!\nDo you find it takes a long time to load? So are we…'**
  String get scan_product_loading_long_request;

  /// Message when a product is too long to load (carousel card). Please ensure to keep the line break.
  ///
  /// In en, this message translates to:
  /// **'We\'re still looking for this product.\nWould you like to restart the search?'**
  String get scan_product_loading_unresponsive;

  /// Button to force restart a product search
  ///
  /// In en, this message translates to:
  /// **'Restart search'**
  String get scan_product_loading_restart_button;

  /// Sort of title that describes the portion calculator.
  ///
  /// In en, this message translates to:
  /// **'Calculate nutrition facts for a specific quantity'**
  String get portion_calculator_description;

  /// Hint to show when a quantity is empty in the portion calculator.
  ///
  /// In en, this message translates to:
  /// **'Quantity in'**
  String get portion_calculator_hint;

  /// Hint for the acessibility to explain to enter a quantity.
  ///
  /// In en, this message translates to:
  /// **'Input a quantity to calculate nutrition facts'**
  String get portion_calculator_accessibility;

  /// Error message to explain that the quantity is invalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a quantity between {min} and {max} g'**
  String portion_calculator_error(int min, int max);

  /// Error message to explain that the computation of the portion calculator failed.
  ///
  /// In en, this message translates to:
  /// **'Missing data. Calculation could not be performed.'**
  String get portion_calculator_computation_error;

  /// Title of the results of the portion calculator.
  ///
  /// In en, this message translates to:
  /// **'Nutrition facts for {grams} g (or ml)'**
  String portion_calculator_result_title(int grams);

  /// App bar title for the offline data page
  ///
  /// In en, this message translates to:
  /// **'Offline Data'**
  String get offline_data;

  /// Message shown when there is no image on the OCR extraction page for ingredients or recycling instructions
  ///
  /// In en, this message translates to:
  /// **'Upload an image to automatically extract the information it contains.'**
  String get ocr_image_upload_instruction;

  /// Message shown on asking to upload image
  ///
  /// In en, this message translates to:
  /// **'Upload Photo'**
  String get upload_image;

  /// Word separator character. In English language, this is a comma: ','
  ///
  /// In en, this message translates to:
  /// **','**
  String get word_separator_char;

  /// Word separator string. In English, this is a comma followed by a space: ', '
  ///
  /// In en, this message translates to:
  /// **', '**
  String get word_separator;

  /// Error message, when image download fails
  ///
  /// In en, this message translates to:
  /// **'Failed to download image'**
  String get image_download_error;

  /// Error message, when editing image fails, due to missing url.
  ///
  /// In en, this message translates to:
  /// **'Failed to edit image because the image URL was not set.'**
  String get image_edit_url_error;

  /// Checkbox label when select a picture source
  ///
  /// In en, this message translates to:
  /// **'Remember my choice'**
  String get user_picture_source_remember;

  /// Choice of asking the picture source every time
  ///
  /// In en, this message translates to:
  /// **'Ask each time'**
  String get user_picture_source_ask;

  /// Shown when robotoff question are all answered and user wants to continue answering
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get robotoff_continue;

  /// Shown when robotoff question are all answered and user wants to continue answering
  ///
  /// In en, this message translates to:
  /// **'Next {count,plural,  =1{question} other{{count} questions}}'**
  String robotoff_next_n_questions(num count);

  /// Show hidden password in password field
  ///
  /// In en, this message translates to:
  /// **'Show Password'**
  String get show_password;

  /// Title of the 'producer provided' info list-tile
  ///
  /// In en, this message translates to:
  /// **'Producer provided values'**
  String get owner_field_info_title;

  /// Title of the 'producer provided' info list-tile
  ///
  /// In en, this message translates to:
  /// **'With that logo we highlight data provided by the producer, and that may not be editable.'**
  String get owner_field_info_message;

  /// The owner info may be shown in a closeable dialog. This is the label of the button (used on a long press event and for the accessibility label).
  ///
  /// In en, this message translates to:
  /// **'Close this info'**
  String get owner_field_info_close_button;

  /// An image is directly provided by the producer. It may be locked and not be editable.
  ///
  /// In en, this message translates to:
  /// **'This image is provided by the producer. It may not be editable.'**
  String get owner_field_image;

  /// Title of the structured packagings page
  ///
  /// In en, this message translates to:
  /// **'Packaging components'**
  String get edit_packagings_title;

  /// Button label
  ///
  /// In en, this message translates to:
  /// **'Add a packaging component'**
  String get edit_packagings_element_add;

  /// No description provided for @edit_packagings_completed.
  ///
  /// In en, this message translates to:
  /// **'The packaging is complete'**
  String get edit_packagings_completed;

  /// Element title. Please do not change the index placeholder
  ///
  /// In en, this message translates to:
  /// **'Packaging component #{index}'**
  String edit_packagings_element_title(int index);

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Number of units'**
  String get edit_packagings_element_field_units;

  /// Field verbose hint, more like an info than a text field hint
  ///
  /// In en, this message translates to:
  /// **'Enter the number of packaging units of the same shape and material contained in the product.'**
  String get edit_packagings_element_hint_units;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get edit_packagings_element_field_shape;

  /// Field verbose hint, more like an info than a text field hint
  ///
  /// In en, this message translates to:
  /// **'Enter the shape name listed in the recycling instructions if they are available, or select a shape.'**
  String get edit_packagings_element_hint_shape;

  /// Text field hint
  ///
  /// In en, this message translates to:
  /// **'Bottle'**
  String get edit_packagings_element_example_shape;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get edit_packagings_element_field_material;

  /// Field verbose hint, more like an info than a text field hint
  ///
  /// In en, this message translates to:
  /// **'Enter the specific material if it can be determined (a material code inside a triangle can often be found on packaging parts), or a generic material (for instance plastic or metal) if you are unsure.'**
  String get edit_packagings_element_hint_material;

  /// Text field hint
  ///
  /// In en, this message translates to:
  /// **'Glass'**
  String get edit_packagings_element_example_material;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Recycling instruction'**
  String get edit_packagings_element_field_recycling;

  /// Field verbose hint, more like an info than a text field hint
  ///
  /// In en, this message translates to:
  /// **'Enter recycling instructions only if they are listed on the product.'**
  String get edit_packagings_element_hint_recycling;

  /// Text field hint
  ///
  /// In en, this message translates to:
  /// **'Recycle'**
  String get edit_packagings_element_example_recycling;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Net quantity of product per unit'**
  String get edit_packagings_element_field_quantity;

  /// Field verbose hint, more like an info than a text field hint
  ///
  /// In en, this message translates to:
  /// **'Enter the net weight or net volume and indicate the unit (for example g or ml).'**
  String get edit_packagings_element_hint_quantity;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Weight of one empty unit (g)'**
  String get edit_packagings_element_field_weight;

  /// Field verbose hint, more like an info than a text field hint
  ///
  /// In en, this message translates to:
  /// **'Remove any remaining food and wash and dry the packaging part before weighing. If possible, use a scale with 0.1g or 0.01g precision.'**
  String get edit_packagings_element_hint_weight;

  /// No description provided for @background_task_title.
  ///
  /// In en, this message translates to:
  /// **'Pending contributions'**
  String get background_task_title;

  /// No description provided for @background_task_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your contributions are automatically saved to our server, but not always in real-time.'**
  String get background_task_subtitle;

  /// No description provided for @background_task_list_empty.
  ///
  /// In en, this message translates to:
  /// **'No Pending Background Tasks'**
  String get background_task_list_empty;

  /// No description provided for @background_task_error_server_time_out.
  ///
  /// In en, this message translates to:
  /// **'Server timeout'**
  String get background_task_error_server_time_out;

  /// No description provided for @background_task_error_no_internet.
  ///
  /// In en, this message translates to:
  /// **'Internet connection error. Try later.'**
  String get background_task_error_no_internet;

  /// No description provided for @background_task_operation_unknown.
  ///
  /// In en, this message translates to:
  /// **'unknown operation type'**
  String get background_task_operation_unknown;

  /// No description provided for @background_task_operation_details.
  ///
  /// In en, this message translates to:
  /// **'detailed changes'**
  String get background_task_operation_details;

  /// No description provided for @background_task_operation_image.
  ///
  /// In en, this message translates to:
  /// **'photo upload'**
  String get background_task_operation_image;

  /// No description provided for @background_task_operation_refresh.
  ///
  /// In en, this message translates to:
  /// **'refresh delayed after photo upload'**
  String get background_task_operation_refresh;

  /// No description provided for @background_task_run_started.
  ///
  /// In en, this message translates to:
  /// **'started'**
  String get background_task_run_started;

  /// No description provided for @background_task_run_not_started.
  ///
  /// In en, this message translates to:
  /// **'not started yet'**
  String get background_task_run_not_started;

  /// No description provided for @background_task_run_to_be_deleted.
  ///
  /// In en, this message translates to:
  /// **'to be deleted'**
  String get background_task_run_to_be_deleted;

  /// No description provided for @background_task_question_stop.
  ///
  /// In en, this message translates to:
  /// **'Do you want to stop that task ASAP?'**
  String get background_task_question_stop;

  /// Button in the bottom sheet of a pending contribution: close the sheet without changing anything.
  ///
  /// In en, this message translates to:
  /// **'Keep the task'**
  String get background_task_keep_button;

  /// Button in the bottom sheet of a pending contribution that failed too many times: reset its failures so that it is tried again.
  ///
  /// In en, this message translates to:
  /// **'Retry the task'**
  String get background_task_retry_button;

  /// Button in the bottom sheet of a pending contribution: stop and remove the task as soon as possible.
  ///
  /// In en, this message translates to:
  /// **'Stop the task'**
  String get background_task_stop_button;

  /// No description provided for @feed_back.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feed_back;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// Button: Copy the email adress to the clipboard. Shown when an automatic opening of an email application is not possible
  ///
  /// In en, this message translates to:
  /// **'Copy email to clipboard'**
  String get copy_email_to_clip_board;

  /// No description provided for @please_send_us_an_email_to.
  ///
  /// In en, this message translates to:
  /// **'Please send us manually an email to'**
  String get please_send_us_an_email_to;

  /// No description provided for @email_copied_to_clip_board.
  ///
  /// In en, this message translates to:
  /// **'E-mail copied to clipboard!'**
  String get email_copied_to_clip_board;

  /// Accent Color for the application in AMOLED mode.
  ///
  /// In en, this message translates to:
  /// **'Select Accent Colour'**
  String get select_accent_color;

  /// AMOLED theme mode.
  ///
  /// In en, this message translates to:
  /// **'AMOLED'**
  String get theme_amoled;

  /// Color Blue
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get color_blue;

  /// Color Cyan
  ///
  /// In en, this message translates to:
  /// **'Cyan'**
  String get color_cyan;

  /// Color Green
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get color_green;

  /// Color Light Brown, Default Open Food Facts Color
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get color_light_brown;

  /// Color Magenta
  ///
  /// In en, this message translates to:
  /// **'Magenta'**
  String get color_magenta;

  /// Color Orange
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get color_orange;

  /// Color Pink
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get color_pink;

  /// Color Red
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get color_red;

  /// Color Rust
  ///
  /// In en, this message translates to:
  /// **'Rust'**
  String get color_rust;

  /// Color Teal
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get color_teal;

  /// Text Contrast Color Mode
  ///
  /// In en, this message translates to:
  /// **'Text Contrast'**
  String get text_contrast_mode;

  /// High Contrast Text Color
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get contrast_high;

  /// Medium Contrast Text Color
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get contrast_medium;

  /// Low Contrast Text Color
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get contrast_low;

  /// When refreshing a product that does not exist on the server. Label is the body of a dialog.
  ///
  /// In en, this message translates to:
  /// **'Product not found!'**
  String get product_refresher_internet_not_found;

  /// When refreshing a product and you're not even connected to internet. Label is the body of a dialog.
  ///
  /// In en, this message translates to:
  /// **'You are not connected to internet!'**
  String get product_refresher_internet_not_connected;

  /// When refreshing a product and you cannot even ping the server. Label is the body of a dialog.
  ///
  /// In en, this message translates to:
  /// **'Server down ({host})'**
  String product_refresher_internet_no_ping(String? host);

  /// When refreshing a product and the server returned an exception. Label is the body of a dialog.
  ///
  /// In en, this message translates to:
  /// **'Server error ({exception})'**
  String product_refresher_internet_error(String? exception);

  /// When fetching a product opened via a link and it doesn't exist
  ///
  /// In en, this message translates to:
  /// **'Product not found!'**
  String get product_loader_not_found_title;

  /// When fetching a product opened via a link, it doesn't exist
  ///
  /// In en, this message translates to:
  /// **'A product with the following barcode doesn\'t exist in our database: {barcode}'**
  String product_loader_not_found_message(String barcode);

  /// When fetching a product opened via a link and there is no connection
  ///
  /// In en, this message translates to:
  /// **'No internet connection!'**
  String get product_loader_network_error_title;

  /// When fetching a product opened via a link and there is no connection
  ///
  /// In en, this message translates to:
  /// **'Please check that your smartphone is on a WiFi network or has mobile data enabled'**
  String get product_loader_network_error_message;

  /// Title for a page not found (when an URL is not recognized)
  ///
  /// In en, this message translates to:
  /// **'Page not found!'**
  String get page_not_found_title;

  /// Button to go back to the homepage
  ///
  /// In en, this message translates to:
  /// **'Go back to the homepage'**
  String get page_not_found_button;

  /// App bar title for the download data page
  ///
  /// In en, this message translates to:
  /// **'Download data'**
  String get download_data;

  /// Download the top 1000 products in your country for instant scanning
  ///
  /// In en, this message translates to:
  /// **'Download the top 1000 products in your country for instant scanning'**
  String get download_top_products;

  /// No description provided for @download_top_n_products.
  ///
  /// In en, this message translates to:
  /// **'Download the top {count,plural,  other{{count} products}} in your country for instant scanning'**
  String download_top_n_products(int count);

  /// Download in progress
  ///
  /// In en, this message translates to:
  /// **'Downloading data\nThis may take a while'**
  String get download_in_progress;

  /// text to show when products added
  ///
  /// In en, this message translates to:
  /// **'{num} products added'**
  String downloaded_products(int num);

  /// List tile title for the update offline data page
  ///
  /// In en, this message translates to:
  /// **'Update offline product data'**
  String get update_offline_data;

  /// Update the local product database with the latest data from server
  ///
  /// In en, this message translates to:
  /// **'Update the local product database with the latest data from Open Food Facts'**
  String get update_local_database_sub;

  /// List tile title for the clear local database page
  ///
  /// In en, this message translates to:
  /// **'Clear offline product data'**
  String get clear_local_database;

  /// Clear all local product data from your app to free up space
  ///
  /// In en, this message translates to:
  /// **'Clear all local product data from your app to free up space'**
  String get clear_local_database_sub;

  /// text to show when products are deleted from local databse
  ///
  /// In en, this message translates to:
  /// **'{num} products deleted'**
  String deleted_products(int num);

  /// Loading…
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// Know More
  ///
  /// In en, this message translates to:
  /// **'Know More'**
  String get know_more;

  /// Click to know more about offline data
  ///
  /// In en, this message translates to:
  /// **'Click to know more about offline data'**
  String get offline_data_desc;

  /// Offline Product Data
  ///
  /// In en, this message translates to:
  /// **'Offline product data'**
  String get offline_product_data_title;

  /// text to show details of products available for download
  ///
  /// In en, this message translates to:
  /// **'{num} products available for immediate scanning'**
  String available_for_download(int num);

  /// Label written as the title of the dialog to select the user country
  ///
  /// In en, this message translates to:
  /// **'Select your country:'**
  String get country_selector_title;

  /// Label written as the title of the dialog to select the user currency
  ///
  /// In en, this message translates to:
  /// **'Select your currency:'**
  String get currency_selector_title;

  /// Name of the AED currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'UAE dirham'**
  String get currency_name_aed;

  /// Name of the AFN currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Afghan afghani'**
  String get currency_name_afn;

  /// Name of the ALL currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Albanian lek'**
  String get currency_name_all;

  /// Name of the AMD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Armenian dram'**
  String get currency_name_amd;

  /// Name of the ANG currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Netherlands Antillean guilder'**
  String get currency_name_ang;

  /// Name of the AOA currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Angolan kwanza'**
  String get currency_name_aoa;

  /// Name of the ARS currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Argentine peso'**
  String get currency_name_ars;

  /// Name of the AUD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Australian dollar'**
  String get currency_name_aud;

  /// Name of the AWG currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Aruban florin'**
  String get currency_name_awg;

  /// Name of the AZN currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Azerbaijani manat'**
  String get currency_name_azn;

  /// Name of the BAM currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Bosnia-Herzegovina convertible mark'**
  String get currency_name_bam;

  /// Name of the BBD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Barbadian dollar'**
  String get currency_name_bbd;

  /// Name of the BDT currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Bangladeshi taka'**
  String get currency_name_bdt;

  /// Name of the BGN currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Bulgarian lev'**
  String get currency_name_bgn;

  /// Name of the BHD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Bahraini dinar'**
  String get currency_name_bhd;

  /// Name of the BIF currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Burundian franc'**
  String get currency_name_bif;

  /// Name of the BMD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Bermudian dollar'**
  String get currency_name_bmd;

  /// Name of the BND currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Brunei dollar'**
  String get currency_name_bnd;

  /// Name of the BOB currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Bolivian boliviano'**
  String get currency_name_bob;

  /// Name of the BRL currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Brazilian real'**
  String get currency_name_brl;

  /// Name of the BSD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Bahamian dollar'**
  String get currency_name_bsd;

  /// Name of the BTN currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Bhutanese ngultrum'**
  String get currency_name_btn;

  /// Name of the BWP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Botswanan pula'**
  String get currency_name_bwp;

  /// Name of the BYN currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Belarusian ruble'**
  String get currency_name_byn;

  /// Name of the BZD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Belize dollar'**
  String get currency_name_bzd;

  /// Name of the CAD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Canadian dollar'**
  String get currency_name_cad;

  /// Name of the CDF currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Congolese franc'**
  String get currency_name_cdf;

  /// Name of the CHF currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Swiss franc'**
  String get currency_name_chf;

  /// Name of the CLP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Chilean peso'**
  String get currency_name_clp;

  /// Name of the CNY currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Chinese yuan'**
  String get currency_name_cny;

  /// Name of the COP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Colombian peso'**
  String get currency_name_cop;

  /// Name of the CRC currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Costa Rican colon'**
  String get currency_name_crc;

  /// Name of the CUC currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Cuban convertible peso'**
  String get currency_name_cuc;

  /// Name of the CUP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Cuban peso'**
  String get currency_name_cup;

  /// Name of the CVE currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Cape Verdean escudo'**
  String get currency_name_cve;

  /// Name of the CZK currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Czech koruna'**
  String get currency_name_czk;

  /// Name of the DJF currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Djiboutian franc'**
  String get currency_name_djf;

  /// Name of the DKK currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Danish krone'**
  String get currency_name_dkk;

  /// Name of the DOP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Dominican peso'**
  String get currency_name_dop;

  /// Name of the DZD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Algerian dinar'**
  String get currency_name_dzd;

  /// Name of the EGP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Egyptian pound'**
  String get currency_name_egp;

  /// Name of the ERN currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Eritrean nakfa'**
  String get currency_name_ern;

  /// Name of the ETB currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Ethiopian birr'**
  String get currency_name_etb;

  /// Name of the EUR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Euro'**
  String get currency_name_eur;

  /// Name of the FJD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Fijian dollar'**
  String get currency_name_fjd;

  /// Name of the FKP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Falkland Islands pound'**
  String get currency_name_fkp;

  /// Name of the GBP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'British pound'**
  String get currency_name_gbp;

  /// Name of the GEL currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Georgian lari'**
  String get currency_name_gel;

  /// Name of the GHS currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Ghanaian cedi'**
  String get currency_name_ghs;

  /// Name of the GIP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Gibraltar pound'**
  String get currency_name_gip;

  /// Name of the GMD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Gambian dalasi'**
  String get currency_name_gmd;

  /// Name of the GNF currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Guinean franc'**
  String get currency_name_gnf;

  /// Name of the GTQ currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Guatemalan quetzal'**
  String get currency_name_gtq;

  /// Name of the GYD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Guyanaese dollar'**
  String get currency_name_gyd;

  /// Name of the HKD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Hong Kong dollar'**
  String get currency_name_hkd;

  /// Name of the HNL currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Honduran lempira'**
  String get currency_name_hnl;

  /// Name of the HRK currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Croatian kuna'**
  String get currency_name_hrk;

  /// Name of the HTG currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Haitian gourde'**
  String get currency_name_htg;

  /// Name of the HUF currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Hungarian forint'**
  String get currency_name_huf;

  /// Name of the IDR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Indonesian rupiah'**
  String get currency_name_idr;

  /// Name of the ILS currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Israeli new shekel'**
  String get currency_name_ils;

  /// Name of the INR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Indian rupee'**
  String get currency_name_inr;

  /// Name of the IQD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Iraqi dinar'**
  String get currency_name_iqd;

  /// Name of the IRR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Iranian rial'**
  String get currency_name_irr;

  /// Name of the ISK currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Icelandic krona'**
  String get currency_name_isk;

  /// Name of the JMD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Jamaican dollar'**
  String get currency_name_jmd;

  /// Name of the JOD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Jordanian dinar'**
  String get currency_name_jod;

  /// Name of the JPY currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Japanese yen'**
  String get currency_name_jpy;

  /// Name of the KES currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Kenyan shilling'**
  String get currency_name_kes;

  /// Name of the KGS currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Kyrgystani som'**
  String get currency_name_kgs;

  /// Name of the KHR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Cambodian riel'**
  String get currency_name_khr;

  /// Name of the KMF currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Comorian franc'**
  String get currency_name_kmf;

  /// Name of the KPW currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'North Korean won'**
  String get currency_name_kpw;

  /// Name of the KRW currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'South Korean won'**
  String get currency_name_krw;

  /// Name of the KWD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Kuwaiti dinar'**
  String get currency_name_kwd;

  /// Name of the KYD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Cayman Islands dollar'**
  String get currency_name_kyd;

  /// Name of the KZT currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Kazakhstani tenge'**
  String get currency_name_kzt;

  /// Name of the LAK currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Laotian kip'**
  String get currency_name_lak;

  /// Name of the LBP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Lebanese pound'**
  String get currency_name_lbp;

  /// Name of the LKR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Sri Lankan rupee'**
  String get currency_name_lkr;

  /// Name of the LRD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Liberian dollar'**
  String get currency_name_lrd;

  /// Name of the LSL currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Lesotho loti'**
  String get currency_name_lsl;

  /// Name of the LYD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Libyan dinar'**
  String get currency_name_lyd;

  /// Name of the MAD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Moroccan dirham'**
  String get currency_name_mad;

  /// Name of the MDL currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Moldovan leu'**
  String get currency_name_mdl;

  /// Name of the MGA currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Malagasy ariary'**
  String get currency_name_mga;

  /// Name of the MKD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Macedonian denar'**
  String get currency_name_mkd;

  /// Name of the MMK currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Myanmar kyat'**
  String get currency_name_mmk;

  /// Name of the MNT currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Mongolian tugrik'**
  String get currency_name_mnt;

  /// Name of the MOP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Macanese pataca'**
  String get currency_name_mop;

  /// Name of the MRU currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Mauritanian ouguiya'**
  String get currency_name_mru;

  /// Name of the MUR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Mauritian rupee'**
  String get currency_name_mur;

  /// Name of the MVR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Maldivian rufiyaa'**
  String get currency_name_mvr;

  /// Name of the MWK currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Malawian kwacha'**
  String get currency_name_mwk;

  /// Name of the MXN currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Mexican peso'**
  String get currency_name_mxn;

  /// Name of the MYR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Malaysian ringgit'**
  String get currency_name_myr;

  /// Name of the MZN currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Mozambican metical'**
  String get currency_name_mzn;

  /// Name of the NAD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Namibian dollar'**
  String get currency_name_nad;

  /// Name of the NGN currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Nigerian naira'**
  String get currency_name_ngn;

  /// Name of the NIO currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Nicaraguan cordoba'**
  String get currency_name_nio;

  /// Name of the NOK currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Norwegian krone'**
  String get currency_name_nok;

  /// Name of the NPR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Nepalese rupee'**
  String get currency_name_npr;

  /// Name of the NZD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'New Zealand dollar'**
  String get currency_name_nzd;

  /// Name of the OMR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Omani rial'**
  String get currency_name_omr;

  /// Name of the PAB currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Panamanian balboa'**
  String get currency_name_pab;

  /// Name of the PEN currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Peruvian sol'**
  String get currency_name_pen;

  /// Name of the PGK currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Papua New Guinean kina'**
  String get currency_name_pgk;

  /// Name of the PHP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Philippine peso'**
  String get currency_name_php;

  /// Name of the PKR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Pakistani rupee'**
  String get currency_name_pkr;

  /// Name of the PLN currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Polish zloty'**
  String get currency_name_pln;

  /// Name of the PYG currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Paraguayan guarani'**
  String get currency_name_pyg;

  /// Name of the QAR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Qatari riyal'**
  String get currency_name_qar;

  /// Name of the RON currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Romanian leu'**
  String get currency_name_ron;

  /// Name of the RSD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Serbian dinar'**
  String get currency_name_rsd;

  /// Name of the RUB currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Russian ruble'**
  String get currency_name_rub;

  /// Name of the RWF currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Rwandan franc'**
  String get currency_name_rwf;

  /// Name of the SAR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Saudi riyal'**
  String get currency_name_sar;

  /// Name of the SBD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Solomon Islands dollar'**
  String get currency_name_sbd;

  /// Name of the SCR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Seychellois rupee'**
  String get currency_name_scr;

  /// Name of the SDG currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Sudanese pound'**
  String get currency_name_sdg;

  /// Name of the SEK currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Swedish krona'**
  String get currency_name_sek;

  /// Name of the SGD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Singapore dollar'**
  String get currency_name_sgd;

  /// Name of the SHP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Saint Helena pound'**
  String get currency_name_shp;

  /// Name of the SLE currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Sierra Leonean leone'**
  String get currency_name_sle;

  /// Name of the SOS currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Somali shilling'**
  String get currency_name_sos;

  /// Name of the SRD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Surinamese dollar'**
  String get currency_name_srd;

  /// Name of the SSP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'South Sudanese pound'**
  String get currency_name_ssp;

  /// Name of the STN currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Sao Tome and Principe dobra'**
  String get currency_name_stn;

  /// Name of the SVC currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Salvadoran colon'**
  String get currency_name_svc;

  /// Name of the SYP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Syrian pound'**
  String get currency_name_syp;

  /// Name of the SZL currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Swazi lilangeni'**
  String get currency_name_szl;

  /// Name of the THB currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Thai baht'**
  String get currency_name_thb;

  /// Name of the TJS currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Tajikistani somoni'**
  String get currency_name_tjs;

  /// Name of the TMT currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Turkmenistani manat'**
  String get currency_name_tmt;

  /// Name of the TND currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Tunisian dinar'**
  String get currency_name_tnd;

  /// Name of the TOP currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Tongan paanga'**
  String get currency_name_top;

  /// Name of the TRY currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Turkish lira'**
  String get currency_name_try;

  /// Name of the TTD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Trinidad and Tobago dollar'**
  String get currency_name_ttd;

  /// Name of the TWD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'New Taiwan dollar'**
  String get currency_name_twd;

  /// Name of the TZS currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Tanzanian shilling'**
  String get currency_name_tzs;

  /// Name of the UAH currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Ukrainian hryvnia'**
  String get currency_name_uah;

  /// Name of the UGX currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Ugandan shilling'**
  String get currency_name_ugx;

  /// Name of the USD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'US dollar'**
  String get currency_name_usd;

  /// Name of the UYU currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Uruguayan peso'**
  String get currency_name_uyu;

  /// Name of the UZS currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Uzbekistani som'**
  String get currency_name_uzs;

  /// Name of the VES currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Venezuelan bolivar'**
  String get currency_name_ves;

  /// Name of the VND currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Vietnamese dong'**
  String get currency_name_vnd;

  /// Name of the VUV currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Vanuatu vatu'**
  String get currency_name_vuv;

  /// Name of the WST currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Samoan tala'**
  String get currency_name_wst;

  /// Name of the XAF currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Central African CFA franc'**
  String get currency_name_xaf;

  /// Name of the XCD currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'East Caribbean dollar'**
  String get currency_name_xcd;

  /// Name of the XOF currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'West African CFA franc'**
  String get currency_name_xof;

  /// Name of the XPF currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'CFP franc'**
  String get currency_name_xpf;

  /// Name of the YER currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Yemeni rial'**
  String get currency_name_yer;

  /// Name of the ZAR currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'South African rand'**
  String get currency_name_zar;

  /// Name of the ZMW currency, shown in the currency selector
  ///
  /// In en, this message translates to:
  /// **'Zambian kwacha'**
  String get currency_name_zmw;

  /// Label written as the title of the dialog to select the user language
  ///
  /// In en, this message translates to:
  /// **'Select your language:'**
  String get language_selector_title;

  /// Label to highlight the selected languages
  ///
  /// In en, this message translates to:
  /// **'Selected languages'**
  String get language_selector_section_selected;

  /// Label to highlight the frequently used languages
  ///
  /// In en, this message translates to:
  /// **'Frequently used'**
  String get language_selector_section_frequently_used;

  /// Delete a list action in a menu
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get action_delete_list;

  /// Action to change the current visible list
  ///
  /// In en, this message translates to:
  /// **'Change the current list'**
  String get action_change_list;

  /// Button label to create a new list (short word)
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get product_list_create;

  /// Button description to create a new list (long sentence)
  ///
  /// In en, this message translates to:
  /// **'Create a new list'**
  String get product_list_create_tooltip;

  /// No description provided for @nutriscore_generic.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score'**
  String get nutriscore_generic;

  /// No description provided for @nutriscore_a.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score A'**
  String get nutriscore_a;

  /// No description provided for @nutriscore_b.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score B'**
  String get nutriscore_b;

  /// No description provided for @nutriscore_c.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score C'**
  String get nutriscore_c;

  /// No description provided for @nutriscore_d.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score D'**
  String get nutriscore_d;

  /// No description provided for @nutriscore_e.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score E'**
  String get nutriscore_e;

  /// A generic string to define a Nutri-Score V2 with a letter [eg: "Nutri-Score A (New calculation)"]
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score {letter} (New calculation)'**
  String nutriscore_new_formula(String letter);

  /// No description provided for @nutriscore_new_formula_title.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score (New calculation)'**
  String get nutriscore_new_formula_title;

  /// No description provided for @nutriscore_unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown Nutri-Score'**
  String get nutriscore_unknown;

  /// No description provided for @nutriscore_unknown_new_formula.
  ///
  /// In en, this message translates to:
  /// **'Unknown Nutri-Score (New calculation)'**
  String get nutriscore_unknown_new_formula;

  /// No description provided for @nutriscore_not_applicable.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score is not applicable'**
  String get nutriscore_not_applicable;

  /// No description provided for @nutriscore_not_applicable_new_formula.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score is not applicable (New calculation)'**
  String get nutriscore_not_applicable_new_formula;

  /// No description provided for @environmental_score_generic_new.
  ///
  /// In en, this message translates to:
  /// **'Green-Score'**
  String get environmental_score_generic_new;

  /// No description provided for @environmental_score_a_new.
  ///
  /// In en, this message translates to:
  /// **'Green-Score A'**
  String get environmental_score_a_new;

  /// No description provided for @environmental_score_b_new.
  ///
  /// In en, this message translates to:
  /// **'Green-Score B'**
  String get environmental_score_b_new;

  /// No description provided for @environmental_score_c_new.
  ///
  /// In en, this message translates to:
  /// **'Green-Score C'**
  String get environmental_score_c_new;

  /// No description provided for @environmental_score_d_new.
  ///
  /// In en, this message translates to:
  /// **'Green-Score D'**
  String get environmental_score_d_new;

  /// No description provided for @environmental_score_e_new.
  ///
  /// In en, this message translates to:
  /// **'Green-Score E'**
  String get environmental_score_e_new;

  /// No description provided for @environmental_score_unknown_new.
  ///
  /// In en, this message translates to:
  /// **'Unknown Green-Score'**
  String get environmental_score_unknown_new;

  /// No description provided for @environmental_score_not_applicable_new.
  ///
  /// In en, this message translates to:
  /// **'Green-Score is not applicable'**
  String get environmental_score_not_applicable_new;

  /// No description provided for @nova_group_generic_new.
  ///
  /// In en, this message translates to:
  /// **'Ultra-processed foods - NOVA groups'**
  String get nova_group_generic_new;

  /// No description provided for @nova_group_1.
  ///
  /// In en, this message translates to:
  /// **'NOVA Group 1'**
  String get nova_group_1;

  /// No description provided for @nova_group_2.
  ///
  /// In en, this message translates to:
  /// **'NOVA Group 2'**
  String get nova_group_2;

  /// No description provided for @nova_group_3.
  ///
  /// In en, this message translates to:
  /// **'NOVA Group 3'**
  String get nova_group_3;

  /// No description provided for @nova_group_4.
  ///
  /// In en, this message translates to:
  /// **'NOVA Group 4'**
  String get nova_group_4;

  /// No description provided for @nova_group_unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown NOVA Group'**
  String get nova_group_unknown;

  /// No description provided for @nutrition_facts.
  ///
  /// In en, this message translates to:
  /// **'Nutrient Levels'**
  String get nutrition_facts;

  /// No description provided for @faq_title_partners.
  ///
  /// In en, this message translates to:
  /// **'Partners & Patrons of the NGO'**
  String get faq_title_partners;

  /// No description provided for @faq_title_vision.
  ///
  /// In en, this message translates to:
  /// **'The Open Food Facts Vision, Mission, Values and Programs'**
  String get faq_title_vision;

  /// No description provided for @faq_title_install_beauty.
  ///
  /// In en, this message translates to:
  /// **'Install Open Beauty Facts to create a cosmetic database'**
  String get faq_title_install_beauty;

  /// No description provided for @faq_title_install_pet.
  ///
  /// In en, this message translates to:
  /// **'Install Open Pet Food Facts to create a pet food database'**
  String get faq_title_install_pet;

  /// No description provided for @faq_title_install_product.
  ///
  /// In en, this message translates to:
  /// **'Install Open Products Facts to create a products database to extend the life of objects'**
  String get faq_title_install_product;

  /// No description provided for @faq_nutriscore_nutriscore.
  ///
  /// In en, this message translates to:
  /// **'New calculation of the Nutri-Score: what\'s new?'**
  String get faq_nutriscore_nutriscore;

  /// No description provided for @contact_title_pro_page.
  ///
  /// In en, this message translates to:
  /// **'Pro? Import your products in Open Food Facts'**
  String get contact_title_pro_page;

  /// No description provided for @contact_title_pro_email.
  ///
  /// In en, this message translates to:
  /// **'Producer Contact'**
  String get contact_title_pro_email;

  /// No description provided for @contact_title_press_page.
  ///
  /// In en, this message translates to:
  /// **'Press Page'**
  String get contact_title_press_page;

  /// No description provided for @contact_title_press_email.
  ///
  /// In en, this message translates to:
  /// **'Press Contact'**
  String get contact_title_press_email;

  /// No description provided for @contact_title_newsletter.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to our newsletter'**
  String get contact_title_newsletter;

  /// No description provided for @contact_title_calendar.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to our community calendar'**
  String get contact_title_calendar;

  /// No description provided for @hunger_games_loading_line1.
  ///
  /// In en, this message translates to:
  /// **'Please give us a few seconds…'**
  String get hunger_games_loading_line1;

  /// No description provided for @hunger_games_loading_line2.
  ///
  /// In en, this message translates to:
  /// **'We\'re downloading the questions!'**
  String get hunger_games_loading_line2;

  /// No description provided for @hunger_games_error_label.
  ///
  /// In en, this message translates to:
  /// **'Argh! Something went wrong… and we couldn\'t load the questions.'**
  String get hunger_games_error_label;

  /// No description provided for @hunger_games_error_retry_button.
  ///
  /// In en, this message translates to:
  /// **'Let\'s retry!'**
  String get hunger_games_error_retry_button;

  /// An action button or a page title about reordering the attributes (e.g. 'is vegan?', 'nutrition facts', ...)
  ///
  /// In en, this message translates to:
  /// **'Reorder the attributes'**
  String get reorder_attribute_action;

  /// An error may happen if the device doesn't have a browser installed.
  ///
  /// In en, this message translates to:
  /// **'This link can\'t be opened on your device. Please check that you have a browser installed.'**
  String get link_cant_be_opened;

  /// The title of the page when we click on an item in the product page and this page is unnamed
  ///
  /// In en, this message translates to:
  /// **'Details for {productName}'**
  String knowledge_panel_page_title_no_title(String productName);

  /// The title of the page when we click on an item in the product page
  ///
  /// In en, this message translates to:
  /// **'Details for {pageName} with {productName}'**
  String knowledge_panel_page_title(String pageName, String productName);

  /// A title for a guide
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get guide_title;

  /// No description provided for @guide_share_label.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get guide_share_label;

  /// The title of the guide (please don't forget the use of non-breaking spaces)
  ///
  /// In en, this message translates to:
  /// **'The Nutri-Score is evolving: explanations!'**
  String get guide_nutriscore_v2_title;

  /// No description provided for @guide_nutriscore_v2_what_is_nutriscore_title.
  ///
  /// In en, this message translates to:
  /// **'What is the Nutri-Score?'**
  String get guide_nutriscore_v2_what_is_nutriscore_title;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'The Nutri-Score is a logo which aims to inform you about the **nutritional quality of foods**.'**
  String get guide_nutriscore_v2_what_is_nutriscore_paragraph1;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'The colour code varies from dark green (**A**) for the **healthiest** products to dark red (**E**) for the **less healthy** ones.'**
  String get guide_nutriscore_v2_what_is_nutriscore_paragraph2;

  /// No description provided for @guide_nutriscore_v2_nutriscore_a_caption.
  ///
  /// In en, this message translates to:
  /// **'The Nutri-Score A logo'**
  String get guide_nutriscore_v2_nutriscore_a_caption;

  /// No description provided for @guide_nutriscore_v2_why_v2_title.
  ///
  /// In en, this message translates to:
  /// **'Why is Nutri-Score evolving?'**
  String get guide_nutriscore_v2_why_v2_title;

  /// No description provided for @guide_nutriscore_v2_why_v2_intro.
  ///
  /// In en, this message translates to:
  /// **'The Nutri-Score formula **is evolving** to provide better recommendations:'**
  String get guide_nutriscore_v2_why_v2_intro;

  /// No description provided for @guide_nutriscore_v2_why_v2_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'Better evaluate all drinks'**
  String get guide_nutriscore_v2_why_v2_arg1_title;

  /// No description provided for @guide_nutriscore_v2_why_v2_arg1_text.
  ///
  /// In en, this message translates to:
  /// **'The comparative notes of **milk**, **dairy drinks** with added sugar and **vegetable** drinks were better differentiated in the new algorithm.'**
  String get guide_nutriscore_v2_why_v2_arg1_text;

  /// No description provided for @guide_nutriscore_v2_why_v2_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'Better ranking of drinks'**
  String get guide_nutriscore_v2_why_v2_arg2_title;

  /// No description provided for @guide_nutriscore_v2_why_v2_arg2_text.
  ///
  /// In en, this message translates to:
  /// **'The **sugar content** is better taken into account and favors **lowly sweetened** drinks.\\n**Sweeteners will also be penalised**: diet sodas will be downgraded from a B rating to between C and E. Water remains the recommended drink.'**
  String get guide_nutriscore_v2_why_v2_arg2_text;

  /// No description provided for @guide_nutriscore_v2_why_v2_arg3_title.
  ///
  /// In en, this message translates to:
  /// **'Salt and sugar penalised'**
  String get guide_nutriscore_v2_why_v2_arg3_title;

  /// No description provided for @guide_nutriscore_v2_why_v2_arg3_text.
  ///
  /// In en, this message translates to:
  /// **'Products **too sweet** or **too salty** will see their **rating further downgraded**.'**
  String get guide_nutriscore_v2_why_v2_arg3_text;

  /// No description provided for @guide_nutriscore_v2_why_v2_arg4_title.
  ///
  /// In en, this message translates to:
  /// **'Hierarchy within oils and fishes'**
  String get guide_nutriscore_v2_why_v2_arg4_title;

  /// No description provided for @guide_nutriscore_v2_why_v2_arg4_text.
  ///
  /// In en, this message translates to:
  /// **'The rating of certain **fatty fish** and **oils rich in good fats** will improve.'**
  String get guide_nutriscore_v2_why_v2_arg4_text;

  /// No description provided for @guide_nutriscore_v2_why_v2_arg5_title.
  ///
  /// In en, this message translates to:
  /// **'Limit red meat'**
  String get guide_nutriscore_v2_why_v2_arg5_title;

  /// No description provided for @guide_nutriscore_v2_why_v2_arg5_text.
  ///
  /// In en, this message translates to:
  /// **'Consumption of **red meat should be limited**. This is why **poultry will be comparatively better ranked**.'**
  String get guide_nutriscore_v2_why_v2_arg5_text;

  /// No description provided for @guide_nutriscore_v2_new_logo_title.
  ///
  /// In en, this message translates to:
  /// **'How to differentiate old Nutri-Score and new calculation?'**
  String get guide_nutriscore_v2_new_logo_title;

  /// No description provided for @guide_nutriscore_v2_new_logo_text.
  ///
  /// In en, this message translates to:
  /// **'From now on, the logo can display a mention \"**New calculation**\" to clarify that this is indeed the new calculation.'**
  String get guide_nutriscore_v2_new_logo_text;

  /// No description provided for @guide_nutriscore_v2_new_logo_image_caption.
  ///
  /// In en, this message translates to:
  /// **'The logo of the new Nutri-Score'**
  String get guide_nutriscore_v2_new_logo_image_caption;

  /// No description provided for @guide_nutriscore_v2_where_title.
  ///
  /// In en, this message translates to:
  /// **'Where to find the new Nutri-Score calculation?'**
  String get guide_nutriscore_v2_where_title;

  /// No description provided for @guide_nutriscore_v2_where_paragraph1.
  ///
  /// In en, this message translates to:
  /// **'The Nutri-Score is applied in 7 countries: France, Germany, Belgium, Spain, Luxembourg, the Netherlands and Switzerland.'**
  String get guide_nutriscore_v2_where_paragraph1;

  /// No description provided for @guide_nutriscore_v2_where_paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Manufacturers have at most **2 years** at the latest after the signature of the decree **to replace** the old calculation with the new one.'**
  String get guide_nutriscore_v2_where_paragraph2;

  /// No description provided for @guide_nutriscore_v2_where_paragraph3.
  ///
  /// In en, this message translates to:
  /// **'Without waiting, you **will already find in the OpenFoodFacts application**, the new calculation, including if the manufacturers have not updated the score.'**
  String get guide_nutriscore_v2_where_paragraph3;

  /// No description provided for @guide_nutriscore_v2_unchanged_title.
  ///
  /// In en, this message translates to:
  /// **'What doesn\'t change'**
  String get guide_nutriscore_v2_unchanged_title;

  /// No description provided for @guide_nutriscore_v2_unchanged_paragraph1.
  ///
  /// In en, this message translates to:
  /// **'The Nutri-Score is a score designed to **measure nutritional quality**. It is **complementary to the NOVA group** on **ultra-processed foods** (also present in the application).'**
  String get guide_nutriscore_v2_unchanged_paragraph1;

  /// No description provided for @guide_nutriscore_v2_unchanged_paragraph2.
  ///
  /// In en, this message translates to:
  /// **'For manufacturers, the display of the Nutri-Score **remains optional**.'**
  String get guide_nutriscore_v2_unchanged_paragraph2;

  /// The title of the guide (please don't forget the use of non-breaking spaces)
  ///
  /// In en, this message translates to:
  /// **'Green-Score'**
  String get guide_greenscore_title;

  /// No description provided for @guide_greenscore_what_is_greenscore_title.
  ///
  /// In en, this message translates to:
  /// **'What is the Green Score?'**
  String get guide_greenscore_what_is_greenscore_title;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'The Green-Score is a logo that aims to inform you about the **environmental impact of food**.'**
  String get guide_greenscore_what_is_greenscore_paragraph1;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'The colour code varies from dark green (**A+**) for the **least impactful** products to dark red (**F**) for the **most impactful** products.'**
  String get guide_greenscore_what_is_greenscore_paragraph2;

  /// No description provided for @guide_greenscore_logos_caption.
  ///
  /// In en, this message translates to:
  /// **'The Green-Score logos'**
  String get guide_greenscore_logos_caption;

  /// No description provided for @guide_greenscore_lca_title.
  ///
  /// In en, this message translates to:
  /// **'The core: Life cycle assessment (LCA)'**
  String get guide_greenscore_lca_title;

  /// No description provided for @guide_greenscore_lca_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'A scientific evaluation of food categories'**
  String get guide_greenscore_lca_arg1_title;

  /// No description provided for @guide_greenscore_lca_arg1_text1.
  ///
  /// In en, this message translates to:
  /// **'For each product category, a **benchmark** score is established using data from the Agribalyse environmental database (designed by ADEME and INRAE).'**
  String get guide_greenscore_lca_arg1_text1;

  /// No description provided for @guide_greenscore_lca_arg1_text2.
  ///
  /// In en, this message translates to:
  /// **'**Life cycle analysis** is a standardized assessment method for carrying out a multi-stage and multi-criteria environmental assessment.'**
  String get guide_greenscore_lca_arg1_text2;

  /// No description provided for @guide_greenscore_lca_arg1_text3.
  ///
  /// In en, this message translates to:
  /// **'**It measures:**'**
  String get guide_greenscore_lca_arg1_text3;

  /// No description provided for @guide_greenscore_lca_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'6 production steps'**
  String get guide_greenscore_lca_arg2_title;

  /// No description provided for @guide_greenscore_lca_arg2_agriculture.
  ///
  /// In en, this message translates to:
  /// **'Agriculture'**
  String get guide_greenscore_lca_arg2_agriculture;

  /// No description provided for @guide_greenscore_lca_arg2_processing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get guide_greenscore_lca_arg2_processing;

  /// No description provided for @guide_greenscore_lca_arg2_packaging.
  ///
  /// In en, this message translates to:
  /// **'Packaging'**
  String get guide_greenscore_lca_arg2_packaging;

  /// No description provided for @guide_greenscore_lca_arg2_transportation.
  ///
  /// In en, this message translates to:
  /// **'Transportation'**
  String get guide_greenscore_lca_arg2_transportation;

  /// No description provided for @guide_greenscore_lca_arg2_distribution.
  ///
  /// In en, this message translates to:
  /// **'Distribution'**
  String get guide_greenscore_lca_arg2_distribution;

  /// No description provided for @guide_greenscore_lca_arg2_consumption.
  ///
  /// In en, this message translates to:
  /// **'Consumption'**
  String get guide_greenscore_lca_arg2_consumption;

  /// No description provided for @guide_greenscore_lca_arg3_title.
  ///
  /// In en, this message translates to:
  /// **'14 environmental impact indicators'**
  String get guide_greenscore_lca_arg3_title;

  /// No description provided for @guide_greenscore_lca_arg3_text1.
  ///
  /// In en, this message translates to:
  /// **'Climate change/carbon footprint'**
  String get guide_greenscore_lca_arg3_text1;

  /// No description provided for @guide_greenscore_lca_arg3_text2.
  ///
  /// In en, this message translates to:
  /// **'Ozone layer depletion'**
  String get guide_greenscore_lca_arg3_text2;

  /// No description provided for @guide_greenscore_lca_arg3_text3.
  ///
  /// In en, this message translates to:
  /// **'Ionizing radiation'**
  String get guide_greenscore_lca_arg3_text3;

  /// No description provided for @guide_greenscore_lca_arg3_text4.
  ///
  /// In en, this message translates to:
  /// **'Land'**
  String get guide_greenscore_lca_arg3_text4;

  /// No description provided for @guide_greenscore_lca_arg3_text5.
  ///
  /// In en, this message translates to:
  /// **'Water & energy use'**
  String get guide_greenscore_lca_arg3_text5;

  /// No description provided for @guide_greenscore_lca_arg3_text6.
  ///
  /// In en, this message translates to:
  /// **'Pollution of air'**
  String get guide_greenscore_lca_arg3_text6;

  /// No description provided for @guide_greenscore_lca_arg3_text7.
  ///
  /// In en, this message translates to:
  /// **'Marine & fresh water (particles, acidification, eutrophication)'**
  String get guide_greenscore_lca_arg3_text7;

  /// No description provided for @guide_greenscore_lca_arg3_text8.
  ///
  /// In en, this message translates to:
  /// **'Depletion of resources.'**
  String get guide_greenscore_lca_arg3_text8;

  /// No description provided for @guide_greenscore_bonuses_penalties_title.
  ///
  /// In en, this message translates to:
  /// **'Bonuses & penalties'**
  String get guide_greenscore_bonuses_penalties_title;

  /// No description provided for @guide_greenscore_bonuses_penalties_intro.
  ///
  /// In en, this message translates to:
  /// **'To reward better products within a category, we then apply **bonuses & penalties based on several criterion**:'**
  String get guide_greenscore_bonuses_penalties_intro;

  /// No description provided for @guide_greenscore_bonuses_penalties_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'Mode of production'**
  String get guide_greenscore_bonuses_penalties_arg1_title;

  /// No description provided for @guide_greenscore_bonuses_penalties_arg1_text.
  ///
  /// In en, this message translates to:
  /// **'A **bonus** is awarded to products that have an **official label, a label or a certification that guarantees environmental benefits** (organic, fair trade, HVE, Label Rouge, Bleu Blanc Cœur, MSC/ASC).'**
  String get guide_greenscore_bonuses_penalties_arg1_text;

  /// No description provided for @guide_greenscore_bonuses_penalties_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'Origin of ingredients'**
  String get guide_greenscore_bonuses_penalties_arg2_title;

  /// No description provided for @guide_greenscore_bonuses_penalties_arg2_text.
  ///
  /// In en, this message translates to:
  /// **'A **bonus** is awarded based on the origin of the ingredients. This bonus takes into account the **impact on transportation** and also the **environmental policy** of each producer\'s country.'**
  String get guide_greenscore_bonuses_penalties_arg2_text;

  /// No description provided for @guide_greenscore_bonuses_penalties_arg3_title.
  ///
  /// In en, this message translates to:
  /// **'Endangered species'**
  String get guide_greenscore_bonuses_penalties_arg3_title;

  /// No description provided for @guide_greenscore_bonuses_penalties_arg3_text.
  ///
  /// In en, this message translates to:
  /// **'A **penalty** is given to products that contain ingredients that have significant **negative impacts on biodiversity and ecosystems**, such as palm oil, the production of which is responsible for massive deforestation.'**
  String get guide_greenscore_bonuses_penalties_arg3_text;

  /// No description provided for @guide_greenscore_bonuses_penalties_arg4_title.
  ///
  /// In en, this message translates to:
  /// **'Packaging'**
  String get guide_greenscore_bonuses_penalties_arg4_title;

  /// No description provided for @guide_greenscore_bonuses_penalties_arg4_text.
  ///
  /// In en, this message translates to:
  /// **'A **penalty** is calculated to take into account the **circularity of packaging** (use of recycled raw material and recyclability) and overpacking.'**
  String get guide_greenscore_bonuses_penalties_arg4_text;

  /// No description provided for @guide_greenscore_transparency_title.
  ///
  /// In en, this message translates to:
  /// **'An increased need for transparency to better measure and reduce environmental impacts'**
  String get guide_greenscore_transparency_title;

  /// No description provided for @guide_greenscore_transparency_intro1.
  ///
  /// In en, this message translates to:
  /// **'To accurately calculate the Green-Score, it is necessary to have **information which is not necessarily specified on the packaging** (such as the origin and the exact percentage of each ingredient) or which is rarely available in usable form (such as a list of all the components of the packaging with the precise types of plastics used).'**
  String get guide_greenscore_transparency_intro1;

  /// No description provided for @guide_greenscore_transparency_intro2.
  ///
  /// In en, this message translates to:
  /// **'**Average values are used when this information is not yet available**, but we are now calling on everyone to help us collect this information which will be very useful for the Green-Score but also for many other uses.'**
  String get guide_greenscore_transparency_intro2;

  /// No description provided for @guide_greenscore_transparency_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'How citizens can help?'**
  String get guide_greenscore_transparency_arg1_title;

  /// No description provided for @guide_greenscore_transparency_arg1_text.
  ///
  /// In en, this message translates to:
  /// **'All citizens can help us gather and structure the information that is present on products or that can be deduced from them, such as information on **packaging**: \"Mission Emballages\": a large-scale collaborative inventory of packaging for all food products (in French).'**
  String get guide_greenscore_transparency_arg1_text;

  /// No description provided for @guide_greenscore_transparency_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'How manufacturers can help'**
  String get guide_greenscore_transparency_arg2_title;

  /// No description provided for @guide_greenscore_transparency_arg2_text.
  ///
  /// In en, this message translates to:
  /// **'Manufacturers can send us their information directly through our free platform for producers.'**
  String get guide_greenscore_transparency_arg2_text;

  /// No description provided for @guide_greenscore_better_product_title.
  ///
  /// In en, this message translates to:
  /// **'Which product is better for the planet?'**
  String get guide_greenscore_better_product_title;

  /// No description provided for @guide_greenscore_better_product_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'It can be hard to tell'**
  String get guide_greenscore_better_product_arg1_title;

  /// No description provided for @guide_greenscore_better_product_arg1_text.
  ///
  /// In en, this message translates to:
  /// **'Choosing sustainable food is one of the most powerful things we can do for the climate, as **our global food system is responsible for over a quarter of all greenhouse gas emissions**.\n(Source: Poore & Nemecek, Science, 2018).'**
  String get guide_greenscore_better_product_arg1_text;

  /// No description provided for @guide_greenscore_better_product_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'You have the power!'**
  String get guide_greenscore_better_product_arg2_title;

  /// No description provided for @guide_greenscore_better_product_arg2_text.
  ///
  /// In en, this message translates to:
  /// **'The good news is that this gives us a powerful way to create change.\n**Each of us eats around 1,000 meals every year**. That’s 1,000 opportunities to **choose a better future for the planet**!'**
  String get guide_greenscore_better_product_arg2_text;

  /// No description provided for @guide_greenscore_better_product_arg3_title.
  ///
  /// In en, this message translates to:
  /// **'Helps to be responsible and decide'**
  String get guide_greenscore_better_product_arg3_title;

  /// No description provided for @guide_greenscore_better_product_arg3_text.
  ///
  /// In en, this message translates to:
  /// **'Choosing sustainable food can feel complex. Labels are confusing and information is often missing. The Green-Score was created to make it simple, giving you a **clear**, **science-based**, and **transparent** environmental rating for food products, right where you need it: while you shop.'**
  String get guide_greenscore_better_product_arg3_text;

  /// No description provided for @guide_greenscore_better_product_arg4_title.
  ///
  /// In en, this message translates to:
  /// **'Transparency'**
  String get guide_greenscore_better_product_arg4_title;

  /// No description provided for @guide_greenscore_better_product_arg4_text.
  ///
  /// In en, this message translates to:
  /// **'Unlike proprietary labels, the Green-Score calculation is **completely open** and can be **verified by anyone**.'**
  String get guide_greenscore_better_product_arg4_text;

  /// The title of the guide (please don't forget the use of non-breaking spaces)
  ///
  /// In en, this message translates to:
  /// **'Ultra-processed foods'**
  String get guide_nova_title;

  /// No description provided for @guide_nova_what_is_nova_title.
  ///
  /// In en, this message translates to:
  /// **'What is ultra-processing?'**
  String get guide_nova_what_is_nova_title;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'The NOVA groups inform you about **the level of food processing**.'**
  String get guide_nova_what_is_nova_paragraph1;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'The NOVA classification allows for the categorisation of foods into **4 groups** based on their **degree of industrial processing** (minimally processed or unprocessed foods, culinary ingredients, processed foods, ultra-processed foods).'**
  String get guide_nova_what_is_nova_paragraph2;

  /// No description provided for @guide_nova_logos_caption.
  ///
  /// In en, this message translates to:
  /// **'The NOVA logos'**
  String get guide_nova_logos_caption;

  /// No description provided for @guide_nova_groups_title.
  ///
  /// In en, this message translates to:
  /// **'The 4 NOVA groups'**
  String get guide_nova_groups_title;

  /// No description provided for @guide_nova_groups_intro.
  ///
  /// In en, this message translates to:
  /// **'There are 4 NOVA groups, the problematic one being Group 4 - Ultra-processed foods.'**
  String get guide_nova_groups_intro;

  /// No description provided for @guide_nova_groups_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'Minimally processed or unprocessed foods'**
  String get guide_nova_groups_arg1_title;

  /// No description provided for @guide_nova_groups_arg1_text.
  ///
  /// In en, this message translates to:
  /// **'Unprocessed (or natural) foods are the **edible parts of plants** (seeds, fruits, leaves, stems, roots) **or animals** (muscle, offal, eggs, milk), as well as fungi, algae, and water, after being separated from nature.'**
  String get guide_nova_groups_arg1_text;

  /// No description provided for @guide_nova_groups_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'Processed culinary ingredients'**
  String get guide_nova_groups_arg2_title;

  /// No description provided for @guide_nova_groups_arg2_text.
  ///
  /// In en, this message translates to:
  /// **'Processed culinary ingredients, such as **oils, butter, sugar, and salt**, are substances derived from Group 1 foods or from nature through processes that include pressing, refining, grinding, milling, and drying.'**
  String get guide_nova_groups_arg2_text;

  /// No description provided for @guide_nova_groups_arg3_title.
  ///
  /// In en, this message translates to:
  /// **'Processed foods'**
  String get guide_nova_groups_arg3_title;

  /// No description provided for @guide_nova_groups_arg3_text.
  ///
  /// In en, this message translates to:
  /// **'Processed foods, such as bottled vegetables, canned fish, fruits in syrup, cheeses, and freshly made breads, are **primarily made by adding salt, oil, sugar, or other substances from Group 2 to Group 1** foods. Processes include various preservation or cooking methods, and in the case of breads and cheese, non-alcoholic fermentation. Most processed foods have two or three ingredients and are recognizable as modified versions of Group 1 foods. They can be eaten on their own or, more commonly, in combination with other foods.'**
  String get guide_nova_groups_arg3_text;

  /// No description provided for @guide_nova_groups_arg4_title.
  ///
  /// In en, this message translates to:
  /// **'Ultra-processed foods'**
  String get guide_nova_groups_arg4_title;

  /// No description provided for @guide_nova_groups_arg4_text.
  ///
  /// In en, this message translates to:
  /// **'Ultra-processed foods, such as soft drinks, sweet or savory packaged snacks, reconstituted meat products, and pre-prepared frozen dishes, **are not merely modified foods but formulations made mostly or entirely from substances derived from foods and additives**, with little to no intact Group 1 food. Ingredients in these formulations usually include those also found in processed foods, such as sugars, oils, fats, or salt. However, ultra-processed products also contain other sources of energy and nutrients not typically used in culinary preparations. Some of these are directly extracted from foods, such as casein, lactose, whey, and gluten.'**
  String get guide_nova_groups_arg4_text;

  /// No description provided for @guide_nova_explanations_title.
  ///
  /// In en, this message translates to:
  /// **'The problems with ultra-processing'**
  String get guide_nova_explanations_title;

  /// No description provided for @guide_nova_explanations_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'Extreme processing of food ingredients'**
  String get guide_nova_explanations_arg1_title;

  /// No description provided for @guide_nova_explanations_arg1_text.
  ///
  /// In en, this message translates to:
  /// **'Many are **derived from further processing of food constituents**, such as hydrogenated or interesterified oils, hydrolyzed proteins, soy protein isolate, maltodextrin, invert sugar, and high-fructose corn syrup.'**
  String get guide_nova_explanations_arg1_text;

  /// No description provided for @guide_nova_explanations_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'Additives that go beyond pure food safety'**
  String get guide_nova_explanations_arg2_title;

  /// No description provided for @guide_nova_explanations_arg2_text.
  ///
  /// In en, this message translates to:
  /// **'Additives in ultra-processed foods include some that are also used in processed foods, such as preservatives, antioxidants, and stabilisers. Classes of additives found only in ultra-processed products include those used **to imitate or enhance the sensory qualities of foods or to disguise unpalatable aspects of the final product**. These additives include dyes and other colours, colour stabilisers; flavors, flavor enhancers, non-sugar sweeteners; and processing aids such as carbonating, firming, bulking and anti-bulking agents, de-foaming, anti-caking and glazing agents, emulsifiers, sequestrants, and humectants.'**
  String get guide_nova_explanations_arg2_text;

  /// No description provided for @guide_nova_explanations_arg3_title.
  ///
  /// In en, this message translates to:
  /// **'Processing you can’t do at home'**
  String get guide_nova_explanations_arg3_title;

  /// No description provided for @guide_nova_explanations_arg3_text.
  ///
  /// In en, this message translates to:
  /// **'**A multitude of sequences of processes is used** to combine the usually many ingredients and to create the final product (hence \'ultra-processed\'). The processes include several **with no domestic equivalents**, such as hydrogenation and hydrolysation, extrusion and moulding, and pre-processing for frying.'**
  String get guide_nova_explanations_arg3_text;

  /// No description provided for @guide_nova_explanations_arg4_title.
  ///
  /// In en, this message translates to:
  /// **'The predatory and financial aspects of ultra-processing'**
  String get guide_nova_explanations_arg4_title;

  /// No description provided for @guide_nova_explanations_arg4_text.
  ///
  /// In en, this message translates to:
  /// **'**The overall purpose of ultra-processing is to create branded**, **convenient** (durable, ready to consume), **attractive** (hyper-palatable) and **highly profitable** (low-cost ingredients) food products designed to displace all other food groups. Ultra-processed food products are usually packaged attractively and marketed intensively.'**
  String get guide_nova_explanations_arg4_text;

  /// No description provided for @guide_nova_explanations_arg5_title.
  ///
  /// In en, this message translates to:
  /// **'A health hazard'**
  String get guide_nova_explanations_arg5_title;

  /// No description provided for @guide_nova_explanations_arg5_text.
  ///
  /// In en, this message translates to:
  /// **'Since 2018, with NutriNet-Santé, the first links between **the consumption of ultra-processed foods and increased risks of cancer, cardiovascular diseases, and diabetes have been highlighted**. Today, more than 90 studies worldwide confirm these findings.\nThe strongest associations relate to **obesity, cardiovascular mortality, and depressive symptoms**. On children, the effects are primarily observed on weight and lipid imbalances.'**
  String get guide_nova_explanations_arg5_text;

  /// No description provided for @guide_nova_explanations_arg6_title.
  ///
  /// In en, this message translates to:
  /// **'Countries recommend limiting them'**
  String get guide_nova_explanations_arg6_title;

  /// No description provided for @guide_nova_explanations_arg6_text.
  ///
  /// In en, this message translates to:
  /// **'Some countries use the NOVA groups for their dietary guidelines or goals, for instance:\n\n- **🇧🇷 Brazil**\'s dietary guidelines **recommend to limit consumption** of processed food and avoid ultra-processed food.\n\n- **🇫🇷 France**\'s public health nutritional policy goals for 2018-2022 aims to **reduce consumption of group 4 ultra-processed foods by 20%**.'**
  String get guide_nova_explanations_arg6_text;

  /// No description provided for @guide_nova_share_link.
  ///
  /// In en, this message translates to:
  /// **'https://world.openfoodfacts.org/nova'**
  String get guide_nova_share_link;

  /// The title of the guide (please don't forget the use of non-breaking spaces)
  ///
  /// In en, this message translates to:
  /// **'Welcome to Open Food Facts!'**
  String get guide_open_food_facts_title;

  /// No description provided for @guide_open_food_facts_what_is_open_food_facts_title.
  ///
  /// In en, this message translates to:
  /// **'What is Open Food Facts?'**
  String get guide_open_food_facts_what_is_open_food_facts_title;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts is a **collaborative**, **free**, and **open** database of food products from around the world.'**
  String get guide_open_food_facts_what_is_open_food_facts_paragraph1;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'We believe that everyone should have access to information about what they eat. By collecting data on ingredients, allergens, nutrition facts, and more, **we empower consumers to make informed choices** and drive the food industry **toward greater transparency**.'**
  String get guide_open_food_facts_what_is_open_food_facts_paragraph2;

  /// No description provided for @guide_open_food_facts_features_title.
  ///
  /// In en, this message translates to:
  /// **'Features of Open Food Facts'**
  String get guide_open_food_facts_features_title;

  /// No description provided for @guide_open_food_facts_features_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'Get alerts for your unwanted ingredients'**
  String get guide_open_food_facts_features_arg1_title;

  /// No description provided for @guide_open_food_facts_tips_title.
  ///
  /// In en, this message translates to:
  /// **'Tips for taking great photos'**
  String get guide_open_food_facts_tips_title;

  /// No description provided for @guide_open_food_facts_tips_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'Don’ts'**
  String get guide_open_food_facts_tips_arg1_title;

  /// No description provided for @guide_open_food_facts_tips_arg1_text1.
  ///
  /// In en, this message translates to:
  /// **'Avoid shadows and glare.'**
  String get guide_open_food_facts_tips_arg1_text1;

  /// No description provided for @guide_open_food_facts_tips_arg1_text2.
  ///
  /// In en, this message translates to:
  /// **'No blurry or out-of-focus text.'**
  String get guide_open_food_facts_tips_arg1_text2;

  /// No description provided for @guide_open_food_facts_tips_arg1_text3.
  ///
  /// In en, this message translates to:
  /// **'Don\'t crop out parts of the text.'**
  String get guide_open_food_facts_tips_arg1_text3;

  /// No description provided for @guide_open_food_facts_tips_arg1_text4.
  ///
  /// In en, this message translates to:
  /// **'Avoid busy backgrounds.'**
  String get guide_open_food_facts_tips_arg1_text4;

  /// No description provided for @guide_open_food_facts_tips_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'Do’s'**
  String get guide_open_food_facts_tips_arg2_title;

  /// No description provided for @guide_open_food_facts_tips_arg2_text1.
  ///
  /// In en, this message translates to:
  /// **'Use good, even lighting.'**
  String get guide_open_food_facts_tips_arg2_text1;

  /// No description provided for @guide_open_food_facts_tips_arg2_text2.
  ///
  /// In en, this message translates to:
  /// **'Ensure text is sharp and readable.'**
  String get guide_open_food_facts_tips_arg2_text2;

  /// No description provided for @guide_open_food_facts_tips_arg2_text3.
  ///
  /// In en, this message translates to:
  /// **'Capture the entire ingredients list.'**
  String get guide_open_food_facts_tips_arg2_text3;

  /// No description provided for @guide_open_food_facts_tips_arg2_text4.
  ///
  /// In en, this message translates to:
  /// **'Keep the product on a flat surface.'**
  String get guide_open_food_facts_tips_arg2_text4;

  /// No description provided for @guide_open_food_facts_scores_title.
  ///
  /// In en, this message translates to:
  /// **'Help us build the \"Wikipedia of Food\"'**
  String get guide_open_food_facts_scores_title;

  /// No description provided for @guide_open_food_facts_scores_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'A score on the nutritional quality'**
  String get guide_open_food_facts_scores_arg1_title;

  /// No description provided for @guide_open_food_facts_scores_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'A score to avoid ultra-processed foods'**
  String get guide_open_food_facts_scores_arg2_title;

  /// No description provided for @guide_open_food_facts_scores_arg3_title.
  ///
  /// In en, this message translates to:
  /// **'A score for the planet'**
  String get guide_open_food_facts_scores_arg3_title;

  /// No description provided for @guide_open_food_facts_share_link.
  ///
  /// In en, this message translates to:
  /// **'https://world-en.openfoodfacts.org/discover'**
  String get guide_open_food_facts_share_link;

  /// The title of the guide (please don't forget the use of non-breaking spaces)
  ///
  /// In en, this message translates to:
  /// **'Welcome to Open Pet Food Facts!'**
  String get guide_open_pet_food_facts_title;

  /// No description provided for @guide_open_pet_food_facts_what_is_open_pet_food_facts_title.
  ///
  /// In en, this message translates to:
  /// **'What is Open Pet Food Facts?'**
  String get guide_open_pet_food_facts_what_is_open_pet_food_facts_title;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'Open Pet Food Facts extends our mission to our furry friends! It\'s a **database of pet food products for cats, dogs, and other companions**.'**
  String get guide_open_pet_food_facts_what_is_open_pet_food_facts_paragraph1;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'We gather information on **ingredients**, **nutritional analysis**, and feeding guidelines to help pet owners choose the best food for their animals\' needs.'**
  String get guide_open_pet_food_facts_what_is_open_pet_food_facts_paragraph2;

  /// No description provided for @guide_open_pet_food_facts_features_title.
  ///
  /// In en, this message translates to:
  /// **'Features of Open Pet Food Facts'**
  String get guide_open_pet_food_facts_features_title;

  /// No description provided for @guide_open_pet_food_facts_features_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'Get alerts for your unwanted ingredients'**
  String get guide_open_pet_food_facts_features_arg1_title;

  /// No description provided for @guide_open_pet_food_facts_features_arg1_paragraph1.
  ///
  /// In en, this message translates to:
  /// **'Is your pet allergic to any ingredients? You can set a list of pet food ingredients to avoid, right in the app!'**
  String get guide_open_pet_food_facts_features_arg1_paragraph1;

  /// No description provided for @guide_open_pet_food_facts_tips_title.
  ///
  /// In en, this message translates to:
  /// **'Tips for taking great photos'**
  String get guide_open_pet_food_facts_tips_title;

  /// No description provided for @guide_open_pet_food_facts_tips_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'Don’ts'**
  String get guide_open_pet_food_facts_tips_arg1_title;

  /// No description provided for @guide_open_pet_food_facts_tips_arg1_text1.
  ///
  /// In en, this message translates to:
  /// **'Avoid shadows and glare.'**
  String get guide_open_pet_food_facts_tips_arg1_text1;

  /// No description provided for @guide_open_pet_food_facts_tips_arg1_text2.
  ///
  /// In en, this message translates to:
  /// **'No blurry or out-of-focus text.'**
  String get guide_open_pet_food_facts_tips_arg1_text2;

  /// No description provided for @guide_open_pet_food_facts_tips_arg1_text3.
  ///
  /// In en, this message translates to:
  /// **'Don\'t crop out parts of the text.'**
  String get guide_open_pet_food_facts_tips_arg1_text3;

  /// No description provided for @guide_open_pet_food_facts_tips_arg1_text4.
  ///
  /// In en, this message translates to:
  /// **'Avoid busy backgrounds.'**
  String get guide_open_pet_food_facts_tips_arg1_text4;

  /// No description provided for @guide_open_pet_food_facts_tips_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'Do’s'**
  String get guide_open_pet_food_facts_tips_arg2_title;

  /// No description provided for @guide_open_pet_food_facts_tips_arg2_text1.
  ///
  /// In en, this message translates to:
  /// **'Use good, even lighting.'**
  String get guide_open_pet_food_facts_tips_arg2_text1;

  /// No description provided for @guide_open_pet_food_facts_tips_arg2_text2.
  ///
  /// In en, this message translates to:
  /// **'Ensure text is sharp and readable.'**
  String get guide_open_pet_food_facts_tips_arg2_text2;

  /// No description provided for @guide_open_pet_food_facts_tips_arg2_text3.
  ///
  /// In en, this message translates to:
  /// **'Capture the entire ingredients list.'**
  String get guide_open_pet_food_facts_tips_arg2_text3;

  /// No description provided for @guide_open_pet_food_facts_tips_arg2_text4.
  ///
  /// In en, this message translates to:
  /// **'Keep the product on a flat surface.'**
  String get guide_open_pet_food_facts_tips_arg2_text4;

  /// No description provided for @guide_open_pet_food_facts_scores_title.
  ///
  /// In en, this message translates to:
  /// **'A note on scoring'**
  String get guide_open_pet_food_facts_scores_title;

  /// No description provided for @guide_open_pet_food_facts_scores_paragraph1.
  ///
  /// In en, this message translates to:
  /// **'Developing a scoring system for pet food **is not a priority right now**. The methodology would be complex, as nutritional needs vary greatly by species, age, and health condition. We haven’t found any independant scientific team yet, able to develop such a score.'**
  String get guide_open_pet_food_facts_scores_paragraph1;

  /// No description provided for @guide_open_pet_food_facts_share_link.
  ///
  /// In en, this message translates to:
  /// **'https://world-en.openpetfoodfacts.org/discover'**
  String get guide_open_pet_food_facts_share_link;

  /// The title of the guide (please don't forget the use of non-breaking spaces)
  ///
  /// In en, this message translates to:
  /// **'Welcome to Open Beauty Facts!'**
  String get guide_open_beauty_facts_title;

  /// No description provided for @guide_open_beauty_facts_what_is_open_beauty_facts_title.
  ///
  /// In en, this message translates to:
  /// **'What is Open Beauty Facts?'**
  String get guide_open_beauty_facts_what_is_open_beauty_facts_title;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'Open Beauty Facts is a collaborative database of **cosmetic products**.'**
  String get guide_open_beauty_facts_what_is_open_beauty_facts_paragraph1;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'Our goal is to decipher ingredient lists to help you **understand what\'s in your personal care items**. From moisturisers to makeup, we collect data on ingredients, allergens, and packaging to promote transparency in the cosmetics industry.'**
  String get guide_open_beauty_facts_what_is_open_beauty_facts_paragraph2;

  /// No description provided for @guide_open_beauty_facts_features_title.
  ///
  /// In en, this message translates to:
  /// **'Features of Open Beauty Facts'**
  String get guide_open_beauty_facts_features_title;

  /// No description provided for @guide_open_beauty_facts_features_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'Get alerts for your unwanted ingredients'**
  String get guide_open_beauty_facts_features_arg1_title;

  /// No description provided for @guide_open_beauty_facts_features_arg1_paragraph1.
  ///
  /// In en, this message translates to:
  /// **'Are you allergic to any ingredients? Want to avoid comedogenic substances? Want to steer away from controversial components? You can set a list of cosmetic ingredients to avoid, right in the app!'**
  String get guide_open_beauty_facts_features_arg1_paragraph1;

  /// No description provided for @guide_open_beauty_facts_tips_title.
  ///
  /// In en, this message translates to:
  /// **'Tips for taking great photos'**
  String get guide_open_beauty_facts_tips_title;

  /// No description provided for @guide_open_beauty_facts_tips_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'Don’ts'**
  String get guide_open_beauty_facts_tips_arg1_title;

  /// No description provided for @guide_open_beauty_facts_tips_arg1_text1.
  ///
  /// In en, this message translates to:
  /// **'Avoid shadows and glare.'**
  String get guide_open_beauty_facts_tips_arg1_text1;

  /// No description provided for @guide_open_beauty_facts_tips_arg1_text2.
  ///
  /// In en, this message translates to:
  /// **'No blurry or out-of-focus text.'**
  String get guide_open_beauty_facts_tips_arg1_text2;

  /// No description provided for @guide_open_beauty_facts_tips_arg1_text3.
  ///
  /// In en, this message translates to:
  /// **'Don\'t crop out parts of the text.'**
  String get guide_open_beauty_facts_tips_arg1_text3;

  /// No description provided for @guide_open_beauty_facts_tips_arg1_text4.
  ///
  /// In en, this message translates to:
  /// **'Avoid busy backgrounds.'**
  String get guide_open_beauty_facts_tips_arg1_text4;

  /// No description provided for @guide_open_beauty_facts_tips_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'Do’s'**
  String get guide_open_beauty_facts_tips_arg2_title;

  /// No description provided for @guide_open_beauty_facts_tips_arg2_text1.
  ///
  /// In en, this message translates to:
  /// **'Use good, even lighting.'**
  String get guide_open_beauty_facts_tips_arg2_text1;

  /// No description provided for @guide_open_beauty_facts_tips_arg2_text2.
  ///
  /// In en, this message translates to:
  /// **'Ensure text is sharp and readable.'**
  String get guide_open_beauty_facts_tips_arg2_text2;

  /// No description provided for @guide_open_beauty_facts_tips_arg2_text3.
  ///
  /// In en, this message translates to:
  /// **'Capture the entire ingredients list.'**
  String get guide_open_beauty_facts_tips_arg2_text3;

  /// No description provided for @guide_open_beauty_facts_tips_arg2_text4.
  ///
  /// In en, this message translates to:
  /// **'Take as many picture as need if the bottle is curved.'**
  String get guide_open_beauty_facts_tips_arg2_text4;

  /// No description provided for @guide_open_beauty_facts_tips_arg2_text5.
  ///
  /// In en, this message translates to:
  /// **'You might need to peel the label to see the list of ingredients.'**
  String get guide_open_beauty_facts_tips_arg2_text5;

  /// No description provided for @guide_open_beauty_facts_tips_arg2_text6.
  ///
  /// In en, this message translates to:
  /// **'Keep the product on a flat surface.'**
  String get guide_open_beauty_facts_tips_arg2_text6;

  /// No description provided for @guide_open_beauty_facts_scores_title.
  ///
  /// In en, this message translates to:
  /// **'A note on scoring'**
  String get guide_open_beauty_facts_scores_title;

  /// No description provided for @guide_open_beauty_facts_scores_paragraph1.
  ///
  /// In en, this message translates to:
  /// **'Unlike food products, the world of cosmetics **does not have a universally recognized, government-backed scoring system like the Nutri-Score**. Ingredient effects can be highly personal and depend on skin type, allergies, and individual concerns.'**
  String get guide_open_beauty_facts_scores_paragraph1;

  /// No description provided for @guide_open_beauty_facts_share_link.
  ///
  /// In en, this message translates to:
  /// **'https://world-en.openbeautyfacts.org/discover'**
  String get guide_open_beauty_facts_share_link;

  /// The title of the guide (please don't forget the use of non-breaking spaces)
  ///
  /// In en, this message translates to:
  /// **'Welcome to Open Prices!'**
  String get guide_open_prices_title;

  /// No description provided for @guide_open_prices_what_is_open_prices_title.
  ///
  /// In en, this message translates to:
  /// **'What is Open Prices?'**
  String get guide_open_prices_what_is_open_prices_title;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'Open Prices is a project to **collect and share prices of products around the world**. It\'s a publicly available dataset that can be used for research, analysis, and more. Open Prices is developed and maintained by Open Food Facts.'**
  String get guide_open_prices_what_is_open_prices_paragraph1;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'There are currently few companies that own large databases of product prices at the barcode level. These prices are not freely available, but sold at a high price to private actors, researchers and other organisations that can afford them.'**
  String get guide_open_prices_what_is_open_prices_paragraph2;

  /// No description provided for @guide_open_prices_how_title.
  ///
  /// In en, this message translates to:
  /// **'How does Open Prices work?'**
  String get guide_open_prices_how_title;

  /// No description provided for @guide_open_prices_how_paragraph1.
  ///
  /// In en, this message translates to:
  /// **'**We are crowdsourcing an open-source dataset of prices**. Prices can be added by users via this web app, or via the official Open Food Facts mobile app. Retailers or third-party apps can contribute as well by using our API.'**
  String get guide_open_prices_how_paragraph1;

  /// No description provided for @guide_open_prices_how_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'Collect photos of price tags in aisles'**
  String get guide_open_prices_how_arg1_title;

  /// No description provided for @guide_open_prices_how_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'Collect photos of receipts'**
  String get guide_open_prices_how_arg2_title;

  /// No description provided for @guide_open_prices_why_title.
  ///
  /// In en, this message translates to:
  /// **'Why is Open Food Facts doing this ?'**
  String get guide_open_prices_why_title;

  /// No description provided for @guide_open_prices_why_paragraph1.
  ///
  /// In en, this message translates to:
  /// **'Price information is of paramount importance to understand food systems. It\'s a key factor in understanding the cost of food and to promote healthier diets. Opening price data is a way to make it easier for researchers, journalists, and citizens to **have a better understanding of how food prices vary geographically and in time**.'**
  String get guide_open_prices_why_paragraph1;

  /// No description provided for @guide_open_prices_why_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'Track the evolution of prices over time'**
  String get guide_open_prices_why_arg1_title;

  /// No description provided for @guide_open_prices_why_arg1_text.
  ///
  /// In en, this message translates to:
  /// **'See the **evolution of prices**: shrinkflation, cheapflation, we can track them together!'**
  String get guide_open_prices_why_arg1_text;

  /// No description provided for @guide_open_prices_why_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'Compare prices near you'**
  String get guide_open_prices_why_arg2_title;

  /// No description provided for @guide_open_prices_why_arg2_text.
  ///
  /// In en, this message translates to:
  /// **'As we get more prices, you can spot **the cheapest stores around you**.'**
  String get guide_open_prices_why_arg2_text;

  /// No description provided for @guide_open_prices_scrapping_title.
  ///
  /// In en, this message translates to:
  /// **'Did you consider scraping prices from retailers\' websites?'**
  String get guide_open_prices_scrapping_title;

  /// No description provided for @guide_open_prices_scrapping_paragraph1.
  ///
  /// In en, this message translates to:
  /// **'For legal and technical reasons, **we don\'t consider scraping prices from retailers\' websites as a valid way to contribute to Open Prices**. We want to make sure that the prices we collect are accurate and up-to-date, and receiving scraped prices from contributors doesn\'t allow us to do that.'**
  String get guide_open_prices_scrapping_paragraph1;

  /// No description provided for @guide_open_prices_scrapping_paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Price scraping is a considered option in a future version of Open Prices, but it would be done by Open Prices itself so that we can have a proof of the price based on the HTML page.'**
  String get guide_open_prices_scrapping_paragraph2;

  /// No description provided for @guide_open_prices_retailers_title.
  ///
  /// In en, this message translates to:
  /// **'I\'m a retailer and I want to contribute prices. How can I do that?'**
  String get guide_open_prices_retailers_title;

  /// No description provided for @guide_open_prices_retailers_paragraph1.
  ///
  /// In en, this message translates to:
  /// **'You can contribute prices by using our API.\nIf you want to contribute prices at scale, please get in touch with us at prices@openfoodfacts.org.'**
  String get guide_open_prices_retailers_paragraph1;

  /// No description provided for @guide_open_prices_share_link.
  ///
  /// In en, this message translates to:
  /// **'https://prices.openfoodfacts.org/about'**
  String get guide_open_prices_share_link;

  /// The title of the guide (please don't forget the use of non-breaking spaces)
  ///
  /// In en, this message translates to:
  /// **'Welcome to Open Products Facts!'**
  String get guide_open_products_facts_title;

  /// No description provided for @guide_open_products_facts_what_is_open_products_facts_title.
  ///
  /// In en, this message translates to:
  /// **'What is Open Products Facts?'**
  String get guide_open_products_facts_what_is_open_products_facts_title;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'Open Products Facts is a massive, open database for **any product with a barcode, which is not food, cosmetic or pet food**.'**
  String get guide_open_products_facts_what_is_open_products_facts_paragraph1;

  /// Text between asterisks (eg: **My Text**) means text in bold. Please try to keep it.
  ///
  /// In en, this message translates to:
  /// **'From **electronics** to **toys**, and **clothes** to **cleaning supplies**, if it has a barcode, it can be added. This project aims to create an \"Internet of Things\" for everyday objects, making information about them universally accessible.'**
  String get guide_open_products_facts_what_is_open_products_facts_paragraph2;

  /// No description provided for @guide_open_products_facts_features_title.
  ///
  /// In en, this message translates to:
  /// **'Features of Open Products Facts'**
  String get guide_open_products_facts_features_title;

  /// No description provided for @guide_open_products_facts_features_text.
  ///
  /// In en, this message translates to:
  /// **'Open Products Facts aims to provide consumers to **extend the life of objects** by providing the circular solutions to maintain, **repair**, **recycle** their objects or give them a new owner.'**
  String get guide_open_products_facts_features_text;

  /// No description provided for @guide_open_products_facts_features_arg1_title.
  ///
  /// In en, this message translates to:
  /// **'Carbon footprints for some products'**
  String get guide_open_products_facts_features_arg1_title;

  /// No description provided for @guide_open_products_facts_features_arg1_text.
  ///
  /// In en, this message translates to:
  /// **'**Impact CO2** by French Environment Authority ADEME provides the **carbon impact** of many categories, make sure to categorise products precisely.'**
  String get guide_open_products_facts_features_arg1_text;

  /// No description provided for @guide_open_products_facts_features_arg2_title.
  ///
  /// In en, this message translates to:
  /// **'Reparability index for many products'**
  String get guide_open_products_facts_features_arg2_title;

  /// No description provided for @guide_open_products_facts_features_arg2_text.
  ///
  /// In en, this message translates to:
  /// **'Whenever a French reparability index is available, we’ll display it. Moreover, **you can start collecting the variables using the Folksonomy Engine**; so that we can recompute it ourselves in the future, even in countries where it’s not available.'**
  String get guide_open_products_facts_features_arg2_text;

  /// No description provided for @guide_open_products_facts_features_arg3_title.
  ///
  /// In en, this message translates to:
  /// **'Find ways to donate/resell your product'**
  String get guide_open_products_facts_features_arg3_title;

  /// No description provided for @guide_open_products_facts_features_arg3_text.
  ///
  /// In en, this message translates to:
  /// **'We provide links to **third party circular friendly services** that help you get the kind of product you’re looking for, as a second hand product, to be more gentle on planetary resources.\nNote that we’re not paid to do that, and that the system only works as an example for two websites in France. You can help expand this system by documenting more sites on the wiki.'**
  String get guide_open_products_facts_features_arg3_text;

  /// No description provided for @guide_open_products_facts_information_title.
  ///
  /// In en, this message translates to:
  /// **'What information is useful?'**
  String get guide_open_products_facts_information_title;

  /// No description provided for @guide_open_products_facts_information_text.
  ///
  /// In en, this message translates to:
  /// **'For such a wide range of items, **the data we collect is flexible**. To do that, **we created the Folksonomy Engine**.'**
  String get guide_open_products_facts_information_text;

  /// No description provided for @guide_open_products_facts_folksonomy_title.
  ///
  /// In en, this message translates to:
  /// **'The Folksonomy Engine'**
  String get guide_open_products_facts_folksonomy_title;

  /// No description provided for @guide_open_products_facts_folksonomy_paragraph1.
  ///
  /// In en, this message translates to:
  /// **'The Folksonomy Engine is a tool to help you complete products with relevant properties. This helps improve search and discoverability, but also compute and display interesting things in the future.'**
  String get guide_open_products_facts_folksonomy_paragraph1;

  /// No description provided for @guide_open_products_facts_folksonomy_paragraph2.
  ///
  /// In en, this message translates to:
  /// **'You can add any keys and values like: **compatibility_with_5G_mobile_network: yes**'**
  String get guide_open_products_facts_folksonomy_paragraph2;

  /// No description provided for @guide_open_products_facts_folksonomy_paragraph3.
  ///
  /// In en, this message translates to:
  /// **'You’ll get autosuggestion of possible properties, and you are very welcome to add and document new ones on your favorite kinds of products.'**
  String get guide_open_products_facts_folksonomy_paragraph3;

  /// No description provided for @guide_open_products_facts_share_link.
  ///
  /// In en, this message translates to:
  /// **'https://world-en.openproductsfacts.org/discover'**
  String get guide_open_products_facts_share_link;

  /// No description provided for @guide_open_preferences_button_title.
  ///
  /// In en, this message translates to:
  /// **'Open food preferences'**
  String get guide_open_preferences_button_title;

  /// No description provided for @guide_coming_soon_button_title.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get guide_coming_soon_button_title;

  /// No description provided for @guide_learn_more_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap to learn more'**
  String get guide_learn_more_subtitle;

  /// Badge to indicate that the product is in preview mode (Be careful with this translation)
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview_badge;

  /// A button to send feedback about the prices feature
  ///
  /// In en, this message translates to:
  /// **'Click here to send us your feedback about this new feature!'**
  String get prices_feedback_form;

  /// Button to select an action in a list (eg: Share, Delete, …)
  ///
  /// In en, this message translates to:
  /// **'Select an action'**
  String get menu_button_list_actions;

  /// Error message when loading a photo fails to load
  ///
  /// In en, this message translates to:
  /// **'Error loading photo'**
  String get error_loading_photo;

  /// An action to use the current picture to be used as front/ingredients…
  ///
  /// In en, this message translates to:
  /// **'Use as…'**
  String get photo_viewer_action_use_picture_as;

  /// Message explaining what the three dots (…) button on "More interesting photos" does
  ///
  /// In en, this message translates to:
  /// **'Use this picture as…'**
  String get photo_viewer_use_picture_as_tooltip;

  /// The title of a dialog to use the current picture as front/ingredients…
  ///
  /// In en, this message translates to:
  /// **'Use this picture as… ({language})'**
  String photo_viewer_use_picture_as_title(String language);

  /// Button to show details of the photo
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get photo_viewer_details_button;

  /// Accessibility label for the Details button on a photo
  ///
  /// In en, this message translates to:
  /// **'Details of this photo'**
  String get photo_viewer_details_button_accessibility_label;

  /// Title of the photo details dialog
  ///
  /// In en, this message translates to:
  /// **'Details of the photo'**
  String get photo_viewer_details_title;

  /// Label for the author of a photo
  ///
  /// In en, this message translates to:
  /// **'Contributor'**
  String get photo_viewer_details_contributor_title;

  /// Label for the size of a photo
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get photo_viewer_details_size_title;

  /// Value for the size of a photo
  ///
  /// In en, this message translates to:
  /// **'{width} x {height} pixels'**
  String photo_viewer_details_size_value(int width, int height);

  /// Label for the uploaded date of a photo
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get photo_viewer_details_date_title;

  /// Label for the link of a photo
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get photo_viewer_details_url_title;

  /// Label for the button to view the original full resolution image in browser
  ///
  /// In en, this message translates to:
  /// **'View original image'**
  String get photo_viewer_details_original_title;

  /// Compatibility score on top of the product page. The sentence is "100%" Compatible
  ///
  /// In en, this message translates to:
  /// **'Compatible'**
  String get product_page_compatibility_score;

  /// The button label for multi-selecting products in a user list
  ///
  /// In en, this message translates to:
  /// **'Multi-select'**
  String get user_lists_action_multi_select;

  /// Message explaining that the score is the compatibility score
  ///
  /// In en, this message translates to:
  /// **'Your compatibility score: {score}%'**
  String product_page_compatibility_score_tooltip(String score);

  /// Accessibility label for the image on the product page
  ///
  /// In en, this message translates to:
  /// **'Front picture'**
  String get product_image_front_accessibility_label;

  /// Accessibility label for the image of ingredients
  ///
  /// In en, this message translates to:
  /// **'Ingredients picture'**
  String get product_image_ingredients_accessibility_label;

  /// Accessibility label for the image of the nutrition
  ///
  /// In en, this message translates to:
  /// **'Nutrition picture'**
  String get product_image_nutrition_accessibility_label;

  /// Accessibility label for the image of the packaging
  ///
  /// In en, this message translates to:
  /// **'Packaging picture'**
  String get product_image_packaging_accessibility_label;

  /// Accessibility label for an image
  ///
  /// In en, this message translates to:
  /// **'Other picture'**
  String get product_image_other_accessibility_label;

  /// Small message to indicate that the image may be outdated
  ///
  /// In en, this message translates to:
  /// **'This picture may be outdated'**
  String get product_image_outdated_message;

  /// Accessibility label for the image on the product page when it may be outdated
  ///
  /// In en, this message translates to:
  /// **'{type} (this image may be outdated)'**
  String product_image_outdated_message_accessibility_label(String type);

  /// Accessibility label for the image on the product page when it may be locked (producer provided)
  ///
  /// In en, this message translates to:
  /// **'{type} (this image may be locked by the producer)'**
  String product_image_locked_message_accessibility_label(String type);

  /// Small message that will be displayed above the picture (please keep it short)
  ///
  /// In en, this message translates to:
  /// **'Unable to load the image!'**
  String get product_image_error;

  /// Accessibility label for the image on the product page when it fails to load
  ///
  /// In en, this message translates to:
  /// **'Unable to load the {type} (network error?)'**
  String product_image_error_accessibility_label(String type);

  /// Small message that will be displayed above the picture (please keep it short) when there is no image available on the database. A line break is not mandatory.
  ///
  /// In en, this message translates to:
  /// **'No\nimage!'**
  String get product_page_image_no_image_available;

  /// Accessibility label for the image on the product page when there is no image available on the database
  ///
  /// In en, this message translates to:
  /// **'No picture available for this product'**
  String get product_page_image_no_image_available_accessibility_label;

  /// Accessibility label for the Settings icon in the action bar (= bottom bar) on the product page
  ///
  /// In en, this message translates to:
  /// **'Reorder or hide actions'**
  String get product_page_action_bar_settings_accessibility_label;

  /// Title for the modal allowing to show and reorder actions
  ///
  /// In en, this message translates to:
  /// **'Edit actions'**
  String get product_page_action_bar_setting_modal_title;

  /// Accessibility label to move up an action
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get product_page_action_bar_item_move_up;

  /// Accessibility label to move down an action
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get product_page_action_bar_item_move_down;

  /// Accessibility label to enable action (= make it visible)
  ///
  /// In en, this message translates to:
  /// **'Enable action'**
  String get product_page_action_bar_item_enable;

  /// Accessibility label to disable action (= make it invisible)
  ///
  /// In en, this message translates to:
  /// **'Disable action'**
  String get product_page_action_bar_item_disable;

  /// When a product has pending edits (being sent to the server), there is a message on the product page (here is the title of the message).
  ///
  /// In en, this message translates to:
  /// **'Uploading your edits…'**
  String get product_page_pending_operations_banner_title;

  /// When a product has pending edits (being sent to the server), there is a message on the product page. Please keep the ** syntax to make the text bold.
  ///
  /// In en, this message translates to:
  /// **'The data displayed on this page **does not yet reflect your modifications**.\nPlease wait a few seconds…'**
  String get product_page_pending_operations_banner_message;

  /// Button to add a language (eg: for photos) to a product
  ///
  /// In en, this message translates to:
  /// **'Add a language'**
  String get product_add_a_language;

  /// Accessibility label for a barcode image
  ///
  /// In en, this message translates to:
  /// **'Barcode {barcode}'**
  String barcode_accessibility_label(String barcode);

  /// Warning message. Keep it short.
  ///
  /// In en, this message translates to:
  /// **'Probably invalid barcode'**
  String get barcode_probably_invalid;

  /// A message explaining the goal of the Close button on a card of the carousel
  ///
  /// In en, this message translates to:
  /// **'Remove this product from the carousel'**
  String get carousel_close_tooltip;

  /// A label on top of the carousel card when the barcode is not supported by the app
  ///
  /// In en, this message translates to:
  /// **'Unsupported barcode!'**
  String get carousel_unsupported_header;

  /// No description provided for @carousel_unsupported_title.
  ///
  /// In en, this message translates to:
  /// **'Ooops!'**
  String get carousel_unsupported_title;

  /// No description provided for @carousel_unsupported_text.
  ///
  /// In en, this message translates to:
  /// **'The barcode scanned is not supported by Open Food Facts!'**
  String get carousel_unsupported_text;

  /// A label on top of the carousel card when there is an error (mainly network issues)
  ///
  /// In en, this message translates to:
  /// **'Error!'**
  String get carousel_error_header;

  /// No description provided for @carousel_error_title.
  ///
  /// In en, this message translates to:
  /// **'It\'s a bummer!'**
  String get carousel_error_title;

  /// No description provided for @carousel_error_text_1.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t download information on this barcode:'**
  String get carousel_error_text_1;

  /// Please keep the ** syntax to make the text bold
  ///
  /// In en, this message translates to:
  /// **'Please check your Internet connection or click this button:'**
  String get carousel_error_text_2;

  /// No description provided for @carousel_error_button.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get carousel_error_button;

  /// A label on top of the carousel card when the product is not in the database (= it needs to be created)
  ///
  /// In en, this message translates to:
  /// **'Unknown product'**
  String get carousel_unknown_product_header;

  /// Please keep the __ syntax to underline the text
  ///
  /// In en, this message translates to:
  /// **'Congratulations!\nYou\'ve found __the rare gem!__'**
  String get carousel_unknown_product_title;

  /// Please keep the ** syntax to make the text bold
  ///
  /// In en, this message translates to:
  /// **'Our collaborative database contains more than **3 million products**, but this barcode doesn\'t exist: '**
  String get carousel_unknown_product_text;

  /// No description provided for @carousel_unknown_product_button.
  ///
  /// In en, this message translates to:
  /// **'Add this product'**
  String get carousel_unknown_product_button;

  /// A label on top of the carousel card when data about the product is loading
  ///
  /// In en, this message translates to:
  /// **'Loading information...'**
  String get carousel_loading_header;

  /// No description provided for @carousel_loading_title.
  ///
  /// In en, this message translates to:
  /// **'You\'ve just scanned a product with the following barcode:'**
  String get carousel_loading_title;

  /// Please keep the ** syntax to make the text bold
  ///
  /// In en, this message translates to:
  /// **'We are searching for it in our database of more than **3 million products!**'**
  String get carousel_loading_text;

  /// Example of products for food category
  ///
  /// In en, this message translates to:
  /// **'Vegetables, fruits, frozen food…'**
  String get product_type_subtitle_food;

  /// Example of products for beauty category
  ///
  /// In en, this message translates to:
  /// **'Makeup, soaps, toothpastes…'**
  String get product_type_subtitle_beauty;

  /// Example of products for pet food category
  ///
  /// In en, this message translates to:
  /// **'Food for dogs, cats…'**
  String get product_type_subtitle_pet_food;

  /// Example of products for other categories
  ///
  /// In en, this message translates to:
  /// **'Smartphones, furniture…'**
  String get product_type_subtitle_product;

  /// No description provided for @photo_field_front.
  ///
  /// In en, this message translates to:
  /// **'Product photo'**
  String get photo_field_front;

  /// No description provided for @photo_field_ingredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients photo'**
  String get photo_field_ingredients;

  /// No description provided for @photo_field_nutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition photo'**
  String get photo_field_nutrition;

  /// No description provided for @photo_field_packaging.
  ///
  /// In en, this message translates to:
  /// **'Recycling instructions photo'**
  String get photo_field_packaging;

  /// No description provided for @photo_already_exists.
  ///
  /// In en, this message translates to:
  /// **'This photo already exists'**
  String get photo_already_exists;

  /// No description provided for @photo_missing.
  ///
  /// In en, this message translates to:
  /// **'This photo is missing'**
  String get photo_missing;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// Button to rotate a photo to the left
  ///
  /// In en, this message translates to:
  /// **'Rotate left'**
  String get photo_rotate_left;

  /// Button to rotate a photo to the right
  ///
  /// In en, this message translates to:
  /// **'Rotate right'**
  String get photo_rotate_right;

  /// Button to undo the previous action on a photo
  ///
  /// In en, this message translates to:
  /// **'Undo the previous action'**
  String get photo_undo_action;

  /// Accessibility label for the world map in the knowledge panel
  ///
  /// In en, this message translates to:
  /// **'A world map of {location}'**
  String knowledge_panel_world_map_accessibility_label(String location);

  /// Attribution for OpenStreetMap contributors
  ///
  /// In en, this message translates to:
  /// **'OpenStreetMap contributors'**
  String get open_street_map_contributor_attribution;

  /// Acronym for Not Applicable
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get not_applicable_short;

  /// Warning text at the beginning of a sentence in the knowledge panel (you can find this word on the NutriScore KP of 3033491279300)
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get knowledge_panel_warning_text;

  /// No description provided for @knowledge_panel_nutriscore_banner_incorrect_score_title.
  ///
  /// In en, this message translates to:
  /// **'Why is this Nutri-Score different from the one on the package?'**
  String get knowledge_panel_nutriscore_banner_incorrect_score_title;

  /// No description provided for @knowledge_panel_nutriscore_banner_incorrect_score_message.
  ///
  /// In en, this message translates to:
  /// **'There are two possible explanations:\nThe list of ingredients and/or nutrition facts are not up-to-date.\n\nWe provide the \"New calculation\" of the Nutri-Score (or V2). Please check that you have the banner \"New calculation\" on the package.'**
  String get knowledge_panel_nutriscore_banner_incorrect_score_message;

  /// No description provided for @knowledge_panel_nutriscore_banner_incorrect_score_button1.
  ///
  /// In en, this message translates to:
  /// **'Check ingredients'**
  String get knowledge_panel_nutriscore_banner_incorrect_score_button1;

  /// No description provided for @knowledge_panel_nutriscore_banner_incorrect_score_button2.
  ///
  /// In en, this message translates to:
  /// **'Check nutrition facts'**
  String get knowledge_panel_nutriscore_banner_incorrect_score_button2;

  /// Error message when the app can't open a URL
  ///
  /// In en, this message translates to:
  /// **'Unfortunately, we can\'t open the URL:\n{url}'**
  String url_not_supported(String url);

  /// Product list popup menu item to export the list
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get product_list_export;

  /// Product list popup menu item to import a list
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get product_list_import;

  /// Action to see the barcode of a product
  ///
  /// In en, this message translates to:
  /// **'View barcode'**
  String get product_footer_action_barcode;

  /// Action to see the barcode of a product (short text)
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get product_footer_action_barcode_short;

  /// Action to see to open the OxF website of the given product
  ///
  /// In en, this message translates to:
  /// **'Open website'**
  String get product_footer_action_open_website;

  /// Action to see to report a product
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get product_footer_action_report;

  /// Action to open the contributor's guide. If you are in a non-English language, please translate this sentence instead: "Help (EN)"
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get product_footer_action_contributor_guide;

  /// Action to view data quality warnings
  ///
  /// In en, this message translates to:
  /// **'Data quality'**
  String get product_footer_action_data_quality_tags;

  /// Label of the for me tab on the product page
  ///
  /// In en, this message translates to:
  /// **'For me'**
  String get product_page_tab_for_me;

  /// Title for the compatibility score
  ///
  /// In en, this message translates to:
  /// **'My compatibility'**
  String get product_page_for_me_compatibility_score_title;

  /// Compatibility score value in the For me tab on the product page
  ///
  /// In en, this message translates to:
  /// **'{value}% compatible'**
  String product_page_for_me_compatibility_score_value(int value);

  /// Message displayed when there is not enough data to compute a compatibility score for a product
  ///
  /// In en, this message translates to:
  /// **'Insufficient data to compute a compatibility score.'**
  String get product_page_for_me_compatibility_score_uncomputable;

  /// Message displayed when a compatibility score can't be computed for a product
  ///
  /// In en, this message translates to:
  /// **'A score can\'t be computed for a product of type \"{productType}\".'**
  String product_page_for_me_compatibility_score_unsupported(
    String productType,
  );

  /// Button to order the attributes by importance in the For me tab on the product page
  ///
  /// In en, this message translates to:
  /// **'Importance'**
  String get product_page_for_me_attributes_order_importance;

  /// Button to order the attributes by evaluation score in the For me tab on the product page
  ///
  /// In en, this message translates to:
  /// **'Matches'**
  String get product_page_for_me_attributes_order_evaluation;

  /// Title for the group of attributes that are good matches for the user
  ///
  /// In en, this message translates to:
  /// **'Good matches'**
  String get product_page_for_me_attributes_group_good_matches;

  /// Title for the group of attributes that are average matches for the user
  ///
  /// In en, this message translates to:
  /// **'Average matches'**
  String get product_page_for_me_attributes_group_average_matches;

  /// Title for the group of attributes that are bad matches for the user
  ///
  /// In en, this message translates to:
  /// **'Bad matches'**
  String get product_page_for_me_attributes_group_bad_matches;

  /// Title for the group of attributes that are unknown matches for the user
  ///
  /// In en, this message translates to:
  /// **'Unknown matches'**
  String get product_page_for_me_attributes_group_unknown_matches;

  /// Label of the website tab on the product page
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get product_page_tab_website;

  /// Label of the prices tab on the product page
  ///
  /// In en, this message translates to:
  /// **'Prices'**
  String get product_page_tab_prices;

  /// No description provided for @prices_explanation_card_title.
  ///
  /// In en, this message translates to:
  /// **'Why prices?'**
  String get prices_explanation_card_title;

  /// No description provided for @prices_explanation_card_line1.
  ///
  /// In en, this message translates to:
  /// **'**Open Prices** is a project to collect and share prices of products around the world 🌍. Open Prices is developed and maintained by Open Food Facts.'**
  String get prices_explanation_card_line1;

  /// No description provided for @explanation_card_learn_more_button.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get explanation_card_learn_more_button;

  /// Label of the folksonomy tab on the product page
  ///
  /// In en, this message translates to:
  /// **'Folksonomy'**
  String get product_page_tab_folksonomy;

  /// No description provided for @folksonomy_explanation_card_title.
  ///
  /// In en, this message translates to:
  /// **'What are Folksonomy attributes?'**
  String get folksonomy_explanation_card_title;

  /// No description provided for @folksonomy_explanation_card_line1.
  ///
  /// In en, this message translates to:
  /// **'Attributes are **key-value** based.'**
  String get folksonomy_explanation_card_line1;

  /// No description provided for @folksonomy_explanation_card_line2.
  ///
  /// In en, this message translates to:
  /// **'These properties are created and filed by contributors for any kind of usages.'**
  String get folksonomy_explanation_card_line2;

  /// Label of the 'open external link' action on a folksonomy entry
  ///
  /// In en, this message translates to:
  /// **'Open external link'**
  String get folksonomy_action_external_link_title;

  /// Label of the action on a folksonomy entry that opens Nutri-Patrol (the moderation tool) to report a problem with it
  ///
  /// In en, this message translates to:
  /// **'Report an issue'**
  String get folksonomy_action_report;

  /// Warning about the 'open external link' action on a folksonomy entry
  ///
  /// In en, this message translates to:
  /// **'External links may be unsafe. Do you really want to visit it?'**
  String get folksonomy_action_external_link_warning;

  /// No description provided for @prices_products_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No price available'**
  String get prices_products_empty_title;

  /// No description provided for @prices_products_empty_explanation.
  ///
  /// In en, this message translates to:
  /// **'Be the first to contribute!'**
  String get prices_products_empty_explanation;

  /// Number of products for one-page result
  ///
  /// In en, this message translates to:
  /// **'Top {pageSize} products (total: {total})'**
  String prices_products_list_length_many_pages(int pageSize, int total);

  /// Title for the app review card in the tagline
  ///
  /// In en, this message translates to:
  /// **'Are you enjoying this app?'**
  String get app_review_title;

  /// Item in the app review card with the lowest rating
  ///
  /// In en, this message translates to:
  /// **'Could do better'**
  String get app_review_low;

  /// Item in the app review card with an average rating
  ///
  /// In en, this message translates to:
  /// **'Not bad'**
  String get app_review_medium;

  /// Item in the app review card with the highest rating
  ///
  /// In en, this message translates to:
  /// **'I love it!'**
  String get app_review_high;

  /// Title of the modal sheet displayed when the user has not selected the highest value
  ///
  /// In en, this message translates to:
  /// **'Help us improve our application'**
  String get app_review_feedback_modal_title;

  /// Content of the modal sheet displayed when the user has not selected the highest value
  ///
  /// In en, this message translates to:
  /// **'If you have a few minutes, could you answer this form so that **we can improve in future updates**:'**
  String get app_review_feedback_modal_content;

  /// Answer the form button
  ///
  /// In en, this message translates to:
  /// **'Answer the form'**
  String get app_review_feedback_modal_open_form;

  /// Ask me later button
  ///
  /// In en, this message translates to:
  /// **'Ask me later'**
  String get app_review_feedback_modal_later;

  /// Message to indicate that user can now extract of nutrients from a picture
  ///
  /// In en, this message translates to:
  /// **'NEW: You can automatically extract the nutrients from the picture!'**
  String get nutrition_facts_extract_new;

  /// Button to extraction of nutrients from a picture
  ///
  /// In en, this message translates to:
  /// **'Extract now'**
  String get nutrition_facts_extract_button_text;

  /// Message to indicate that the extraction of nutrients from a picture is in progress
  ///
  /// In en, this message translates to:
  /// **'Extraction in progress…'**
  String get nutrition_facts_extract_in_progress;

  /// Message to indicate that the extraction of nutrients from a picture was successful
  ///
  /// In en, this message translates to:
  /// **'Extraction successful'**
  String get nutrition_facts_extract_successful;

  /// Message to indicate that the extraction of nutrients from a picture failed
  ///
  /// In en, this message translates to:
  /// **'Failed to extract nutrients from picture'**
  String get nutrition_facts_extract_failed;

  /// Label for the discount on prices
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get prices_discount;

  /// Label for statistics section
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get prices_stats_statistics;

  /// Title for the prices statistics page
  ///
  /// In en, this message translates to:
  /// **'Prices Statistics'**
  String get prices_stats_title;

  /// Title for the prices section
  ///
  /// In en, this message translates to:
  /// **'Prices'**
  String get prices_stats_prices_section;

  /// Title for the products section
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get prices_stats_products_section;

  /// Title for the locations section
  ///
  /// In en, this message translates to:
  /// **'Locations'**
  String get prices_stats_locations_section;

  /// Title for the proofs section
  ///
  /// In en, this message translates to:
  /// **'Proofs'**
  String get prices_stats_proofs_section;

  /// Title for the contributors section
  ///
  /// In en, this message translates to:
  /// **'Contributors'**
  String get prices_stats_contributors_section;

  /// Title for the experiments section
  ///
  /// In en, this message translates to:
  /// **'Experiments'**
  String get prices_stats_experiments_section;

  /// Title for the miscellaneous section
  ///
  /// In en, this message translates to:
  /// **'Miscellaneous'**
  String get prices_stats_misc_section;

  /// Label for total count
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get prices_stats_total;

  /// Label for count with barcode
  ///
  /// In en, this message translates to:
  /// **'With a barcode'**
  String get prices_stats_with_barcode;

  /// Label for count with category
  ///
  /// In en, this message translates to:
  /// **'With a category'**
  String get prices_stats_with_category;

  /// Label for count with discount
  ///
  /// In en, this message translates to:
  /// **'With a discount'**
  String get prices_stats_with_discount;

  /// Label for community count
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get prices_stats_community;

  /// Label for consumption count
  ///
  /// In en, this message translates to:
  /// **'Consumption'**
  String get prices_stats_consumption;

  /// Label for count with price
  ///
  /// In en, this message translates to:
  /// **'With a price'**
  String get prices_stats_with_price;

  /// Label for food count
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get prices_stats_food;

  /// Label for beauty count
  ///
  /// In en, this message translates to:
  /// **'Beauty'**
  String get prices_stats_beauty;

  /// Label for products count
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get prices_stats_products;

  /// Label for pet food count
  ///
  /// In en, this message translates to:
  /// **'Pet food'**
  String get prices_stats_pet_food;

  /// Label for OpenStreetMap count
  ///
  /// In en, this message translates to:
  /// **'OpenStreetMap'**
  String get prices_stats_osm;

  /// Label for online count
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get prices_stats_online;

  /// Label for countries count
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get prices_stats_countries;

  /// Label for price tag count
  ///
  /// In en, this message translates to:
  /// **'Price tag'**
  String get prices_stats_price_tag;

  /// Label for receipt count
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get prices_stats_receipt;

  /// Label for GDPR request count
  ///
  /// In en, this message translates to:
  /// **'GDPR request'**
  String get prices_stats_gdpr_request;

  /// Label for shop import count
  ///
  /// In en, this message translates to:
  /// **'Shop import'**
  String get prices_stats_shop_import;

  /// Label for challenges count
  ///
  /// In en, this message translates to:
  /// **'Challenges'**
  String get prices_stats_challenges;

  /// Label for prices linked to a price tag count
  ///
  /// In en, this message translates to:
  /// **'Prices linked to a price tag'**
  String get prices_stats_linked_to_price_tag;

  /// Label for currencies count
  ///
  /// In en, this message translates to:
  /// **'Currencies'**
  String get prices_stats_currencies;

  /// Label for years count
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get prices_stats_years;

  /// Title for prices and proofs per source section
  ///
  /// In en, this message translates to:
  /// **'Prices and proofs per source'**
  String get prices_stats_by_source_title;

  /// Label for website source
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get prices_stats_website;

  /// Label for mobile app source
  ///
  /// In en, this message translates to:
  /// **'Mobile app'**
  String get prices_stats_mobile_app;

  /// Label for API source
  ///
  /// In en, this message translates to:
  /// **'API'**
  String get prices_stats_api;

  /// Label for other sources
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get prices_stats_other;

  /// Label for last updated timestamp
  ///
  /// In en, this message translates to:
  /// **'Last updated on'**
  String get prices_stats_last_updated;

  /// Error message shown when price statistics fail to load
  ///
  /// In en, this message translates to:
  /// **'An error occurred while loading statistics.'**
  String get prices_stats_error;

  /// Message displayed when a question from the Robotoff is answered
  ///
  /// In en, this message translates to:
  /// **'Question answered!'**
  String get product_edit_robotoff_question_answered;

  /// Title of the image section of the Robotoff question
  ///
  /// In en, this message translates to:
  /// **'Proof'**
  String get product_edit_robotoff_proof;

  /// Title for the general preferences card
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get preferences_card_general;

  /// Title for the prices preferences title
  ///
  /// In en, this message translates to:
  /// **'Prices'**
  String get preferences_prices_title;

  /// Subtitle for the prices preferences title
  ///
  /// In en, this message translates to:
  /// **'Manage your prices preferences'**
  String get preferences_prices_subtitle;

  /// Title for the project preferences card
  ///
  /// In en, this message translates to:
  /// **'The Open Food Facts project'**
  String get preferences_card_project;

  /// Title for the contribution preferences tile
  ///
  /// In en, this message translates to:
  /// **'Contribute'**
  String get preferences_contribute_title;

  /// Title for my contributions preferences tile
  ///
  /// In en, this message translates to:
  /// **'My contributions'**
  String get preferences_my_contributions_title;

  /// Title for my stats preferences tile
  ///
  /// In en, this message translates to:
  /// **'My statistics'**
  String get preferences_my_stats_title;

  /// Subtitle for the contribution preferences tile
  ///
  /// In en, this message translates to:
  /// **'Translate, improve our tools…'**
  String get preferences_contribute_subtitle;

  /// Title for the contribution preferences tile
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get preferences_connect_title;

  /// Subtitle for the contribution preferences tile
  ///
  /// In en, this message translates to:
  /// **'Reach out, or Follow us on social media'**
  String get preferences_connect_subtitle;

  /// Title for the support preferences tile
  ///
  /// In en, this message translates to:
  /// **'Make a donation'**
  String get preferences_support_title;

  /// Subtitle for the support preferences tile
  ///
  /// In en, this message translates to:
  /// **'Help us inform millions of consumers around the world'**
  String get preferences_support_subtitle;

  /// Title for the help and support preferences card
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get preferences_card_help;

  /// Title for the faq preferences tile
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get preferences_faq_title;

  /// Subtitle for the faq preferences tile
  ///
  /// In en, this message translates to:
  /// **'Get answers to your questions'**
  String get preferences_faq_subtitle;

  /// Text to show when the user is logged out
  ///
  /// In en, this message translates to:
  /// **'Logged out'**
  String get logged_out;

  /// Message to show in the preferences app bar when the user is logged in
  ///
  /// In en, this message translates to:
  /// **'Thank you for being one of our members!'**
  String get preferences_app_bar_message;

  /// Preferences app bar products modified card
  ///
  /// In en, this message translates to:
  /// **'Products modified'**
  String get preferences_app_bar_products_modified;

  /// Preferences app bar prices added card
  ///
  /// In en, this message translates to:
  /// **'Prices added'**
  String get preferences_app_bar_prices_added;

  /// Preferences app bar see all stats button
  ///
  /// In en, this message translates to:
  /// **'See all stats'**
  String get preferences_app_bar_see_all_stats;

  /// External search preference tile title
  ///
  /// In en, this message translates to:
  /// **'Search {provider} for \"{keyword}\"'**
  String external_search_tile_title(String provider, String keyword);

  /// Preferences app bar search bar hint
  ///
  /// In en, this message translates to:
  /// **'Search for a setting (e.g. Nutri-Score)'**
  String get preferences_app_bar_search_hint;

  /// Preferences dev mode tile for showing emoji
  ///
  /// In en, this message translates to:
  /// **'Accessibility: Show emoji'**
  String get preferences_accessibility_show_emoji;

  /// Preferences dev mode tile for removing colors
  ///
  /// In en, this message translates to:
  /// **'Accessibility: Remove colours'**
  String get preferences_accessibility_remove_colors;

  /// Title for the app settings products card
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get preferences_app_settings_products;

  /// Title for the app settings products card
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get preferences_card_about;

  /// Title for the preferences legal information card
  ///
  /// In en, this message translates to:
  /// **'Legal information'**
  String get preferences_legal_information_title;

  /// Subtitle for the preferences legal information card
  ///
  /// In en, this message translates to:
  /// **'Terms of use, privacy policy, and more'**
  String get preferences_legal_information_subtitle;

  /// Title for the terms of use tile
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get preferences_terms_of_use;

  /// Title for the preferences legal mentions card
  ///
  /// In en, this message translates to:
  /// **'Legal mentions'**
  String get preferences_legal_mentions;

  /// This is the same text as the Discover banner on the website. Please keep the ** syntax to make the text bold.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts is a food products database **made by everyone, for everyone**.\nYou can use it to make better food choices, and as it is **open data**, anyone can **re-use it for any purpose**.'**
  String get preferences_legal_header;

  /// Title for the preferences privacy policy tile
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get preferences_privacy_policy;

  /// Title for the preferences licenses tile
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get preferences_licenses;

  /// Title for the preferences about app card
  ///
  /// In en, this message translates to:
  /// **'About the app'**
  String get preferences_about_app_title;

  /// Subtitle for the preferences about app card
  ///
  /// In en, this message translates to:
  /// **'Technical information, developer information, and more'**
  String get preferences_about_app_subtitle;

  /// Title for the preferences information card
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get preferences_card_information;

  /// Title for the preferences version number tile
  ///
  /// In en, this message translates to:
  /// **'Version number'**
  String get preferences_version_number_title;

  /// Title for the preferences scanner tile
  ///
  /// In en, this message translates to:
  /// **'Scanner'**
  String get preferences_scanner_title;

  /// Title for the preferences app store tile
  ///
  /// In en, this message translates to:
  /// **'App store'**
  String get preferences_app_store;

  /// Title for the preferences app system settings tile
  ///
  /// In en, this message translates to:
  /// **'System settings'**
  String get preferences_app_system_settings;

  /// Title for the preferences source code tile
  ///
  /// In en, this message translates to:
  /// **'Access the source code'**
  String get preferences_source_code;

  /// Subtitle for the preferences source code tile
  ///
  /// In en, this message translates to:
  /// **'And start making an impact for millions'**
  String get preferences_source_code_subtitle;

  /// Title for the preferences add prices contribution tile
  ///
  /// In en, this message translates to:
  /// **'Add prices'**
  String get preferences_add_prices;

  /// Title for the preferences complete products contribution tile
  ///
  /// In en, this message translates to:
  /// **'Complete products'**
  String get preferences_complete_products;

  /// Title for the preferences tips header
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get preferences_tips;

  /// Title for the tips discover nutriscore header
  ///
  /// In en, this message translates to:
  /// **'Discover the new Nutri-Score'**
  String get tips_discover_nutriscore;

  /// Subtitle for preferences tiles leading to the Open Food Facts website
  ///
  /// In en, this message translates to:
  /// **'On the Open Food Facts website'**
  String get preferences_on_off_website_subtitle;

  /// Title for the preferences manage account tile
  ///
  /// In en, this message translates to:
  /// **'Manage my account'**
  String get preferences_manage_account_title;

  /// Tooltip for a button that lets the user manage his account
  ///
  /// In en, this message translates to:
  /// **'Manage your account'**
  String get preferences_manage_account_tooltip;

  /// Title for the preferences change password tile
  ///
  /// In en, this message translates to:
  /// **'Change my password'**
  String get preferences_change_password_title;

  /// Title for the preferences danger zone tile
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get preferences_danger_zone;

  /// Subtitle for the preferences account deletion tile
  ///
  /// In en, this message translates to:
  /// **'All your contributions will be lost'**
  String get preferences_account_deletion_subtitle;

  /// Title of the contributions preferences tile
  ///
  /// In en, this message translates to:
  /// **'Contributions'**
  String get preferences_contributions_title;

  /// Title for the dev mode app settings card
  ///
  /// In en, this message translates to:
  /// **'App settings'**
  String get preferences_dev_mode_app_settings_title;

  /// Subtitle for the offline data tile in dev mode
  ///
  /// In en, this message translates to:
  /// **'Very experimental way to scan products offline'**
  String get preferences_dev_mode_offline_data_subtitle;

  /// Title for refreshing all products from server
  ///
  /// In en, this message translates to:
  /// **'Refresh all products from the server'**
  String get preferences_dev_mode_refresh_products_title;

  /// Subtitle warning for refreshing all products
  ///
  /// In en, this message translates to:
  /// **'Please avoid doing that unless absolutely necessary'**
  String get preferences_dev_mode_refresh_products_subtitle;

  /// Title for the demo mode card in dev mode
  ///
  /// In en, this message translates to:
  /// **'Demo mode'**
  String get preferences_dev_mode_demo_mode_title;

  /// Title for adding cards to scanner in demo mode
  ///
  /// In en, this message translates to:
  /// **'Add cards to scanner'**
  String get preferences_dev_mode_add_cards_title;

  /// Subtitle for adding cards to scanner in demo mode
  ///
  /// In en, this message translates to:
  /// **'Adds 3 sample products to the scanner'**
  String get preferences_dev_mode_add_cards_subtitle;

  /// Title for folksonomy host setting
  ///
  /// In en, this message translates to:
  /// **'Folksonomy host'**
  String get preferences_dev_mode_folksonomy_host_title;

  /// Subtitle for folksonomy host setting
  ///
  /// In en, this message translates to:
  /// **'Host: {host}'**
  String preferences_dev_mode_folksonomy_host_subtitle(String host);

  /// Title for accessibility experiments card
  ///
  /// In en, this message translates to:
  /// **'Accessibility experiments'**
  String get preferences_dev_mode_accessibility_experiments_title;

  /// Title for multi-products selection feature
  ///
  /// In en, this message translates to:
  /// **'Multi-products selection for prices'**
  String get preferences_dev_mode_multi_products_selection_title;

  /// Title for user ordered knowledge panels feature
  ///
  /// In en, this message translates to:
  /// **'User ordered knowledge panels'**
  String get preferences_dev_mode_user_ordered_kp_title;

  /// Title for temporary location search access
  ///
  /// In en, this message translates to:
  /// **'Temporary access to location search'**
  String get preferences_dev_mode_location_search_title;

  /// Title for side by side comparison feature
  ///
  /// In en, this message translates to:
  /// **'Side by side comparison for 2 or 3 products'**
  String get preferences_dev_mode_comparison_title;

  /// Title for product list import feature
  ///
  /// In en, this message translates to:
  /// **'Product list import'**
  String get preferences_dev_mode_product_list_import_title;

  /// Title for enabling the new home page feature
  ///
  /// In en, this message translates to:
  /// **'Enable new Home Page'**
  String get preferences_dev_mode_new_home_page_title;

  /// Title for scores and methodologies card in FAQ
  ///
  /// In en, this message translates to:
  /// **'Scores & methodologies'**
  String get preferences_faq_scores_methodologies_title;

  /// Subtitle for Nutri-Score in FAQ
  ///
  /// In en, this message translates to:
  /// **'Discover how the Nutri-Score is computed'**
  String get preferences_faq_nutriscore_subtitle;

  /// Subtitle for Nutri-Score V2 in FAQ
  ///
  /// In en, this message translates to:
  /// **'Discover the main changes to the methodology'**
  String get preferences_faq_nutriscore_v2_subtitle;

  /// Subtitle for Traffic Lights in FAQ
  ///
  /// In en, this message translates to:
  /// **'Discover the UK FSA methodology'**
  String get preferences_faq_traffic_lights_subtitle;

  /// Title for discover the project card in FAQ
  ///
  /// In en, this message translates to:
  /// **'Discover the project'**
  String get preferences_faq_discover_project_title;

  /// Title for discover Open Food Facts tile
  ///
  /// In en, this message translates to:
  /// **'Discover Open Food Facts'**
  String get preferences_faq_discover_off_title;

  /// Title for discover Open Beauty Facts tile
  ///
  /// In en, this message translates to:
  /// **'Discover Open Beauty Facts'**
  String get preferences_faq_discover_obf_title;

  /// Title for discover Open Pet Food Facts tile
  ///
  /// In en, this message translates to:
  /// **'Discover Open Pet Food Facts'**
  String get preferences_faq_discover_opff_title;

  /// Title for discover Open Prices tile
  ///
  /// In en, this message translates to:
  /// **'Discover Open Prices'**
  String get preferences_faq_discover_op_title;

  /// Title for discover Open Products Facts tile
  ///
  /// In en, this message translates to:
  /// **'Discover Open Products Facts'**
  String get preferences_faq_discover_opf_title;

  /// Title for FAQ tile
  ///
  /// In en, this message translates to:
  /// **'FAQ - Frequently Asked Questions'**
  String get preferences_faq_faq_title;

  /// Title for Open Food Facts NGO card
  ///
  /// In en, this message translates to:
  /// **'The Open Food Facts NGO'**
  String get preferences_faq_off_ngo_title;

  /// Title for information card in about app
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get preferences_about_information_title;

  /// Title for community updates card
  ///
  /// In en, this message translates to:
  /// **'Get community updates'**
  String get preferences_connect_community_updates_title;

  /// Subtitle for newsletter tile
  ///
  /// In en, this message translates to:
  /// **'Stay in the loop with app and community news'**
  String get preferences_connect_newsletter_subtitle;

  /// Title for community calendar tile
  ///
  /// In en, this message translates to:
  /// **'Subscribe to our community calendar'**
  String get preferences_connect_community_calendar_title;

  /// Subtitle for community calendar tile
  ///
  /// In en, this message translates to:
  /// **'Get involved by attending one of our virtual events'**
  String get preferences_connect_community_calendar_subtitle;

  /// Title for blog tile
  ///
  /// In en, this message translates to:
  /// **'The Open Food Facts blog'**
  String get preferences_connect_blog_title;

  /// Subtitle for blog tile
  ///
  /// In en, this message translates to:
  /// **'Get the latest news, as they happen'**
  String get preferences_connect_blog_subtitle;

  /// Title for community help card
  ///
  /// In en, this message translates to:
  /// **'Get help from the community'**
  String get preferences_connect_community_help_title;

  /// Title for improve app card
  ///
  /// In en, this message translates to:
  /// **'Help us improve the app'**
  String get preferences_connect_improve_app_title;

  /// Title for debug information tile
  ///
  /// In en, this message translates to:
  /// **'Send us debug information'**
  String get preferences_connect_debug_info_title;

  /// Subtitle for debug information tile
  ///
  /// In en, this message translates to:
  /// **'Send us an email with detailed debugging information'**
  String get preferences_connect_debug_info_subtitle;

  /// Title for feedback tile
  ///
  /// In en, this message translates to:
  /// **'Send us feedback about the app'**
  String get preferences_connect_feedback_title;

  /// Subtitle for feedback tile
  ///
  /// In en, this message translates to:
  /// **'Help shape the future of the app'**
  String get preferences_connect_feedback_subtitle;

  /// Title for survey tile
  ///
  /// In en, this message translates to:
  /// **'Take the app survey'**
  String get preferences_connect_survey_title;

  /// Subtitle for survey tile
  ///
  /// In en, this message translates to:
  /// **'Help us understand what we should build next'**
  String get preferences_connect_survey_subtitle;

  /// Title for professionals card
  ///
  /// In en, this message translates to:
  /// **'Professionals'**
  String get preferences_connect_professionals_title;

  /// Subtitle for professional contact tile
  ///
  /// In en, this message translates to:
  /// **'Totally free, ensures accurate data for 500 apps & millions of consumers. Self-service, compatible with your PIM or spreadsheets (XLSX)'**
  String get preferences_connect_pro_subtitle;

  /// Subtitle for professional email tile
  ///
  /// In en, this message translates to:
  /// **'Get in touch to get started'**
  String get preferences_connect_pro_email_subtitle;

  /// Title for press card
  ///
  /// In en, this message translates to:
  /// **'Press'**
  String get preferences_connect_press_title;

  /// Subtitle for press page tile
  ///
  /// In en, this message translates to:
  /// **'Get all the material you need for your report'**
  String get preferences_connect_press_page_subtitle;

  /// Subtitle for press email tile
  ///
  /// In en, this message translates to:
  /// **'Get in touch for press inquiries or to let us know about your report'**
  String get preferences_connect_press_email_subtitle;

  /// Title for active volunteer card
  ///
  /// In en, this message translates to:
  /// **'Become an active volunteer'**
  String get preferences_contribute_active_volunteer_title;

  /// Subtitle for skill pool tile
  ///
  /// In en, this message translates to:
  /// **'Development, Communication, Design… any kind of volunteering or expertise is welcomed!'**
  String get preferences_contribute_skill_pool_subtitle;

  /// Subtitle for how to contribute tile
  ///
  /// In en, this message translates to:
  /// **'Discover some of the many ways you can contribute'**
  String get preferences_contribute_how_to_subtitle;

  /// Title for mobile app development card
  ///
  /// In en, this message translates to:
  /// **'Mobile app development'**
  String get preferences_contribute_mobile_dev_title;

  /// Subtitle for software development tile
  ///
  /// In en, this message translates to:
  /// **'Learn how to contribute to software development'**
  String get preferences_contribute_sw_dev_subtitle;

  /// Subtitle for alpha enrollment tile
  ///
  /// In en, this message translates to:
  /// **'Daily unstable builds, brand new features'**
  String get preferences_contribute_alpha_subtitle;

  /// Title for local community card
  ///
  /// In en, this message translates to:
  /// **'Grow your local community'**
  String get preferences_contribute_local_community_title;

  /// Subtitle for translate tile
  ///
  /// In en, this message translates to:
  /// **'Help with software, contents, ingredient analysis translations'**
  String get preferences_contribute_translate_subtitle;

  /// Subtitle for share tile
  ///
  /// In en, this message translates to:
  /// **'We have prepared a little template to help you :-)'**
  String get preferences_contribute_share_subtitle;

  /// Subtitle for improve country tile
  ///
  /// In en, this message translates to:
  /// **'Simple steps to grow food transparency in your country'**
  String get preferences_contribute_country_subtitle;

  /// Title for data quality card
  ///
  /// In en, this message translates to:
  /// **'Data quality'**
  String get preferences_contribute_data_quality_title;

  /// Title for data quality team tile
  ///
  /// In en, this message translates to:
  /// **'Join the data quality team'**
  String get preferences_contribute_data_quality_team_title;

  /// Subtitle for data quality team tile
  ///
  /// In en, this message translates to:
  /// **'Join our effort to ensure the database is complete and accurate'**
  String get preferences_contribute_data_quality_team_subtitle;

  /// Title for new products added tile
  ///
  /// In en, this message translates to:
  /// **'Added products'**
  String get preferences_contributions_products_added_title;

  /// Subtitle for new products added subtile
  ///
  /// In en, this message translates to:
  /// **'New products I added to Open Food Facts'**
  String get preferences_contributions_new_products_subtitle;

  /// Title for products to be completed tile
  ///
  /// In en, this message translates to:
  /// **'Products I need to complete'**
  String get preferences_contributions_to_be_completed_title;

  /// Title for all incomplete products tile
  ///
  /// In en, this message translates to:
  /// **'All incomplete products'**
  String get preferences_contributions_all_incomplete_title;

  /// Title for a container linking to user prices
  ///
  /// In en, this message translates to:
  /// **'Prices'**
  String get preferences_my_contributions_prices_title;

  /// Title for opening prices stats
  ///
  /// In en, this message translates to:
  /// **'My prices'**
  String get preferences_my_contributions_my_prices_title;

  /// Subtitle for opening prices stats
  ///
  /// In en, this message translates to:
  /// **'My prices, my proofs…'**
  String get preferences_my_contributions_my_prices_subtitle;

  /// Subtitle for all incomplete products tile
  ///
  /// In en, this message translates to:
  /// **'Products you can help complete'**
  String get preferences_contributions_all_incomplete_subtitle;

  /// Subtitle for categorize products tile
  ///
  /// In en, this message translates to:
  /// **'Help compute the Nutri-Score & Green-Score in your country'**
  String get preferences_contributions_categorize_subtitle;

  /// Subtitle for user prices tile
  ///
  /// In en, this message translates to:
  /// **'Prices I contributed'**
  String get preferences_prices_user_prices_subtitle;

  /// Subtitle for proofs tile
  ///
  /// In en, this message translates to:
  /// **'Price tags and receipts'**
  String get preferences_prices_proofs_subtitle;

  /// Subtitle for add receipt tile
  ///
  /// In en, this message translates to:
  /// **'Take photos of your receipts and scan associated barcodes'**
  String get preferences_prices_add_receipt_subtitle;

  /// Subtitle for add price tags tile
  ///
  /// In en, this message translates to:
  /// **'Take photos of prices in a shop'**
  String get preferences_prices_add_price_tags_subtitle;

  /// Title for newest prices tile
  ///
  /// In en, this message translates to:
  /// **'Newest prices'**
  String get preferences_prices_newest_title;

  /// Subtitle for newest prices tile
  ///
  /// In en, this message translates to:
  /// **'Latest prices added by the Open Prices community'**
  String get preferences_prices_newest_subtitle;

  /// Title for top contributors tile
  ///
  /// In en, this message translates to:
  /// **'Contributors with the most prices'**
  String get preferences_prices_top_contributors_title;

  /// Title for price metrics tile
  ///
  /// In en, this message translates to:
  /// **'Open Prices metrics'**
  String get preferences_prices_metrics_title;

  /// Subtitle for price metrics tile
  ///
  /// In en, this message translates to:
  /// **'Follow the evolution of the project'**
  String get preferences_prices_metrics_subtitle;

  /// Title for ways to contribute card
  ///
  /// In en, this message translates to:
  /// **'Ways to contribute'**
  String get preferences_prices_ways_contribute_title;

  /// Subtitle for validation assistant tile
  ///
  /// In en, this message translates to:
  /// **'Confirm prices added by yourself or others, with the help of AI'**
  String get preferences_prices_validation_assistant_subtitle;

  /// Subtitle for multiple proof addition tile
  ///
  /// In en, this message translates to:
  /// **'Quickly add many receipts or photos of shelves from your camera roll'**
  String get preferences_prices_multiple_proof_subtitle;

  /// Title for monthly challenges tile
  ///
  /// In en, this message translates to:
  /// **'Monthly challenges'**
  String get preferences_prices_challenges_title;

  /// Subtitle for monthly challenges tile
  ///
  /// In en, this message translates to:
  /// **'Participate in monthly thematic quests to collect prices'**
  String get preferences_prices_challenges_subtitle;

  /// Title for loyalty data card
  ///
  /// In en, this message translates to:
  /// **'Reclaim your loyalty data'**
  String get preferences_prices_loyalty_data_title;

  /// Subtitle for GDPR tile
  ///
  /// In en, this message translates to:
  /// **'Learn how to request your data'**
  String get preferences_prices_gdpr_subtitle;

  /// Title for the customize app card on preferences page
  ///
  /// In en, this message translates to:
  /// **'Customize the app'**
  String get preferences_page_customize_app_title;

  /// Title for the contribute to project navigation tile
  ///
  /// In en, this message translates to:
  /// **'Contribute to the project'**
  String get preferences_page_contribute_project_title;

  /// Subtitle for the contribute to project navigation tile
  ///
  /// In en, this message translates to:
  /// **'Simple ways to help Open Food Facts'**
  String get preferences_page_contribute_project_subtitle;

  /// Subtitle for the FAQ navigation tile on preferences page
  ///
  /// In en, this message translates to:
  /// **'Score methodologies, help, and more about the project'**
  String get preferences_page_faq_subtitle;

  /// Tooltip for the button to accept the suggestion of the Robotoff question
  ///
  /// In en, this message translates to:
  /// **'Accept suggestion'**
  String get product_edit_robotoff_positive_button;

  /// Tooltip for the button to reject the suggestion of the Robotoff question
  ///
  /// In en, this message translates to:
  /// **'Reject suggestion'**
  String get product_edit_robotoff_negative_button;

  /// Button to show the proof related to a suggestion
  ///
  /// In en, this message translates to:
  /// **'Show proof'**
  String get product_edit_robotoff_show_proof;

  /// Button to open in fullscreen the proof
  ///
  /// In en, this message translates to:
  /// **'Expand proof'**
  String get product_edit_robotoff_expand_proof;

  /// Label of the raw data tab on the product page
  ///
  /// In en, this message translates to:
  /// **'Raw data'**
  String get product_page_tab_raw_data;

  /// Page indicator showing current page and total pages
  ///
  /// In en, this message translates to:
  /// **'Page {current} / {total}'**
  String page_indicator_with_total(int current, int total);

  /// Page indicator showing only current page when total is unknown
  ///
  /// In en, this message translates to:
  /// **'Page {current}'**
  String page_indicator(int current);

  /// Item count showing current number of items and total items
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} items'**
  String item_count_with_total(int count, int total);

  /// Item count showing current number of items and total items
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} items'**
  String item_count_with_total_string(String count, String total);

  /// Item count showing only current number of items when total is unknown
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String item_count(int count);

  /// Item count showing only current number of items when total is unknown
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String item_count_string(String count);

  /// Message shown when there are no price statistics available to display
  ///
  /// In en, this message translates to:
  /// **'No price statistics found.'**
  String get prices_no_result;

  /// Error message shown when additional items fail to load
  ///
  /// In en, this message translates to:
  /// **'Error loading more items'**
  String get prices_error_loading_more_items;

  /// Error message shown when unable to fetch proofs
  ///
  /// In en, this message translates to:
  /// **'Authentication failed, unable to fetch proofs'**
  String get prices_proof_error;

  /// Number of proofs
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} proofs'**
  String proofs_count_with_total(int count, int total);

  /// Number of proofs (when we don't know the total)
  ///
  /// In en, this message translates to:
  /// **'{count} proofs'**
  String proof_count(int count);

  /// Number of contributors
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} contributors'**
  String contributors_count_with_total(int count, int total);

  /// Number of contributors (when we don't know the total)
  ///
  /// In en, this message translates to:
  /// **'{count} contributors'**
  String contributors_count(int count);

  /// Number of locations
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} locations'**
  String prices_locations_count_with_total(int count, int total);

  /// Number of locations (when we don't know the total)
  ///
  /// In en, this message translates to:
  /// **'{count} locations'**
  String prices_locations_count(int count);

  /// Message to restart the app to apply changes, used in the preferences screen
  ///
  /// In en, this message translates to:
  /// **'Please restart the app to apply the changes.'**
  String get restart_to_apply_message;

  /// Title for the graphical interface preferences card in app settings
  ///
  /// In en, this message translates to:
  /// **'Graphical interface'**
  String get preferences_app_settings_graphical_interface_title;

  /// Title for the media preferences card in app settings
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get preferences_app_settings_media_title;

  /// Title for the development preferences card in about app section
  ///
  /// In en, this message translates to:
  /// **'Development'**
  String get preferences_about_app_development_title;

  /// Title for the Open Food Facts Labs navigation tile in preferences page
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts Labs'**
  String get preferences_page_open_food_facts_labs_title;

  /// Title for the account preferences root
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get preferences_root_account_title;

  /// Button label + pop up window title: Shows information about helping by translating
  ///
  /// In en, this message translates to:
  /// **'Bring Open Food Facts to your language'**
  String get preferences_contribute_translate_header;

  /// No description provided for @preferences_contribute_enroll_alpha.
  ///
  /// In en, this message translates to:
  /// **'Enroll in the alpha version of the app'**
  String get preferences_contribute_enroll_alpha;

  /// Title for the contributions and product data preferences card in dev mode
  ///
  /// In en, this message translates to:
  /// **'Contributions & Product data'**
  String get preferences_dev_mode_section_data;

  /// Title for switch toggle to show or hide folksonomy, product tags on product details page
  ///
  /// In en, this message translates to:
  /// **'Do not show Folksonomy'**
  String get preferences_dev_preferences_show_folksonomy_title;

  /// Title for the account preferences root
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get preferences_account_title;

  /// Tooltip to show the timestamp on which price was added
  ///
  /// In en, this message translates to:
  /// **'Added on {created}'**
  String prices_adding_timestamp_tooltip(String created);

  /// No description provided for @location_map_details_title.
  ///
  /// In en, this message translates to:
  /// **'Location details'**
  String get location_map_details_title;

  /// No description provided for @location_map_details_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get location_map_details_name;

  /// No description provided for @location_map_details_street.
  ///
  /// In en, this message translates to:
  /// **'Street'**
  String get location_map_details_street;

  /// No description provided for @location_map_details_city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get location_map_details_city;

  /// No description provided for @location_map_details_postcode.
  ///
  /// In en, this message translates to:
  /// **'Postcode'**
  String get location_map_details_postcode;

  /// No description provided for @location_map_details_country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get location_map_details_country;

  /// No description provided for @location_map_details_coordinates.
  ///
  /// In en, this message translates to:
  /// **'Coordinates'**
  String get location_map_details_coordinates;

  /// No description provided for @location_map_details_osm_id.
  ///
  /// In en, this message translates to:
  /// **'OSM ID'**
  String get location_map_details_osm_id;

  /// Button to go back to home from the scanner page
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get homepage_scanner_back_to_home_button;

  /// Tooltip for the button to toggle the camera on the scanner page
  ///
  /// In en, this message translates to:
  /// **'Toggle camera'**
  String get homepage_scanner_toggle_camera_tooltip;

  /// Tooltip for the button to open the barcode scanner from the homepage
  ///
  /// In en, this message translates to:
  /// **'Show the barcode scanner'**
  String get homepage_header_barcode_tooltip;

  /// Message visible above the camera.
  ///
  /// In en, this message translates to:
  /// **'Tap to scan a **barcode**\nand discover if it\'s **good for you**!'**
  String get homepage_scanner_overlay_message;

  /// Tooltip for the button to toggle the torch on the scanner page
  ///
  /// In en, this message translates to:
  /// **'Toggle torch'**
  String get homepage_scanner_toggle_torch_tooltip;

  /// Banner text shown on the scanner page to prompt user to start scanning a product
  ///
  /// In en, this message translates to:
  /// **'Scan a product by approaching its barcode'**
  String get homepage_scanner_banner_start_scanning;

  /// Banner text shown on the scanner page when an invalid barcode is detected
  ///
  /// In en, this message translates to:
  /// **'We have detected the following barcode: {barcode}, but it seems to be invalid.'**
  String homepage_scanner_banner_invalid_barcode(String barcode);

  /// Button to see all items in a horizontal list on the homepage
  ///
  /// In en, this message translates to:
  /// **'View more…'**
  String get homepage_horizontal_list_view_more_button;

  /// Title for the most scanned products horizontal list on the homepage
  ///
  /// In en, this message translates to:
  /// **'Most scanned products'**
  String get homepage_list_most_scanned_title;

  /// Title for the last scanned products horizontal list on the homepage
  ///
  /// In en, this message translates to:
  /// **'Last scanned products'**
  String get homepage_list_last_scanned_title;

  /// A percentage value (you may insert a space before the % sign if needed)
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String percent_value(String percent);

  /// Headline at the top of the donation page
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts is funded by the people who use it'**
  String get donation_page_headline;

  /// Title of the block listing what a donation pays for
  ///
  /// In en, this message translates to:
  /// **'Where it goes'**
  String get donation_where_it_goes_title;

  /// First thing a donation pays for
  ///
  /// In en, this message translates to:
  /// **'Servers and storage'**
  String get donation_where_it_goes_servers;

  /// Second thing a donation pays for
  ///
  /// In en, this message translates to:
  /// **'One full-time engineer'**
  String get donation_where_it_goes_engineer;

  /// Third thing a donation pays for
  ///
  /// In en, this message translates to:
  /// **'Services and tooling'**
  String get donation_where_it_goes_services;

  /// Title of the block listing the monthly donation amounts
  ///
  /// In en, this message translates to:
  /// **'Monthly, cancel any time'**
  String get donation_tiers_title;

  /// A monthly donation amount, already formatted with its currency - or, on the custom-amount field, just the currency symbol on its own
  ///
  /// In en, this message translates to:
  /// **'{amount} a month'**
  String donation_tier_amount_monthly(String amount);

  /// How many product scans a monthly donation covers, as an approximation
  ///
  /// In en, this message translates to:
  /// **'pays for {scans} scans'**
  String donation_tier_scans(String scans);

  /// Hint of the field where a donor types an amount of their own instead of picking one of the offered ones
  ///
  /// In en, this message translates to:
  /// **'Custom amount'**
  String get donation_custom_amount_hint;

  /// Error shown under the donation amount field when what the donor typed cannot be read as an amount
  ///
  /// In en, this message translates to:
  /// **'Enter an amount'**
  String get donation_custom_amount_error;

  /// Main button of the donation page, opens the donation form with the selected monthly amount
  ///
  /// In en, this message translates to:
  /// **'Support monthly'**
  String get donation_cta_monthly;

  /// Secondary link of the donation page, opens the donation form for a single gift
  ///
  /// In en, this message translates to:
  /// **'Give once instead'**
  String get donation_cta_one_off;

  /// Quiet link under the donation buttons; tapping it stops the app asking for a donation for a year
  ///
  /// In en, this message translates to:
  /// **'I already donated'**
  String get donation_already_donated;

  /// Confirmation shown after tapping 'I already donated'
  ///
  /// In en, this message translates to:
  /// **'Thank you! We won\'t ask again for a year.'**
  String get donation_already_donated_thanks;

  /// Headline of the donation reminder sheet, with the number of donors from the feed
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Join the {count} person keeping Open Food Facts free.} other{Join the {count} people keeping Open Food Facts free.}}'**
  String donation_reminder_title(int count);

  /// Headline of the donation reminder sheet when the feed carries no usable donor count
  ///
  /// In en, this message translates to:
  /// **'Join the people keeping Open Food Facts free.'**
  String get donation_reminder_title_generic;

  /// Body line of the donation reminder sheet
  ///
  /// In en, this message translates to:
  /// **'A non-profit, built by volunteers, with no ads and no investors. A small monthly gift keeps it free for everyone.'**
  String get donation_reminder_body;

  /// Quiet button on the donation reminder sheet that closes it without changing anything
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get donation_reminder_not_now;

  /// Primary button on the donation reminder sheet; amount is the selected tier, already formatted with its currency
  ///
  /// In en, this message translates to:
  /// **'Give {amount} a month'**
  String donation_reminder_cta(String amount);

  /// Second line of a tier chip on the donation reminder sheet: how many scans a month the amount above it covers
  ///
  /// In en, this message translates to:
  /// **'{scans} scans'**
  String donation_tier_scans_short(String scans);

  /// Tier chip on the donation reminder sheet: a monthly amount, already formatted with its currency. The part between ** is shown large; keep the ** around the amount.
  ///
  /// In en, this message translates to:
  /// **'**{amount}** /month'**
  String donation_tier_chip_amount(String amount);

  /// Campaign meter on the donation reminder sheet: how much has been raised out of the goal. Both values arrive already formatted with their currency. The part between ** is shown in bold; keep the ** around the raised amount.
  ///
  /// In en, this message translates to:
  /// **'**{raised}** of {goal}'**
  String donation_reminder_funding(String raised, String goal);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'aa',
    'af',
    'ak',
    'am',
    'ar',
    'as',
    'az',
    'be',
    'bg',
    'bm',
    'bn',
    'bo',
    'br',
    'bs',
    'ca',
    'ce',
    'co',
    'cs',
    'cv',
    'cy',
    'da',
    'de',
    'el',
    'en',
    'eo',
    'es',
    'et',
    'eu',
    'fa',
    'fi',
    'fo',
    'fr',
    'ga',
    'gd',
    'gl',
    'gu',
    'ha',
    'he',
    'hi',
    'hr',
    'ht',
    'hu',
    'hy',
    'id',
    'ii',
    'is',
    'it',
    'iu',
    'ja',
    'jv',
    'ka',
    'kk',
    'km',
    'kn',
    'ko',
    'ku',
    'kw',
    'ky',
    'la',
    'lb',
    'lo',
    'lt',
    'lv',
    'mg',
    'mi',
    'ml',
    'mn',
    'mr',
    'ms',
    'mt',
    'my',
    'nb',
    'ne',
    'nl',
    'nn',
    'no',
    'nr',
    'oc',
    'or',
    'pa',
    'pl',
    'pt',
    'qu',
    'rm',
    'ro',
    'ru',
    'sa',
    'sc',
    'sd',
    'sg',
    'si',
    'sk',
    'sl',
    'sn',
    'so',
    'sq',
    'sr',
    'ss',
    'st',
    'sv',
    'sw',
    'ta',
    'te',
    'tg',
    'th',
    'ti',
    'tl',
    'tn',
    'tr',
    'ts',
    'tt',
    'tw',
    'ty',
    'ug',
    'uk',
    'ur',
    'uz',
    've',
    'vi',
    'wa',
    'wo',
    'xh',
    'yi',
    'yo',
    'zh',
    'zu',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'CN':
            return AppLocalizationsZhCn();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'aa':
      return AppLocalizationsAa();
    case 'af':
      return AppLocalizationsAf();
    case 'ak':
      return AppLocalizationsAk();
    case 'am':
      return AppLocalizationsAm();
    case 'ar':
      return AppLocalizationsAr();
    case 'as':
      return AppLocalizationsAs();
    case 'az':
      return AppLocalizationsAz();
    case 'be':
      return AppLocalizationsBe();
    case 'bg':
      return AppLocalizationsBg();
    case 'bm':
      return AppLocalizationsBm();
    case 'bn':
      return AppLocalizationsBn();
    case 'bo':
      return AppLocalizationsBo();
    case 'br':
      return AppLocalizationsBr();
    case 'bs':
      return AppLocalizationsBs();
    case 'ca':
      return AppLocalizationsCa();
    case 'ce':
      return AppLocalizationsCe();
    case 'co':
      return AppLocalizationsCo();
    case 'cs':
      return AppLocalizationsCs();
    case 'cv':
      return AppLocalizationsCv();
    case 'cy':
      return AppLocalizationsCy();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'eo':
      return AppLocalizationsEo();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'eu':
      return AppLocalizationsEu();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fo':
      return AppLocalizationsFo();
    case 'fr':
      return AppLocalizationsFr();
    case 'ga':
      return AppLocalizationsGa();
    case 'gd':
      return AppLocalizationsGd();
    case 'gl':
      return AppLocalizationsGl();
    case 'gu':
      return AppLocalizationsGu();
    case 'ha':
      return AppLocalizationsHa();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'ht':
      return AppLocalizationsHt();
    case 'hu':
      return AppLocalizationsHu();
    case 'hy':
      return AppLocalizationsHy();
    case 'id':
      return AppLocalizationsId();
    case 'ii':
      return AppLocalizationsIi();
    case 'is':
      return AppLocalizationsIs();
    case 'it':
      return AppLocalizationsIt();
    case 'iu':
      return AppLocalizationsIu();
    case 'ja':
      return AppLocalizationsJa();
    case 'jv':
      return AppLocalizationsJv();
    case 'ka':
      return AppLocalizationsKa();
    case 'kk':
      return AppLocalizationsKk();
    case 'km':
      return AppLocalizationsKm();
    case 'kn':
      return AppLocalizationsKn();
    case 'ko':
      return AppLocalizationsKo();
    case 'ku':
      return AppLocalizationsKu();
    case 'kw':
      return AppLocalizationsKw();
    case 'ky':
      return AppLocalizationsKy();
    case 'la':
      return AppLocalizationsLa();
    case 'lb':
      return AppLocalizationsLb();
    case 'lo':
      return AppLocalizationsLo();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'mg':
      return AppLocalizationsMg();
    case 'mi':
      return AppLocalizationsMi();
    case 'ml':
      return AppLocalizationsMl();
    case 'mn':
      return AppLocalizationsMn();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'mt':
      return AppLocalizationsMt();
    case 'my':
      return AppLocalizationsMy();
    case 'nb':
      return AppLocalizationsNb();
    case 'ne':
      return AppLocalizationsNe();
    case 'nl':
      return AppLocalizationsNl();
    case 'nn':
      return AppLocalizationsNn();
    case 'no':
      return AppLocalizationsNo();
    case 'nr':
      return AppLocalizationsNr();
    case 'oc':
      return AppLocalizationsOc();
    case 'or':
      return AppLocalizationsOr();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'qu':
      return AppLocalizationsQu();
    case 'rm':
      return AppLocalizationsRm();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sa':
      return AppLocalizationsSa();
    case 'sc':
      return AppLocalizationsSc();
    case 'sd':
      return AppLocalizationsSd();
    case 'sg':
      return AppLocalizationsSg();
    case 'si':
      return AppLocalizationsSi();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sn':
      return AppLocalizationsSn();
    case 'so':
      return AppLocalizationsSo();
    case 'sq':
      return AppLocalizationsSq();
    case 'sr':
      return AppLocalizationsSr();
    case 'ss':
      return AppLocalizationsSs();
    case 'st':
      return AppLocalizationsSt();
    case 'sv':
      return AppLocalizationsSv();
    case 'sw':
      return AppLocalizationsSw();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'tg':
      return AppLocalizationsTg();
    case 'th':
      return AppLocalizationsTh();
    case 'ti':
      return AppLocalizationsTi();
    case 'tl':
      return AppLocalizationsTl();
    case 'tn':
      return AppLocalizationsTn();
    case 'tr':
      return AppLocalizationsTr();
    case 'ts':
      return AppLocalizationsTs();
    case 'tt':
      return AppLocalizationsTt();
    case 'tw':
      return AppLocalizationsTw();
    case 'ty':
      return AppLocalizationsTy();
    case 'ug':
      return AppLocalizationsUg();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'uz':
      return AppLocalizationsUz();
    case 've':
      return AppLocalizationsVe();
    case 'vi':
      return AppLocalizationsVi();
    case 'wa':
      return AppLocalizationsWa();
    case 'wo':
      return AppLocalizationsWo();
    case 'xh':
      return AppLocalizationsXh();
    case 'yi':
      return AppLocalizationsYi();
    case 'yo':
      return AppLocalizationsYo();
    case 'zh':
      return AppLocalizationsZh();
    case 'zu':
      return AppLocalizationsZu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
