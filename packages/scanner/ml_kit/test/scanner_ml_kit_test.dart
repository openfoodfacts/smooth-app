import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:scanner_ml_kit/scanner_ml_kit.dart';
import 'package:scanner_ml_kit/src/mobile_scanner_controller.dart';
import 'package:visibility_detector/visibility_detector.dart';

class _FakeMobileScannerController extends MobileScannerController {
  _FakeMobileScannerController() : super(autoStart: false);

  final List<String> events = <String>[];
  int startCalls = 0;
  int stopCalls = 0;
  int disposeCalls = 0;
  int toggleTorchCalls = 0;
  int switchCameraCalls = 0;
  int listenerCount = 0;

  Future<void> Function()? onStart;
  Future<void> Function()? onStop;
  Future<void> Function()? onDispose;

  @override
  void addListener(VoidCallback listener) {
    listenerCount++;
    super.addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    if (listenerCount > 0) {
      listenerCount--;
    }
    super.removeListener(listener);
  }

  @override
  Future<void> start({
    CameraFacing? cameraDirection,
    CameraLensType? cameraLensType,
  }) async {
    startCalls++;
    events.add('start:begin');
    try {
      if (onStart != null) {
        await onStart!();
      }
      events.add('start:end');
    } catch (_) {
      events.add('start:error');
      rethrow;
    }
  }

  @override
  Future<void> stop() async {
    stopCalls++;
    events.add('stop:begin');
    try {
      if (onStop != null) {
        await onStop!();
      }
      events.add('stop:end');
    } catch (_) {
      events.add('stop:error');
      rethrow;
    }
  }

  @override
  Future<void> toggleTorch() async {
    toggleTorchCalls++;
    events.add('toggleTorch');
  }

  @override
  Future<void> switchCamera([
    SwitchCameraOption option = const ToggleDirection(),
  ]) async {
    switchCameraCalls++;
    events.add('switchCamera');
  }

  @override
  // ignore: must_call_super
  Future<void> dispose() async {
    disposeCalls++;
    events.add('dispose:begin');
    try {
      if (onDispose != null) {
        await onDispose!();
      }
      events.add('dispose:end');
    } catch (_) {
      events.add('dispose:error');
      rethrow;
    }
  }
}

class _FakeMobileScannerPlatform extends MobileScannerPlatform {
  final StreamController<BarcodeCapture?> _barcodesController =
      StreamController<BarcodeCapture?>.broadcast();
  final StreamController<TorchState> _torchController =
      StreamController<TorchState>.broadcast();
  final StreamController<double> _zoomController =
      StreamController<double>.broadcast();

  int startCalls = 0;
  int stopCalls = 0;
  int disposeCalls = 0;
  bool throwOnDispose = false;

  @override
  Stream<BarcodeCapture?> get barcodesStream => _barcodesController.stream;

  @override
  Stream<TorchState> get torchStateStream => _torchController.stream;

  @override
  Stream<double> get zoomScaleStateStream => _zoomController.stream;

  @override
  Widget buildCameraView() => const SizedBox.expand();

  @override
  Future<MobileScannerViewAttributes> start(StartOptions startOptions) async {
    startCalls++;
    return const MobileScannerViewAttributes(
      cameraDirection: CameraFacing.back,
      currentTorchMode: TorchState.off,
      size: Size(640, 480),
      numberOfCameras: 2,
      initialDeviceOrientation: DeviceOrientation.portraitUp,
    );
  }

  @override
  Future<void> stop() async {
    stopCalls++;
  }

  @override
  Future<void> dispose() async {
    disposeCalls++;
    if (throwOnDispose) {
      throw PlatformException(
        code: 'error',
        message: 'No active stream to cancel',
      );
    }
  }

  Future<void> closeStreams() async {
    await _barcodesController.close();
    await _torchController.close();
    await _zoomController.close();
  }
}

Future<void> _pumpScanner(WidgetTester tester) => tester.pumpWidget(
  MaterialApp(
    home: Scaffold(
      body: const ScannerMLKit().getScanner(
        onScan: (_) async => true,
        hapticFeedback: () async {},
        onCameraFlashError: null,
        trackCustomEvent: (_, _, {int? eventValue, String? barcode}) {},
        hasMoreThanOneCamera: true,
        barcodeScannerIcon: const Icon(Icons.qr_code),
        torchOnIcon: const Icon(Icons.flash_on),
        torchOffIcon: const Icon(Icons.flash_off),
      ),
    ),
  ),
);

