import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:smooth_app/cards/category_cards/asset_cache_helper.dart';
import 'package:smooth_app/cards/category_cards/svg_async_asset.dart';
import 'package:smooth_app/cards/category_cards/svg_cache.dart';
import 'package:smooth_app/helpers/app_helper.dart';
import 'package:smooth_app/helpers/network_error_helper.dart';
import 'package:smooth_app/services/smooth_services.dart';

/// Widget with async load of SVG network file.
///
/// We could use SvgPicture.network, but it sends tons of errors if there in no
/// internet connection. That's why we download the data ourselves.
/// We do need the [key] for cases like "We updated the categories and then the
/// ecoscore changed, as an impact". Without a key, flutter may not refresh the
/// ecoscore svg widget when the URL changes.
/// cf. https://api.flutter.dev/flutter/foundation/Key-class.html
class SvgSafeNetwork extends StatefulWidget {
  const SvgSafeNetwork(
    this.helper, {
    required super.key,
    this.loadingBuilder,
    this.errorBuilder,
  });

  final AssetCacheHelper helper;
  final WidgetBuilder? loadingBuilder;
  final WidgetErrorBuilder? errorBuilder;

  /// Maximum age for disk-cached SVG files.
  static const Duration diskCacheMaxAge = Duration(days: 30);

  /// Maximum number of SVG files kept in the disk cache directory.
  static const int diskCacheMaxFiles = 200;

  /// Timeout for downloading an SVG from the network.
  static const Duration networkTimeout = Duration(seconds: 15);

  @visibleForTesting
  static http.Client? httpClientOverride;

  @visibleForTesting
  static Future<Directory> Function()? cacheDirectoryOverride;

  @visibleForTesting
  static AssetBundle? assetBundleOverride;

  @visibleForTesting
  static void clearMemoryCacheForTesting() {
    _networkCache.clear();
  }

  @override
  State<SvgSafeNetwork> createState() => _SvgSafeNetworkState();
}

class _SvgSafeNetworkState extends State<SvgSafeNetwork> {
  late final Future<String> _loading = _load();

  String get _url => widget.helper.url;

  /// Computes a deterministic, filesystem-safe cache filename for [url]
  /// using 64-bit FNV-1a hashing without requiring extra dependencies.
  static String _cacheFileName(String url) {
    int hash1 = 0x811c9dc5;
    int hash2 = 0x9e3779b9;
    for (int i = 0; i < url.length; i++) {
      final int codeUnit = url.codeUnitAt(i);
      hash1 ^= codeUnit;
      hash1 = (hash1 * 0x01000193) & 0xFFFFFFFF;
      hash2 ^= codeUnit;
      hash2 = (hash2 * 0x85ebca6b) & 0xFFFFFFFF;
    }
    return 'svg_${hash1.toRadixString(16).padLeft(8, '0')}_${hash2.toRadixString(16).padLeft(8, '0')}.svg';
  }

  Future<Directory?> _getDiskCacheDir() async {
    try {
      final Directory baseDir = SvgSafeNetwork.cacheDirectoryOverride != null
          ? await SvgSafeNetwork.cacheDirectoryOverride!()
          : await getTemporaryDirectory();
      final Directory cacheDir = Directory(
        path.join(baseDir.path, 'svg_cache'),
      );
      if (!cacheDir.existsSync()) {
        cacheDir.createSync(recursive: true);
      }
      return cacheDir;
    } catch (_) {
      return null;
    }
  }

