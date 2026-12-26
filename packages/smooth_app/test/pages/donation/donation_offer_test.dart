import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_app/data_models/news_feed/newsfeed_model.dart';
import 'package:smooth_app/pages/donation/donation_offer.dart';
import 'package:smooth_app/pages/navigator/app_navigator.dart';

AppNewsItem _newsItem({
  String? currency,
  List<num>? donationAmounts,
  Map<String, List<int>>? donationOffers,
  num? donationScansPerUnit,
  List<String>? donationWhereItGoes,
  num? donationReminderEvery,
  num? donationAbNewPercent,
  num? donationStripHideDays,
  num? count,
}) => AppNewsItem(
  id: 'donation_campaign_2026',
  title: 'title',
  message: 'message',
  url: 'https://world.openfoodfacts.org/',
  currency: currency,
  donationAmounts: donationAmounts,
  donationOffers: donationOffers,
  donationScansPerUnit: donationScansPerUnit,
  donationWhereItGoes: donationWhereItGoes,
  donationReminderEvery: donationReminderEvery,
  donationAbNewPercent: donationAbNewPercent,
  donationStripHideDays: donationStripHideDays,
  count: count,
);

const String _campaign =
    'https://donorbox.org/embed/help-open-food-facts-stay-afloat';
const String _utm =
    '&utm_source=off&utm_medium=smooth-app&utm_campaign=donation-2026';

