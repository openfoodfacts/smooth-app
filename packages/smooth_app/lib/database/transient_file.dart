import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/data_models/product_image_data.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/helpers/product_cards_helper.dart';

/// Transient Files, for an immediate local access before actual upload.
class TransientFile {
  TransientFile(
    this.imageField,
    this.barcode,
    this.language, [
    this.uploadedDate,
  ]) : url = null;

  TransientFile.fromProductImageData(
    ProductImageData productImageData,
    this.barcode,
    this.language, [
    this.uploadedDate,
  ]) : imageField = productImageData.imageField,
       url = productImageData.imageUrl;

  factory TransientFile.fromProduct(
    Product product,
    ImageField imageField,
    OpenFoodFactsLanguage language,
  ) {
    final ProductImageData productImageData = getProductImageData(
      product,
      imageField,
      language,
    );

    return TransientFile.fromProductImageData(
      productImageData,
      product.barcode!,
      language,
      product
          .getRawImages()
          ?.firstWhereOrNull(
            (ProductImage productImage) =>
                productImage.imgid == productImageData.imageId,
          )
          ?.uploaded,
    );
  }

  final ImageField imageField;
  final String barcode;
  final OpenFoodFactsLanguage language;
  final String? url;
  final DateTime? uploadedDate;

  /// {File "key": file path} map.
  static final Map<String, String> _transientFiles = <String, String>{};

  /// {File "key": file path} map, for images that were successfully uploaded.
  ///
  /// The server image may not be available immediately after the upload.
  static final Map<String, String> _uploadedFiles = <String, String>{};

  /// Stores locally [file] as a transient image for [imageField] and [barcode].
  void putImage(LocalDatabase localDatabase, File file) {
    _transientFiles[_getImageKey()] = file.path;
    _uploadedFiles.remove(_getImageKey());
    localDatabase.notifyListeners();
  }

  /// Removes the current transient image for [imageField] and [barcode].
  void removeImage(LocalDatabase localDatabase) {
    _transientFiles.remove(_getImageKey());
    _uploadedFiles.remove(_getImageKey());
    localDatabase.notifyListeners();
  }

  /// Keeps a local copy of an uploaded image, as a fallback.
  ///
  /// To be used once the upload is done, when the transient image is removed.
  /// cf. [getUploadedImage].
  void putUploadedImage(LocalDatabase localDatabase, File file) {
    _uploadedFiles[_getImageKey()] = file.path;
    localDatabase.notifyListeners();
  }

  /// Returns the local copy of the image uploaded during this session, if any.
  ///
  /// It's only a fallback for the display, for when the server image is not
  /// available (yet). That's why it's not part of [getImageProvider] and
  /// [isImageAvailable]: this image is neither pending nor on the server, and
  /// for instance we cannot edit it.
  File? getUploadedImage() {
    final String? path = _uploadedFiles[_getImageKey()];
    return path == null ? null : File(path);
  }

  /// Returns the [File] stored locally.
  File? getImage() {
    final String? path = _transientFiles[_getImageKey()];
    if (path == null) {
      return null;
    }
    return File(path);
  }

  /// Returns the key of the transient image.
  String _getImageKey() =>
      '${_getImageKeyPrefix(imageField, barcode)}${language.code}';

  /// Returns the key prefix of the transient image (without language).
  static String _getImageKeyPrefix(
    ImageField imageField,
    String barcode,
  ) => '$barcode;$imageField;';

  /// Returns a way to display the image, either locally or from the server.
  ImageProvider? getImageProvider() {
    final File? file = getImage();
    if (file != null) {
      return FileImage(file);
    }
    if (url != null) {
      if (imageField == ImageField.FRONT) {
        return CachedNetworkImageProvider(url!);
      }
      return NetworkImage(url!);
    }

    return null;
  }

  /// Returns true if an image is available, locally or on the server.
  ///
  /// That's the same as [getImageProvider] `!= null`, without its possible
  /// side-effects.
  bool isImageAvailable() => getImage() != null || url != null;

  /// Returns true if the displayed image comes from the server.
  ///
  /// Typical use-case: for OCR methods.
  /// In those cases we don't provide an image parameter, we just ask the
  /// server: "Use the packaging image you have and run the OCR on it!"
  /// That means that it's important to know what we are displaying on the app:
  /// if it's a local image, when we run the OCR we run it on another image -
  /// the one stored on the server. Which makes no sense.
  bool isServerImage() => getImage() == null && url != null;

  /// Returns the languages that have currently transient images.
  static Iterable<OpenFoodFactsLanguage> getImageLanguages(
    ImageField imageField,
    String barcode,
  ) {
    final Set<OpenFoodFactsLanguage> result = <OpenFoodFactsLanguage>{};
    final String prefix = _getImageKeyPrefix(imageField, barcode);
    final int prefixLength = prefix.length;
    for (final String key in _transientFiles.keys) {
      if (key.length <= prefixLength) {
        continue;
      }
      if (!key.startsWith(prefix)) {
        continue;
      }
      final String lc = key.substring(prefixLength);
      final OpenFoodFactsLanguage language = LanguageHelper.fromJson(lc);
      if (language != OpenFoodFactsLanguage.UNDEFINED) {
        result.add(language);
      }
    }
    return result;
  }
}