  Future<String?> _readFromDiskCache(String url) async {
    try {
      final Directory? cacheDir = await _getDiskCacheDir();
      if (cacheDir == null) {
        return null;
      }
      final File file = File(path.join(cacheDir.path, _cacheFileName(url)));
      if (!file.existsSync()) {
        return null;
      }
      final FileStat stat = file.statSync();
      if (DateTime.now().difference(stat.modified) >
          SvgSafeNetwork.diskCacheMaxAge) {
        unawaited(file.delete().catchError((_) => file));
        return null;
      }
      final String content = file.readAsStringSync();
      if (content.isEmpty) {
        return null;
      }
      return content;
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeToDiskCache(String url, String content) async {
    try {
      final Directory? cacheDir = await _getDiskCacheDir();
      if (cacheDir == null) {
        return;
      }
      final File file = File(path.join(cacheDir.path, _cacheFileName(url)));
      await file.writeAsString(content, flush: true);
      await _pruneDiskCache(cacheDir);
    } catch (_) {
      // Disk cache write failures are non-fatal.
    }
  }

  Future<void> _pruneDiskCache(Directory cacheDir) async {
    try {
      final List<File> files = cacheDir.listSync().whereType<File>().toList(
        growable: true,
      );
      final DateTime now = DateTime.now();
      final List<(File, DateTime)> validEntries = <(File, DateTime)>[];
      for (final File file in files) {
        final FileStat stat = file.statSync();
        if (now.difference(stat.modified) > SvgSafeNetwork.diskCacheMaxAge) {
          await file.delete().catchError((_) => file);
        } else {
          validEntries.add((file, stat.modified));
        }
      }
      if (validEntries.length > SvgSafeNetwork.diskCacheMaxFiles) {
        validEntries.sort(
          ((File, DateTime) a, (File, DateTime) b) => a.$2.compareTo(b.$2),
        );
        final int removeCount =
            validEntries.length - SvgSafeNetwork.diskCacheMaxFiles;
        for (int i = 0; i < removeCount; i++) {
          await validEntries[i].$1.delete().catchError(
            (_) => validEntries[i].$1,
          );
        }
      }
    } catch (_) {
      // Ignore pruning failures.
    }
  }

  Future<String?> _loadBundledAsset() async {
    final AssetBundle bundle = SvgSafeNetwork.assetBundleOverride ?? rootBundle;
    for (final String cachedFilename in widget.helper.cachedFilenames) {
      try {
        return await bundle.loadString(AppHelper.getAssetPath(cachedFilename));
      } catch (_) {
        // Try next bundled candidate.
      }
    }
    return null;
  }

  Future<http.Response> _httpGet(Uri uri) {
    final http.Client? client = SvgSafeNetwork.httpClientOverride;
    final Future<http.Response> future = client != null
        ? client.get(uri)
        : http.get(uri);
    return future.timeout(SvgSafeNetwork.networkTimeout);
  }

  // TODO(monsieurtanuki): Change /dist/ url to be the first try when the majority of products have been updated
  /// Loads the SVG file from memory cache, bundled assets, disk cache,
  /// or network (primary URL or alternate /dist/ URL).
  ///
  /// In Autumn 2023, the web image folders were moved to a /dist/ subfolder.
  /// Before:
  /// https://static.openfoodfacts.org/images/attributes/nova-group-3.svg
  /// After:
  /// https://static.openfoodfacts.org/images/attributes/dist/nova-group-3.svg
  /// Products that haven't been refreshed still reference the previous web
  /// folder. If we cannot find the URL, we try with the alternate /dist/ URL.
  Future<String> _load() async {
    const int statusOk = 200;
    const int statusNotFound = 404;

    final String? alternateUrl = _getAlternateUrl();

    // 1. In-memory cache
    String? cached = _networkCache[_url];
    if (cached != null) {
      return cached;
    }
    if (alternateUrl != null) {
      cached = _networkCache[alternateUrl];
      if (cached != null) {
        return cached;
      }
    }

    // 2. Bundled app assets (avoids network requests completely when bundled)
    final String? bundled = await _loadBundledAsset();
    if (bundled != null) {
      _networkCache[_url] = bundled;
      return bundled;
    }

    // 3. Persistent disk cache (survives app cold starts)
    cached = await _readFromDiskCache(_url);
    if (cached != null) {
      _networkCache[_url] = cached;
      return cached;
    }
    if (alternateUrl != null) {
      cached = await _readFromDiskCache(alternateUrl);
      if (cached != null) {
        _networkCache[alternateUrl] = cached;
        return cached;
      }
    }

    // 4. Network download with fallback to /dist/ alternate URL
    final http.Response response1 = await _httpGet(Uri.parse(_url));
    if (response1.statusCode == statusOk) {
      _networkCache[_url] = cached = response1.body;
      unawaited(_writeToDiskCache(_url, cached));
      return cached;
    }
    if (response1.statusCode == statusNotFound) {
      if (alternateUrl != null) {
        final http.Response response2 = await _httpGet(Uri.parse(alternateUrl));
        if (response2.statusCode == statusOk) {
          _networkCache[alternateUrl] = cached = response2.body;
          unawaited(_writeToDiskCache(alternateUrl, cached));
          return cached;
        }
        throw Exception(
          'Failed to load SVG: $_url ${response1.statusCode} $alternateUrl ${response2.statusCode}',
        );
      }
    }

    throw Exception('Failed to load SVG: $_url ${response1.statusCode}');
  }

  /// Returns the alternate /dist/ url or null if irrelevant.
  String? _getAlternateUrl() {
    const String lastPathSegment = '/dist/';
    if (_url.contains(lastPathSegment)) {
      return null;
    }
    final int lastSlashPos = _url.lastIndexOf('/');
    if (lastSlashPos == -1 ||
        lastSlashPos == 0 ||
        lastSlashPos == _url.length - 1) {
      // very unlikely
      return null;
    }
    return '${_url.substring(0, lastSlashPos)}'
        '$lastPathSegment'
        '${_url.substring(lastSlashPos + 1)}';
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<String>(
    future: _loading,
    builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
      if (snapshot.connectionState == ConnectionState.done) {
        if (snapshot.data != null) {
          return SvgPicture.string(
            snapshot.data!,
            width: widget.helper.width,
            height: widget.helper.height,
            colorFilter: widget.helper.color == null
                ? null
                : ui.ColorFilter.mode(widget.helper.color!, ui.BlendMode.srcIn),
            fit: BoxFit.contain,
            semanticsLabel:
                widget.helper.semanticsLabel ??
                SvgCache.getSemanticsLabel(context, _url),
            placeholderBuilder: (BuildContext context) => SvgAsyncAsset(
              widget.helper,
              loadingBuilder: widget.loadingBuilder,
              errorBuilder: widget.errorBuilder,
            ),
          );
        }
      }
      if (snapshot.error != null) {
        if (NetworkErrorHelper.isOfflineOrRateLimitError(snapshot.error!)) {
          Logs.w('Could not download "$_url"', ex: snapshot.error);
        } else {
          Logs.e('Could really not download "$_url"', ex: snapshot.error);
        }
      }
      return SvgAsyncAsset(widget.helper);
    },
  );
}

/// Network cache, with url as key and SVG data as value.
Map<String, String> _networkCache = <String, String>{};

typedef WidgetErrorBuilder = Widget Function(
  BuildContext context,
  dynamic exception,
);
