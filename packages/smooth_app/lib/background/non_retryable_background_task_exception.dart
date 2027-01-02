/// Exception thrown by a background task when the failure is permanent and
/// retrying the task will not succeed (for example, an invalid barcode).
class NonRetryableBackgroundTaskException implements Exception {
  const NonRetryableBackgroundTaskException(this.message);

  final String message;

  @override
  String toString() => 'NonRetryableBackgroundTaskException: $message';
}