void main() {
  group('MLKitScannerController', () {
    test('resets _isStarting after start() throws and allows retry', () async {
      final _FakeMobileScannerController fake = _FakeMobileScannerController();
      bool shouldFail = true;
      fake.onStart = () async {
        if (shouldFail) {
          throw Exception('camera start failed');
        }
      };

      final MLKitScannerController controller = MLKitScannerController(fake);

      await controller.start();
      expect(controller.isStarted, isFalse);
      expect(controller.isStarting, isFalse);
      expect(fake.startCalls, 1);

      shouldFail = false;
      await controller.start();
      expect(controller.isStarted, isTrue);
      expect(controller.isStarting, isFalse);
      expect(fake.startCalls, 2);

      await controller.dispose();
    });

    test('resets _isClosing after stop() throws and allows recovery', () async {
      final _FakeMobileScannerController fake = _FakeMobileScannerController();
      bool shouldFail = true;
      fake.onStop = () async {
        if (shouldFail) {
          throw Exception('camera stop failed');
        }
      };

      final MLKitScannerController controller = MLKitScannerController(fake);

      await controller.start();
      expect(controller.isStarted, isTrue);

      await controller.stop();
      expect(controller.isStarted, isFalse);
      expect(controller.isClosing, isFalse);
      expect(controller.isClosed, isFalse);
      expect(fake.stopCalls, 1);

      shouldFail = false;
      await controller.stop();
      expect(controller.isClosed, isTrue);
      expect(controller.isClosing, isFalse);
      expect(fake.stopCalls, 2);

      await controller.start();
      expect(controller.isStarted, isTrue);

      await controller.dispose();
    });

    test('serializes stop() arriving while start() is in progress', () async {
      final _FakeMobileScannerController fake = _FakeMobileScannerController();
      final Completer<void> startCompleter = Completer<void>();
      fake.onStart = () => startCompleter.future;

      final MLKitScannerController controller = MLKitScannerController(fake);

      final Future<void> startFuture = controller.start();
      final Future<void> stopFuture = controller.stop();

      // Let the queued start begin.
      await Future<void>.delayed(Duration.zero);
      expect(fake.events, <String>['start:begin']);
      expect(controller.isStarting, isTrue);
      expect(fake.stopCalls, 0);

      startCompleter.complete();
      await Future.wait<void>(<Future<void>>[startFuture, stopFuture]);

      expect(fake.events, <String>[
        'start:begin',
        'start:end',
        'stop:begin',
        'stop:end',
      ]);
      expect(controller.isStarted, isFalse);
      expect(controller.isClosed, isTrue);

      await controller.dispose();
    });

    test(
      'serializes dispose() behind in-flight start() and swallows stream cancel PlatformException',
      () async {
        final _FakeMobileScannerController fake =
            _FakeMobileScannerController();
        final Completer<void> startCompleter = Completer<void>();
        fake.onStart = () => startCompleter.future;
        fake.onDispose = () async {
          throw PlatformException(
            code: 'error',
            message: 'No active stream to cancel',
          );
        };

        final MLKitScannerController controller = MLKitScannerController(fake);

        final Future<void> startFuture = controller.start();
        await Future<void>.delayed(Duration.zero);
        expect(fake.events, <String>['start:begin']);

        final Future<void> disposeFuture = controller.dispose();
        expect(controller.isDisposed, isTrue);
        expect(fake.disposeCalls, 0);

        startCompleter.complete();
        await Future.wait<void>(<Future<void>>[startFuture, disposeFuture]);

        expect(fake.events, <String>[
          'start:begin',
          'start:end',
          'dispose:begin',
          'dispose:error',
        ]);
        expect(controller.isStarted, isFalse);
        expect(controller.isDisposed, isTrue);
        expect(fake.disposeCalls, 1);
      },
    );

    test(
      'ignores duplicate dispose() and post-dispose lifecycle/control calls',
      () async {
        final _FakeMobileScannerController fake =
            _FakeMobileScannerController();
        final MLKitScannerController controller = MLKitScannerController(fake);

        await Future.wait<void>(<Future<void>>[
          controller.dispose(),
          controller.dispose(),
        ]);
        expect(fake.disposeCalls, 1);

        await controller.start();
        await controller.stop();
        controller.turnTorchOn();
        controller.turnTorchOff();
        controller.toggleCamera();

        expect(fake.startCalls, 0);
        expect(fake.stopCalls, 0);
        expect(fake.toggleTorchCalls, 0);
        expect(fake.switchCameraCalls, 0);
      },
    );

    test(
      'skips delayed torch callback if stopped or disposed before delay',
      () async {
        final _FakeMobileScannerController fake =
            _FakeMobileScannerController();
        final MLKitScannerController controller = MLKitScannerController(fake);

        // Simulate torch already ON before start so delayed callback is scheduled.
        controller.hasTorchState.value = TorchState.on;
        await controller.start();
        // Flip torch state to off so turnTorchOn() would call toggleTorch() if invoked.
        controller.hasTorchState.value = TorchState.off;

        await controller.stop();
        await Future<void>.delayed(const Duration(milliseconds: 300));
        expect(fake.toggleTorchCalls, 0);

        // Repeat for dispose() before the 250ms timer fires.
        controller.hasTorchState.value = TorchState.on;
        await controller.start();
        controller.hasTorchState.value = TorchState.off;

        await controller.dispose();
        await Future<void>.delayed(const Duration(milliseconds: 300));
        expect(fake.toggleTorchCalls, 0);
      },
    );
  });

  group('ScannerMLKit widget lifecycle', () {
    late MobileScannerPlatform originalPlatform;
    late Duration originalVisibilityInterval;
    late _FakeMobileScannerPlatform fakePlatform;

    setUp(() {
      originalPlatform = MobileScannerPlatform.instance;
      originalVisibilityInterval =
          VisibilityDetectorController.instance.updateInterval;
      VisibilityDetectorController.instance.updateInterval = Duration.zero;
      MobileScannerController.resetPlatformSessionOwner();
      fakePlatform = _FakeMobileScannerPlatform();
      MobileScannerPlatform.instance = fakePlatform;
    });

    tearDown(() async {
      MobileScannerPlatform.instance = originalPlatform;
      VisibilityDetectorController.instance.updateInterval =
          originalVisibilityInterval;
      MobileScannerController.resetPlatformSessionOwner();
      await fakePlatform.closeStreams();
    });

    testWidgets(
      'does not start camera on visibility updates while app is paused, and starts on resume',
      (WidgetTester tester) async {
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
        addTearDown(() {
          if (tester.binding.lifecycleState == AppLifecycleState.paused) {
            tester.binding.handleAppLifecycleStateChanged(
              AppLifecycleState.hidden,
            );
            tester.binding.handleAppLifecycleStateChanged(
              AppLifecycleState.inactive,
            );
            tester.binding.handleAppLifecycleStateChanged(
              AppLifecycleState.resumed,
            );
          }
        });

        await _pumpScanner(tester);
        await tester.pump();
        await tester.pump();

        expect(fakePlatform.startCalls, 0);

        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.inactive,
        );
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        await tester.pump();
        await tester.pump();

        expect(fakePlatform.startCalls, 1);

        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.inactive,
        );
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
        await tester.pump();
        await tester.pump();

        expect(fakePlatform.stopCalls, 1);

        // Resume before unmounting so TestWidgetsFlutterBinding pumps frames.
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.inactive,
        );
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        await tester.pump();
        await tester.pump();
        expect(fakePlatform.startCalls, 2);

        await tester.pumpWidget(const SizedBox());
        await tester.pump();
        expect(fakePlatform.disposeCalls, 1);
      },
    );

    testWidgets(
      'ignores late visibility callbacks and benign dispose PlatformException after unmount',
      (WidgetTester tester) async {
        VisibilityDetectorController.instance.updateInterval = const Duration(
          milliseconds: 200,
        );
        fakePlatform.throwOnDispose = true;

        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        await _pumpScanner(tester);
        await tester.pump();

        // Unmount before the VisibilityDetector debounce timer fires.
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(milliseconds: 300));

        expect(fakePlatform.startCalls, 0);
        expect(fakePlatform.disposeCalls, 1);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
