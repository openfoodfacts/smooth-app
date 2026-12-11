final RegExp _aiPattern = RegExp(r'^\d{2,4}$');
final RegExp _numericBarcodeRegExp = RegExp(r'^\d{8,}$');
final RegExp _gs1BracketedRegExp = RegExp(r'^(\(\d{2,4}\)[^()]+)+$');
final RegExp _gs1GtinPrefixRegExp = RegExp(r'^01\d{14}');

/// Checks if a URL contains GS1 Application Identifiers
/// A reference list of AIs can be found at https://ref.gs1.org/ai/
bool _containsGs1ApplicationIdentifiers(String url) {
  // Accessing pathSegments or queryParameters can throw a FormatException
  // when the URL contains malformed percent-encoding (e.g. `%FF`).
  try {
    final Uri? uri = Uri.tryParse(url);
    if (uri == null) {
      return false;
    }

    // Check path segments for AI patterns (2-4 digits followed by value)
    final List<String> segments = uri.pathSegments;
    for (int i = 0; i < segments.length - 1; i++) {
      if (_aiPattern.hasMatch(segments[i]) && segments[i + 1].isNotEmpty) {
        return true;
      }
    }

    // Check query parameters for AI patterns
    for (final String key in uri.queryParameters.keys) {
      if (_aiPattern.hasMatch(key)) {
        return true;
      }
    }

    return false;
  } on FormatException {
    return false;
  }
}

/// Extension on String to check if it represents a barcode
///
/// GS1 support can be replaced with `gs1_barcode_parser`
/// if https://github.com/mobui/gs1_barcode_parser/pull/14 is merged.
extension BarcodeExtension on String {
  /// Checks if this string represents a barcode.
  ///
  /// Supports:
  /// - Traditional numeric barcodes (digits only, length >= 8)
  /// - GS1 barcodes with FNC1 character (\x1D or \x241D)
  /// - GS1 bracketed AI format like (01)04044782317112(17)270101
  /// - GS1 Digital Links (https:// URLs containing GS1 AIs like /01/)
  bool get isBarcode {
    final String query = trim();
    if (query.isEmpty) {
      return false;
    }

    // Traditional numeric barcode
    if (_numericBarcodeRegExp.hasMatch(query)) {
      return true;
    }

    // GS1 bracketed AI format like (01)04044782317112(17)270101
    if (_gs1BracketedRegExp.hasMatch(query)) {
      return true;
    }

    // GS1 barcode with FNC1
    if (query.contains('\x1D') || query.contains('\u241D')) {
      return true;
    }

    // GS1 Digital Link (URLs with GS1 AIs)
    if ((query.startsWith('http://') || query.startsWith('https://')) &&
        _containsGs1ApplicationIdentifiers(query)) {
      return true;
    }

    return false;
  }

  /// Whether this string contains a GS1 barcode that [isBarcode] does not
  /// recognize.
  ///
  /// The OFF server normalizes these payloads and extracts the GTIN, so
  /// scans of them resolve to products. Used by the scanner only.
  ///
  /// Covers:
  /// - Separator-less GS1 element strings: AI (01) + 14-digit GTIN,
  ///   then anything (e.g. `010404478231711210ABC123`)
  /// - GS1 Digital Links with a case-insensitive scheme
  ///   (e.g. `HTTPS://id.gs1.org/01/04044782317112`)
  bool get containsGs1Barcode {
    final String query = trim();
    if (query.isEmpty) {
      return false;
    }

    // Separator-less GS1 element string: AI (01) + GTIN-14.
    if (_gs1GtinPrefixRegExp.hasMatch(query)) {
      return true;
    }

    // GS1 Digital Link, scheme matched case-insensitively.
    final String lowerCaseQuery = query.toLowerCase();
    if ((lowerCaseQuery.startsWith('http://') ||
            lowerCaseQuery.startsWith('https://')) &&
        _containsGs1ApplicationIdentifiers(query)) {
      return true;
    }

    return false;
  }
}