void main() {
  group('DonationOffer.fromNews', () {
    test('falls back to the shipped offer when there is no news item', () {
      final DonationOffer offer = DonationOffer.fromNews(null);

      expect(offer.currency, 'EUR');
      expect(offer.amounts, <int>[3, 5, 10]);
      expect(offer.scansPerUnit, 270);
      expect(offer.whereItGoes, isEmpty);
      expect(offer.defaultAmount, 5);
      expect(offer.reminderEvery, 10);
      expect(offer.donorCount, isNull);
    });

    test('falls back field by field when the feed carries none of it', () {
      final DonationOffer offer = DonationOffer.fromNews(_newsItem());

      expect(offer.currency, 'EUR');
      expect(offer.amounts, <int>[3, 5, 10]);
      expect(offer.scansPerUnit, 270);
      expect(offer.whereItGoes, isEmpty);
      expect(offer.reminderEvery, 10);
      expect(offer.donorCount, isNull);
    });

    test('takes what the feed declares', () {
      final DonationOffer offer = DonationOffer.fromNews(
        _newsItem(
          currency: 'USD',
          donationAmounts: <int>[5, 10, 25, 50],
          donationScansPerUnit: 200,
          donationWhereItGoes: <String>['Servers', 'One engineer'],
        ),
      );

      expect(offer.currency, 'USD');
      expect(offer.amounts, <int>[5, 10, 25, 50]);
      expect(offer.scansPerUnit, 200);
      expect(offer.whereItGoes, <String>['Servers', 'One engineer']);
      expect(offer.defaultAmount, 25);
    });

    test('refuses a currency that is not a three letter code', () {
      expect(
        DonationOffer.fromNews(_newsItem(currency: 'EURO')).currency,
        'EUR',
      );
      expect(DonationOffer.fromNews(_newsItem(currency: '')).currency, 'EUR');
    });

    test('refuses amounts that are not all positive', () {
      expect(
        DonationOffer.fromNews(
          _newsItem(donationAmounts: <int>[3, 0, 10]),
        ).amounts,
        <int>[3, 5, 10],
      );
      expect(
        DonationOffer.fromNews(_newsItem(donationAmounts: <int>[])).amounts,
        <int>[3, 5, 10],
      );
    });

    test('refuses a scan anchor that is not positive', () {
      expect(
        DonationOffer.fromNews(_newsItem(donationScansPerUnit: 0)).scansPerUnit,
        270,
      );
    });

    test('sorts and deduplicates the ladder', () {
      expect(
        DonationOffer.fromNews(
          _newsItem(donationAmounts: <int>[10, 3, 5, 10]),
        ).amounts,
        <int>[3, 5, 10],
      );
    });

    test('takes a whole-number amount written as a decimal', () {
      final DonationOffer offer = DonationOffer.fromNews(
        _newsItem(
          donationAmounts: <num>[3.0, 5.0],
          donationScansPerUnit: 270.0,
        ),
      );

      expect(offer.amounts, <int>[3, 5]);
      expect(offer.scansPerUnit, 270);
    });

    test('refuses values that are not finite', () {
      expect(
        DonationOffer.fromNews(
          _newsItem(donationAmounts: <num>[3, double.infinity]),
        ).amounts,
        <int>[3, 5, 10],
      );
      expect(
        DonationOffer.fromNews(
          _newsItem(donationScansPerUnit: double.nan),
        ).scansPerUnit,
        270,
      );
    });

    test('falls back to EUR when feed has no matching local offer', () {
      final DonationOffer jpyOffer = DonationOffer.fromNews(
        null,
        userCurrencyCode: 'JPY',
      );
      expect(jpyOffer.currency, 'EUR');
      expect(jpyOffer.amounts, <int>[3, 5, 10]);
      expect(jpyOffer.scansPerUnit, 270);
      expect(jpyOffer.defaultAmount, 5);

      final DonationOffer usdOffer = DonationOffer.fromNews(
        null,
        userCurrencyCode: 'usd',
      );
      expect(usdOffer.currency, 'EUR');
      expect(usdOffer.amounts, <int>[3, 5, 10]);
      expect(usdOffer.scansPerUnit, 270);
    });

    test(
      'prefers feed donation_offers for user currency if anchor matches',
      () {
        final DonationOffer offer = DonationOffer.fromNews(
          _newsItem(
            currency: 'JPY',
            donationScansPerUnit: 2,
            donationOffers: <String, List<int>>{
              'JPY': <int>[600, 1200, 2400],
            },
          ),
          userCurrencyCode: 'JPY',
        );
        expect(offer.currency, 'JPY');
        expect(offer.amounts, <int>[600, 1200, 2400]);
        expect(offer.scansPerUnit, 2);
      },
    );

    test(
      'selects feed donation_offers ladder when userCurrencyCode is null',
      () {
        final DonationOffer offer = DonationOffer.fromNews(
          _newsItem(
            currency: 'JPY',
            donationScansPerUnit: 2,
            donationOffers: <String, List<int>>{
              'JPY': <int>[600, 1200, 2400],
            },
          ),
        );
        expect(offer.currency, 'JPY');
        expect(offer.amounts, <int>[600, 1200, 2400]);
        expect(offer.scansPerUnit, 2);
      },
    );

    test(
      'uses feed scan anchor only when feed currency matches user currency',
      () {
        // Feed is EUR with 270 scans/unit, user is JPY: should fall back to EUR
        final DonationOffer mismatchedOffer = DonationOffer.fromNews(
          _newsItem(
            currency: 'EUR',
            donationScansPerUnit: 270,
            donationOffers: <String, List<int>>{
              'JPY': <int>[600, 1200, 2400],
            },
          ),
          userCurrencyCode: 'JPY',
        );
        expect(mismatchedOffer.currency, 'EUR');
        expect(mismatchedOffer.scansPerUnit, 270);

        // Feed is JPY with 5 scans/unit, user is JPY: should use feed scansPerUnit (5)
        final DonationOffer matchedOffer = DonationOffer.fromNews(
          _newsItem(
            currency: 'JPY',
            donationScansPerUnit: 5,
            donationOffers: <String, List<int>>{
              'JPY': <int>[700, 1400, 2800],
            },
          ),
          userCurrencyCode: 'JPY',
        );
        expect(matchedOffer.currency, 'JPY');
        expect(matchedOffer.scansPerUnit, 5);
      },
    );

    test(
      'handles custom offers for unsupported currencies with and without matching feed anchor',
      () {
        // Custom offer for KRW (not in profiles) with matching KRW feed and anchor: uses KRW
        final DonationOffer matchedKrw = DonationOffer.fromNews(
          _newsItem(
            currency: 'KRW',
            donationOffers: <String, List<int>>{
              'KRW': <int>[5000, 10000, 20000],
            },
            donationScansPerUnit: 1,
          ),
          userCurrencyCode: 'KRW',
        );
        expect(matchedKrw.currency, 'KRW');
        expect(matchedKrw.amounts, <int>[5000, 10000, 20000]);
        expect(matchedKrw.scansPerUnit, 1);

        // Custom offer for KRW without matching anchor: skips custom offer to avoid inflating scans
        final DonationOffer unmatchedKrw = DonationOffer.fromNews(
          _newsItem(
            currency: 'EUR',
            donationOffers: <String, List<int>>{
              'KRW': <int>[5000, 10000, 20000],
            },
            donationScansPerUnit: 270,
          ),
          userCurrencyCode: 'KRW',
        );
        expect(unmatchedKrw.currency, 'EUR');
        expect(unmatchedKrw.amounts, <int>[3, 5, 10]);
        expect(unmatchedKrw.scansPerUnit, 270);
      },
    );

    test('falls back to EUR when user currency is unsupported or unknown', () {
      final DonationOffer offer = DonationOffer.fromNews(
        null,
        userCurrencyCode: 'XYZ',
      );
      expect(offer.currency, 'EUR');
      expect(offer.amounts, <int>[3, 5, 10]);
      expect(offer.scansPerUnit, 270);
    });
  });

  group('DonationOffer.reminderEvery', () {
    test('falls back to 10 for every unusable value', () {
      for (final num? value in <num?>[null, 0, -3, 0.5, double.infinity]) {
        expect(
          DonationOffer.fromNews(
            _newsItem(donationReminderEvery: value),
          ).reminderEvery,
          10,
          reason: '$value',
        );
      }
    });

    test('takes what the feed declares, whole or as a whole-number double', () {
      expect(
        DonationOffer.fromNews(
          _newsItem(donationReminderEvery: 15),
        ).reminderEvery,
        15,
      );
      expect(
        DonationOffer.fromNews(
          _newsItem(donationReminderEvery: 15.0),
        ).reminderEvery,
        15,
      );
    });
  });

  group('DonationOffer.arm', () {
    DonationOffer offer(num? percent) =>
        DonationOffer.fromNews(_newsItem(donationAbNewPercent: percent));

    test('puts buckets below the percent on the reminder side', () {
      expect(offer(50).arm(49), DonationTestArm.reminder);
      expect(offer(50).arm(50), DonationTestArm.homeCard);
    });

    test('keeps everyone on the home card when the feed says nothing', () {
      expect(offer(null).arm(0), DonationTestArm.homeCard);
      expect(DonationOffer.fromNews(null).arm(0), DonationTestArm.homeCard);
    });

    test('puts everyone on the reminder side at 100', () {
      expect(offer(100).arm(99), DonationTestArm.reminder);
    });
  });

  group('DonationOffer.stripHideDays', () {
    test('falls back to 14 for every unusable value', () {
      for (final num? value in <num?>[null, 0, -3, 0.5, 366, double.infinity]) {
        expect(
          DonationOffer.fromNews(
            _newsItem(donationStripHideDays: value),
          ).stripHideDays,
          14,
          reason: '$value',
        );
      }
    });

    test('takes what the feed declares', () {
      expect(
        DonationOffer.fromNews(
          _newsItem(donationStripHideDays: 7),
        ).stripHideDays,
        7,
      );
    });
  });

  group('DonationOffer.donorCount', () {
    test('is null for every unusable value', () {
      // 0.5 in particular: `> 0` would accept it and `.toInt()` truncates it
      // to a displayed 0, so the boundary has to be `>= 1`.
      for (final num? value in <num?>[null, 0, -1, 0.5, double.infinity]) {
        expect(
          DonationOffer.fromNews(_newsItem(count: value)).donorCount,
          isNull,
          reason: '$value',
        );
      }
    });

    test('takes a whole-number double, and the boundary value 1', () {
      expect(DonationOffer.fromNews(_newsItem(count: 768.0)).donorCount, 768);
      expect(DonationOffer.fromNews(_newsItem(count: 1)).donorCount, 1);
    });
  });

  // Raw decoded JSON, as the news parser hands it over: a throw here would
  // empty the whole news feed, not just this screen.
  group('DonationOffer.feedList', () {
    DonationOffer offerFromAmounts(dynamic json) => DonationOffer.fromNews(
      _newsItem(donationAmounts: DonationOffer.feedList<num>(json)),
    );

    test('keeps the elements that are of the expected type', () {
      expect(DonationOffer.feedList<num>(<dynamic>[3, 5, 10]), <num>[3, 5, 10]);
      expect(DonationOffer.feedList<num>(<dynamic>['3', true, 5]), <num>[5]);
      expect(
        DonationOffer.feedList<String>(<dynamic>['Servers', 7, null]),
        <String>['Servers'],
      );
      expect(DonationOffer.feedList<num>(<dynamic>[]), isEmpty);
    });

    test('answers null for anything that is not a list', () {
      for (final dynamic json in <dynamic>[
        null,
        5,
        3.5,
        'donation',
        true,
        <String, dynamic>{},
        <String, dynamic>{'amount': 5},
      ]) {
        expect(DonationOffer.feedList<num>(json), isNull, reason: '$json');
        expect(DonationOffer.feedList<String>(json), isNull, reason: '$json');
      }
    });

    test('falls back to the shipped ladder for every unusable shape', () {
      for (final dynamic json in <dynamic>[
        null,
        5,
        <String, dynamic>{},
        <dynamic>[],
        <dynamic>['3', true],
        <dynamic>[double.infinity],
        <dynamic>[double.nan],
        <dynamic>[-3, 5],
        <dynamic>[0],
      ]) {
        expect(offerFromAmounts(json).amounts, <int>[
          3,
          5,
          10,
        ], reason: '$json');
      }
    });

    test('takes a ladder written as whole-number doubles', () {
      expect(offerFromAmounts(<dynamic>[3.0, 5.0]).amounts, <int>[3, 5]);
    });

    test('keeps the "where it goes" lines the feed writes', () {
      expect(
        DonationOffer.fromNews(
          _newsItem(
            donationWhereItGoes: DonationOffer.feedList<String>(<dynamic>[
              'Servers',
              7,
              'One engineer',
            ]),
          ),
        ).whereItGoes,
        <String>['Servers', 'One engineer'],
      );
      expect(
        DonationOffer.fromNews(
          _newsItem(
            donationWhereItGoes: DonationOffer.feedList<String>(
              <String, dynamic>{},
            ),
          ),
        ).whereItGoes,
        isEmpty,
      );
    });
  });

  group('DonationTier.scans', () {
    test('cross-multiplies the shipped ladder', () {
      final DonationOffer offer = DonationOffer.fromNews(null);

      expect(offer.tiers.map((DonationTier tier) => tier.scans).toList(), <int>[
        800,
        1300,
        2700,
      ]);
    });

    test('rounds down to the hundred', () {
      final DonationOffer offer = DonationOffer.fromNews(
        _newsItem(donationAmounts: <int>[1, 7]),
      );

      expect(offer.tier(1).scans, 200);
      expect(offer.tier(7).scans, 1800);
    });

    test('follows the anchor the feed declares', () {
      expect(
        DonationOffer.fromNews(
          _newsItem(donationScansPerUnit: 200),
        ).tier(10).scans,
        2000,
      );
    });
  });

  group('DonationTier.url', () {
    test('preselects the amount, the monthly interval and the currency', () {
      final DonationOffer offer = DonationOffer.fromNews(null);

      expect(
        offer.tier(3).url(),
        '$_campaign?amount=3&default_interval=m&currency=eur'
        '$_utm&utm_content=donation-screen',
      );
      expect(
        offer.tier(5).url(),
        '$_campaign?amount=5&default_interval=m&currency=eur'
        '$_utm&utm_content=donation-screen',
      );
      expect(
        offer.tier(10).url(),
        '$_campaign?amount=10&default_interval=m&currency=eur'
        '$_utm&utm_content=donation-screen',
      );
    });

    test('carries the currency the feed declares', () {
      expect(
        DonationOffer.fromNews(_newsItem(currency: 'USD')).tier(5).url(),
        '$_campaign?amount=5&default_interval=m&currency=usd'
        '$_utm&utm_content=donation-screen',
      );
    });
  });

  group('DonationOffer.monthlyUrl', () {
    final DonationOffer offer = DonationOffer.fromNews(null);

    test('has the cents after a point, if any', () {
      for (final (num amount, String sent) in <(num, String)>[
        (5.5, '5.50'),
        (19.99, '19.99'),
        (5.0, '5'),
        (5, '5'),
      ]) {
        expect(
          offer.monthlyUrl(amount),
          '$_campaign?amount=$sent&default_interval=m&currency=eur'
          '$_utm&utm_content=donation-screen',
        );
      }
    });

    test('is the URL of the tier for a whole amount', () {
      expect(
        offer.monthlyUrl(
          5,
          source: DonationSource.strip,
          arm: DonationTestArm.reminder,
        ),
        offer
            .tier(5)
            .url(source: DonationSource.strip, arm: DonationTestArm.reminder),
      );
    });
  });

  group('DonationOffer.amountFormat / numberFormat / percentFormat', () {
    test('falls back to en for a locale intl ships no symbols for', () {
      final DonationOffer offer = DonationOffer.fromNews(null);

      expect(offer.amountFormat('brx').format(3), '€3');
      expect(offer.numberFormat('brx').format(1300), '1,300');
      expect(offer.percentFormat('brx').format(0.3), '30%');
    });

    test('uses the locale intl does support', () {
      final DonationOffer offer = DonationOffer.fromNews(null);

      expect(offer.numberFormat('de').format(1300), '1.300');
    });
  });

  group('DonationOffer.oneOffUrl', () {
    test('omits the amount and the interval', () {
      final String url = DonationOffer.fromNews(null).oneOffUrl();

      expect(url, '$_campaign?currency=eur$_utm&utm_content=donation-screen');
      expect(url.contains('amount'), isFalse);
      expect(url.contains('default_interval'), isFalse);
    });
  });

  group('DonationSource', () {
    test('gives each entry point its own analytics value', () {
      expect(
        DonationSource.values
            .map((DonationSource source) => source.analyticsValue)
            .toList(),
        <int>[1, 2, 3, 4],
      );
    });

    test('rides along as utm_content on a tier URL', () {
      expect(
        DonationOffer.fromNews(
          null,
        ).tier(3).url(source: DonationSource.settings),
        '$_campaign?amount=3&default_interval=m&currency=eur'
        '$_utm&utm_content=donation-screen-settings',
      );
    });

    test('rides along as utm_content on the one-off URL', () {
      expect(
        DonationOffer.fromNews(null).oneOffUrl(source: DonationSource.tagline),
        '$_campaign?currency=eur$_utm&utm_content=donation-screen-tagline',
      );
    });

    test('the reminder source rides along on both URL shapes', () {
      expect(
        DonationOffer.fromNews(
          null,
        ).tier(3).url(source: DonationSource.reminder),
        '$_campaign?amount=3&default_interval=m&currency=eur'
        '$_utm&utm_content=donation-screen-reminder',
      );
      expect(
        DonationOffer.fromNews(null).oneOffUrl(source: DonationSource.reminder),
        '$_campaign?currency=eur$_utm&utm_content=donation-screen-reminder',
      );
    });

    test('the arm is appended to utm_content on both URL shapes', () {
      final DonationOffer offer = DonationOffer.fromNews(null);

      expect(
        offer
            .tier(3)
            .url(source: DonationSource.strip, arm: DonationTestArm.reminder),
        '$_campaign?amount=3&default_interval=m&currency=eur'
        '$_utm&utm_content=donation-screen-strip:new',
      );
      expect(
        offer.oneOffUrl(
          source: DonationSource.tagline,
          arm: DonationTestArm.homeCard,
        ),
        '$_campaign?currency=eur$_utm&utm_content=donation-screen-tagline:old',
      );
    });

    test('names the entry and the arm as the event action', () {
      expect(
        DonationTestArm.reminder.action(DonationSource.strip),
        'strip:new',
      );
      expect(DonationTestArm.homeCard.action(null), 'none:old');
    });

    test('is carried by the route', () {
      expect(
        AppRoutes.DONATE(DonationSource.settings),
        '/_donate?source=settings',
      );
      expect(
        AppRoutes.DONATE(DonationSource.tagline),
        '/_donate?source=tagline',
      );
      expect(
        AppRoutes.DONATE(DonationSource.reminder),
        '/_donate?source=reminder',
      );
      expect(AppRoutes.DONATE(DonationSource.strip), '/_donate?source=strip');
    });
  });
}
