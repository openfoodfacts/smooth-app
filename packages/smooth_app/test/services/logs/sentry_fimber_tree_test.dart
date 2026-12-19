import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:smooth_app/services/logs/fimber/trees/sentry_fimber_tree.dart';
import 'package:smooth_app/services/logs/smooth_log_levels.dart';

void main() {
  test(
    'warning logs with offline exception record Sentry breadcrumb instead of captureException',
    () {
      final List<dynamic> capturedExceptions = <dynamic>[];
      final List<Breadcrumb> breadcrumbs = <Breadcrumb>[];

      final SentryFimberTree tree = SentryFimberTree(
        logLevels: LogLevels.allLogLevels,
        captureException:
            (dynamic throwable, {dynamic stackTrace, Hint? hint}) async {
              capturedExceptions.add(throwable);
              return const SentryId.empty();
            },
        addBreadcrumb: (Breadcrumb crumb, {Hint? hint}) async {
          breadcrumbs.add(crumb);
        },
      );

      tree.log(
        'W',
        'Refresh from server offline/rate-limit error',
        ex: const SocketException('Failed host lookup (errno = 7)'),
        tag: 'ProductRefresher',
      );

      expect(capturedExceptions, isEmpty);
      expect(breadcrumbs, hasLength(1));
      expect(breadcrumbs.single.level, SentryLevel.warning);
      expect(
        breadcrumbs.single.message,
        'Refresh from server offline/rate-limit error',
      );
      expect(
        breadcrumbs.single.data?['exception'],
        contains('Failed host lookup'),
      );
    },
  );

  test('error logs continue to call Sentry.captureException', () {
    final List<dynamic> capturedExceptions = <dynamic>[];
    final List<Breadcrumb> breadcrumbs = <Breadcrumb>[];

    final SentryFimberTree tree = SentryFimberTree(
      logLevels: LogLevels.allLogLevels,
      captureException:
          (dynamic throwable, {dynamic stackTrace, Hint? hint}) async {
            capturedExceptions.add(throwable);
            return const SentryId.empty();
          },
      addBreadcrumb: (Breadcrumb crumb, {Hint? hint}) async {
        breadcrumbs.add(crumb);
      },
    );

    const FormatException error = FormatException('Malformed payload');
    tree.log('E', 'Unexpected parse error', ex: error);

    expect(capturedExceptions, <dynamic>[error]);
    expect(breadcrumbs, isEmpty);
  });
}
