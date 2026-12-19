import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_app/data_models/location_list_nominatim_supplier.dart';
import 'package:smooth_app/data_models/location_list_photon_supplier.dart';
import 'package:smooth_app/data_models/location_list_supplier.dart';

void main() {
  group('getBestInitialSupplier', () {
    test(
      'bare numeric queries use Nominatim OSM IDs with a Photon fallback',
      () {
        final LocationListSupplier supplier =
            LocationListSupplier.getBestInitialSupplier('123456');

        expect(supplier, isA<LocationListNominatimSupplier>());
        final LocationListNominatimSupplier nominatim =
            supplier as LocationListNominatimSupplier;
        expect(nominatim.queries, <String>['N123456', 'W123456', 'R123456']);
        expect(supplier.alternateSupplier, isA<LocationListPhotonSupplier>());
        expect(
          (supplier.alternateSupplier as LocationListPhotonSupplier).query,
          '123456',
        );
      },
    );

    test('prefixed numeric queries use Nominatim', () {
      final LocationListSupplier supplier =
          LocationListSupplier.getBestInitialSupplier('N123456');

      expect(supplier, isA<LocationListNominatimSupplier>());
      expect(
        (supplier as LocationListNominatimSupplier).queries,
        <String>['N123456'],
      );
      expect(supplier.alternateSupplier, isA<LocationListPhotonSupplier>());
    });

    test('postcodes use Nominatim with Photon fallback', () {
      final LocationListSupplier supplier =
          LocationListSupplier.getBestInitialSupplier('75001');

      expect(supplier, isA<LocationListNominatimSupplier>());
      expect(supplier.alternateSupplier, isA<LocationListPhotonSupplier>());
    });
  });
}
