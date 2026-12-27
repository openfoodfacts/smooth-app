import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_app/widgets/autosize_text.dart';

void main() {
  testWidgets('AutoSizeText follows a change of the system text size', (
    WidgetTester tester,
  ) async {
    Future<double> heightAt(double scale) async {
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(scale)),
          child: const Directionality(
            textDirection: TextDirection.ltr,
            child: Center(
              child: AutoSizeText('Title', style: TextStyle(fontSize: 20.0)),
            ),
          ),
        ),
      );
      return tester.getSize(find.byType(AutoSizeText)).height;
    }

    final double initialHeight = await heightAt(1.0);
    expect(await heightAt(2.0), greaterThan(initialHeight * 1.5));
  });
}
