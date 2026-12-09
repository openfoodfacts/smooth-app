import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_app/helpers/analytics_helper.dart';
import 'package:smooth_app/pages/navigator/app_navigator.dart';
import 'package:url_launcher/url_launcher.dart';

class LaunchUrlHelper {
  const LaunchUrlHelper._();

  /// Paths of the website pages that have an in-app guide (cf. the redirects
  /// in [AppNavigator]).
  static const Set<String> _inAppGuidePaths = <String>{
    '/nova',
    '/green-score',
    '/nutriscore-v2',
  };

  /// Returns the path of the in-app guide for [url] (e.g. "/nova" for
  /// https://world.openfoodfacts.org/nova), or null if there's none.
  ///
  /// The URL is parsed, so the case of the scheme and host doesn't matter.
  static String? getInAppGuidePath(String url) {
    final Uri? uri = Uri.tryParse(url);
    if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) {
      return null;
    }
    // e.g. world.openfoodfacts.org, fr.pro.openfoodfacts.org or
    // world.openfoodfacts.net (staging)
    if (!uri.host.endsWith('.openfoodfacts.org') &&
        !uri.host.endsWith('.openfoodfacts.net')) {
      return null;
    }
    return _inAppGuidePaths.contains(uri.path) ? uri.path : null;
  }

  /// Returns true if [url] is a website page with an in-app guide.
  static bool isInAppGuideUrl(String url) => getInAppGuidePath(url) != null;

  /// Opens the in-app guide for [url], if any (cf. [getInAppGuidePath]).
  ///
  /// Returns false if [url] has no in-app guide.
  static bool openInAppGuide(BuildContext context, String url) {
    final String? path = getInAppGuidePath(url);
    if (path == null) {
      return false;
    }
    AnalyticsHelper.trackOutlink(url: url);
    // [AppNavigator] redirects the path to the guide.
    GoRouter.of(context).push(path);
    return true;
  }

  static Future<void> launchURLAndFollowDeepLinks(
    BuildContext context,
    String url,
  ) async {
    assert(url.isNotEmpty);

    if (url.startsWith(
      RegExp(
        r'http(s)?://[a-z\-]*.open(food|beauty|products|petfood)facts.(net|org)',
      ),
    )) {
      AnalyticsHelper.trackOutlink(url: url);
      GoRouter.of(context).push(url);
    } else {
      return launchURL(url);
    }
  }

  /// Launches the url in an external browser.
  static Future<void> launchURL(String url, {LaunchMode? mode}) async {
    AnalyticsHelper.trackOutlink(url: url);

    try {
      await launchUrl(
        Uri.parse(url),
        mode:
            mode ??
            (Platform.isAndroid
                ? LaunchMode.externalApplication
                : LaunchMode.platformDefault),
      );
    } catch (e) {
      throw 'Could not launch $url,Error: $e';
    }
  }

  /// Apple Pay and Google Pay disappear inside a webview, and a device with no
  /// Custom Tabs provider silently gets url_launcher's own bundled one. Fall
  /// back to a real browser instead, which keeps every payment method.
  static Future<void> launchURLInBrowserView(String url) async {
    final bool customTabs = await supportsLaunchMode(
      LaunchMode.inAppBrowserView,
    );

    return launchURL(
      url,
      mode: customTabs
          ? LaunchMode.inAppBrowserView
          : LaunchMode.externalApplication,
    );
  }

  /// Launches the URL in a WebView if it's an OFF link or an external browser.
  static Future<void> launchURLInWebViewOrBrowser(
    BuildContext context,
    String url, {
    LaunchMode? mode,
  }) async {
    if (url.startsWith(
      RegExp(
        r'http(s)?://[a-z\-]*.open(food|beauty|products|petfood)facts.(net|org)',
      ),
    )) {
      AppNavigator.of(context).push(AppRoutes.EXTERNAL_WEBVIEW(url));
    } else {
      return launchURL(url, mode: mode);
    }
  }
}
