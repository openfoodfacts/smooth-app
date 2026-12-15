import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/database/transient_file.dart';

import '../tests_utils/local_database_mock.dart';

// cf. https://github.com/openfoodfacts/smooth-app/issues/8182
void main() {
  final MockLocalDatabase localDatabase = MockLocalDatabase();

  TransientFile getFile(String barcode) =>
      TransientFile(ImageField.FRONT, barcode, OpenFoodFactsLanguage.FRENCH);

  group('TransientFile, uploaded image', () {
    test('is displayed when there is no server image yet', () {
      final TransientFile file = getFile('1');
      expect(file.getImageProvider(), isNull);
      expect(file.isImageAvailable(), isFalse);

      file.putUploadedImage(localDatabase, File('uploaded.jpg'));
      expect(file.getImageProvider(), FileImage(File('uploaded.jpg')));
      expect(file.isImageAvailable(), isTrue);
      // Not a pending image, and not a server image either.
      expect(file.getImage(), isNull);
      expect(file.isServerImage(), isFalse);
    });

    test('is replaced by a new local image', () {
      final TransientFile file = getFile('2')
        ..putUploadedImage(localDatabase, File('uploaded.jpg'))
        ..putImage(localDatabase, File('new.jpg'));
      expect(file.getImageProvider(), FileImage(File('new.jpg')));
      expect(file.getUploadedImage(), isNull);
    });

    test('is removed with the image (e.g. unselect)', () {
      final TransientFile file = getFile('3')
        ..putUploadedImage(localDatabase, File('uploaded.jpg'))
        ..removeImage(localDatabase);
      expect(file.getUploadedImage(), isNull);
      expect(file.getImageProvider(), isNull);
    });
  });
}
