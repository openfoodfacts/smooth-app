import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/data_models/login_result.dart';
import 'package:smooth_app/helpers/network_error_helper.dart';

void main() {
  group('NetworkErrorHelper', () {
    test('classifies SocketException, ClientException, TimeoutException, and TooManyRequestsException', () {
      expect(
        NetworkErrorHelper.isOfflineOrRateLimitError(
          const SocketException('Failed host lookup: world.openfoodfacts.org'),
        ),
        isTrue,
      );
      expect(
        NetworkErrorHelper.isOfflineOrRateLimitError(
          http.ClientException(
            'ClientException with SocketException: Failed host lookup: world.openfoodfacts.org (OS Error: No address associated with hostname, errno = 7)',
          ),
        ),
        isTrue,
      );
      expect(
        NetworkErrorHelper.isOfflineOrRateLimitError(
          TimeoutException('Request timed out'),
        ),
        isTrue,
      );
      expect(
        NetworkErrorHelper.isOfflineOrRateLimitError(
          const TooManyRequestsException(),
        ),
        isTrue,
      );
    });

    test('classifies wrapped DNS errno 7 and errno 8 messages', () {
      expect(
        NetworkErrorHelper.isOfflineOrRateLimitError(
          Exception(
            'ClientException with SocketException: Failed host lookup (OS Error: No address associated with hostname, errno = 7)',
          ),
        ),
        isTrue,
      );
      expect(
        NetworkErrorHelper.isOfflineOrRateLimitError(
          Exception(
            'OSError: nodename nor servname provided, or not known (errno = 8)',
          ),
        ),
        isTrue,
      );
      expect(
        LoginResult.isNoNetworkException(
          'ClientException with SocketException: Failed host lookup: static.openfoodfacts.org (OS Error: No address associated with hostname, errno = 7)',
        ),
        isTrue,
      );
    });

    test('does not misclassify unrelated application errors', () {
      expect(
        NetworkErrorHelper.isOfflineOrRateLimitError(
          const FormatException('Unexpected character in JSON'),
        ),
        isFalse,
      );
      expect(
        NetworkErrorHelper.isOfflineOrRateLimitError(
          StateError('Invalid product state'),
        ),
        isFalse,
      );
      expect(
        LoginResult.isNoNetworkException('Invalid credentials'),
        isFalse,
      );
    });
  });
}
