import 'package:fimber/fimber.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:smooth_app/services/logs/fimber/trees/base_fimber_tree.dart';

typedef SentryCaptureExceptionCallback = Future<SentryId> Function(
  dynamic throwable, {
  dynamic stackTrace,
  Hint? hint,
});

typedef SentryAddBreadcrumbCallback = Future<void> Function(
  Breadcrumb crumb, {
  Hint? hint,
});

/// Custom Fimber [LogTree] that send logs to Sentry
class SentryFimberTree extends BaseFimberTree {
  SentryFimberTree({
    required super.logLevels,
    SentryCaptureExceptionCallback? captureException,
    SentryAddBreadcrumbCallback? addBreadcrumb,
  }) : _captureException = captureException ?? Sentry.captureException,
       _addBreadcrumb = addBreadcrumb ?? Sentry.addBreadcrumb;

  final SentryCaptureExceptionCallback _captureException;
  final SentryAddBreadcrumbCallback _addBreadcrumb;

  @override
  void log(
    String level,
    String message, {
    dynamic ex,
    StackTrace? stacktrace,
    String? tag,
  }) {
    final SentryLevel sentryLevel = _convertLevel(level);

    if (sentryLevel == SentryLevel.error || sentryLevel == SentryLevel.fatal) {
      _captureException(
        ex ?? message,
        stackTrace: stacktrace,
        hint: Hint.withMap(<String, Object>{
          'tag': tag ?? '-',
          'message': message,
        }),
      );
    } else {
      _addBreadcrumb(
        Breadcrumb(
          message: message,
          timestamp: DateTime.now(),
          level: sentryLevel,
          data: ex != null ? <String, dynamic>{'exception': '$ex'} : null,
        ),
        hint: tag != null ? Hint.withMap(<String, Object>{'tag': tag}) : null,
      );
    }
  }

  SentryLevel _convertLevel(String fimberLevel) {
    switch (fimberLevel) {
      case 'D':
        return SentryLevel.debug;
      case 'W':
        return SentryLevel.warning;
      case 'E':
        return SentryLevel.error;
      case 'V':
      case 'I':
      default:
        return SentryLevel.info;
    }
  }
}
