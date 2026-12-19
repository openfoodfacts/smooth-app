import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:openfoodfacts/openfoodfacts.dart';

/// Shared classifier for offline, DNS, timeout, and rate-limit errors.
class NetworkErrorHelper {
  const NetworkErrorHelper._();

  static const List<String> _offlineOrRateLimitPatterns = <String>[
    'network is unreachable',
    'failed host lookup',
    'socketexception',
    'clientexception',
    'timeoutexception',
    'connection timed out',
    'connection reset by peer',
    'connection closed before full header was received',
    'connection refused',
    'connection aborted',
    'software caused connection abort',
    'no address associated with hostname',
    'nodename nor servname provided',
    'temporary failure in name resolution',
    'errno = 7',
    'errno=7',
    'errno = 8',
    'errno=8',
    'too many requests',
  ];

  /// Returns `true` when [error] represents an expected offline, DNS,
  /// timeout, or HTTP 429 rate-limit failure.
  static bool isOfflineOrRateLimitError(Object error) {
    if (error is SocketException ||
        error is http.ClientException ||
        error is TimeoutException ||
        error is TooManyRequestsException) {
      return true;
    }
    return isOfflineOrRateLimitMessage(error.toString());
  }

  /// Returns `true` when [message] matches a known offline, DNS (`errno` 7/8),
  /// timeout, or rate-limit error string.
  static bool isOfflineOrRateLimitMessage(String message) {
    final String lower = message.toLowerCase();
    for (final String pattern in _offlineOrRateLimitPatterns) {
      if (lower.contains(pattern)) {
        return true;
      }
    }
    return false;
  }
}
