import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:smooth_app/background/background_task_crop.dart';
import 'package:smooth_app/background/background_task_image.dart';
import 'package:smooth_app/data_models/up_to_date_product_provider.dart';
import 'package:smooth_app/database/transient_file.dart';

import '../tests_utils/local_database_mock.dart';
import '../tests_utils/path_provider_mock.dart';

Map<String, dynamic> _getJson(
  String path, {
  ImageField imageField = ImageField.FRONT,
}) => <String, dynamic>{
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
};

/// Image upload task, with access to the methods to be tested.
class _TestTask extends BackgroundTaskImage {
  _TestTask(String path, {ImageField imageField = ImageField.FRONT})
    : super.fromJson(_getJson(path, imageField: imageField));

  Future<File?> copy() => copyUploadedImage();

  bool isCurrent() => isCurrentTransientImage();
}

class _MockUpToDate extends Mock implements UpToDateProductProvider {}

class _TestDatabase extends MockLocalDatabase {
  @override
  final UpToDateProductProvider upToDate = _MockUpToDate();
}

// cf. https://github.com/openfoodfacts/smooth-app/issues/8182
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  PathProviderPlatform.instance = MockedPathProviderPlatform();

  final _TestDatabase localDatabase = _TestDatabase();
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

  test('the photo is removed at the end of its task', () async {
    await _TestTask(photo.path).postExecute(localDatabase, false);
    expect(transientFile.getImage(), isNull);
  });

  test('a photo selected during the upload remains', () async {
    final File newPhoto = File('${directory.path}/new.jpg')
      ..writeAsStringSync('new');
    transientFile.putImage(localDatabase, newPhoto);

    await _TestTask(photo.path).postExecute(localDatabase, false);
    expect(transientFile.getImage()?.path, newPhoto.path);
    expect(newPhoto.existsSync(), isTrue);
  });

  test('a photo selected during a crop remains', () async {
    final BackgroundTaskCrop task = BackgroundTaskCrop.fromJson(
      <String, dynamic>{..._getJson(photo.path), 'imageId': 1},
    );
    final File newPhoto = File('${directory.path}/new.jpg')
      ..writeAsStringSync('new');
    transientFile.putImage(localDatabase, newPhoto);

    await task.postExecute(localDatabase, false);
    expect(transientFile.getImage()?.path, newPhoto.path);
  });

  test('a photo unselected during the upload does not come back', () {
    final _TestTask task = _TestTask(photo.path);
    expect(task.isCurrent(), isTrue);
    transientFile.removeImage(localDatabase);
    expect(task.isCurrent(), isFalse);
  });
}
