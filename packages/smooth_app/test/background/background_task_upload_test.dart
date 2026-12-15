import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:smooth_app/background/background_task_image.dart';
import 'package:smooth_app/database/transient_file.dart';

import '../tests_utils/local_database_mock.dart';
import '../tests_utils/path_provider_mock.dart';

/// Image upload task, with access to the methods to be tested.
class _TestTask extends BackgroundTaskImage {
  _TestTask(String path, {ImageField imageField = ImageField.FRONT})
    : super.fromJson(<String, dynamic>{
        'processName': 'IMAGE_UPLOAD',
        'uniqueId': 'id',
        'languageCode': 'fr',
        'user': '{}',
        'country': 'fr',
        'stamp': 'stamp',
        'barcode': '123',
        'productType': 'food',
        'imageField': imageField.offTag,
        'croppedPath': path,
        'imagePath': path,
      });

  Future<File?> copy() => copyUploadedImage();

  Future<bool> isCurrent() => isCurrentTransientImage();
}

// cf. https://github.com/openfoodfacts/smooth-app/issues/8182
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  PathProviderPlatform.instance = MockedPathProviderPlatform();

  final MockLocalDatabase localDatabase = MockLocalDatabase();
  final TransientFile transientFile = TransientFile(
    ImageField.FRONT,
    '123',
    OpenFoodFactsLanguage.FRENCH,
  );

  late Directory directory;
  late File photo;

  setUp(() {
    directory = Directory.systemTemp.createTempSync();
    photo = File('${directory.path}/photo.jpg')..writeAsStringSync('photo');
    transientFile.putImage(localDatabase, photo);
  });

  tearDown(() => directory.deleteSync(recursive: true));

  test('the copy remains when the photo is deleted after the upload', () async {
    final File? copy = await _TestTask(photo.path).copy();
    photo.deleteSync();
    expect(copy?.readAsStringSync(), 'photo');
    copy!.deleteSync();
  });

  test('no copy for the "other" photos, nor if the photo is missing', () async {
    expect(
      await _TestTask(photo.path, imageField: ImageField.OTHER).copy(),
      isNull,
    );
    expect(await _TestTask('${directory.path}/missing.jpg').copy(), isNull);
  });

  test('the photo may be unselected or replaced during the upload', () async {
    final _TestTask task = _TestTask(photo.path);
    expect(await task.isCurrent(), isTrue);

    transientFile.putImage(localDatabase, File('${directory.path}/new.jpg'));
    expect(await task.isCurrent(), isFalse);

    transientFile.removeImage(localDatabase);
    expect(await task.isCurrent(), isFalse);
  });
}
