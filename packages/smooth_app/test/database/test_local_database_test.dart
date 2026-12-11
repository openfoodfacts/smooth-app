import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_app/database/local_database.dart';

import '../tests_utils/test_local_database.dart';

void main() {
  group('TestLocalDatabase.create failure handling', () {
    test('a failure after the hive adapters are registered does not break the '
        'next fixture', () async {
      // Fails once everything is initialized: the sqlite database is open,
      // the hive adapters are registered and the hive boxes are open.
      await expectLater(
        TestLocalDatabase.create(
          initializer: () async {
            await LocalDatabase.getLocalDatabase();
            throw StateError('initialization failed');
          },
        ),
        throwsA(
          isA<StateError>().having(
            (StateError error) => error.message,
            'message',
            'initialization failed',
          ),
        ),
      );

      // Would throw "There is already a TypeAdapter for typeId ..." if the
      // adapters were still registered.
      final TestLocalDatabase testDatabase = await TestLocalDatabase.create();
      addTearDown(testDatabase.dispose);

      await testDatabase.localDatabase.daoIntPut('some_key', 42);
      expect(testDatabase.localDatabase.daoIntGet('some_key'), 42);
    });
  });
}
