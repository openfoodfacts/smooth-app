import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_zxing/scanner.dart' as zxing;
import 'package:material_ui/material_ui.dart';
import 'package:scanner_shared/scanner_shared.dart';
import 'package:scanner_zxing/scanner_zxing.dart';
import 'package:visibility_detector/visibility_detector.dart';

Future<void> pumpScanner(
  WidgetTester tester, {
  required bool hasMoreThanOneCamera,
  Future<void> Function()? hapticFeedback,
  void Function(BuildContext)? onCameraFlashError,
  ScannerZXing scanner = const ScannerZXing(),
}) => tester.pumpWidget(
  MaterialApp(
    home: Scaffold(
      body: scanner.getScanner(
        onScan: (_) async => true,
        hapticFeedback: hapticFeedback ?? () async {},
        onCameraFlashError: onCameraFlashError,
        trackCustomEvent: (_, _, {int? eventValue, String? barcode}) {},
        hasMoreThanOneCamera: hasMoreThanOneCamera,
        barcodeScannerIcon: const Icon(Icons.qr_code),
        torchOnIcon: const Icon(Icons.flash_on),
        torchOffIcon: const Icon(Icons.flash_off),
        toggleCameraModeTooltip: 'Toggle camera',
      ),
    ),
  ),
);

// The detector's pending timer fires after removal; the state ignores it.
// The camera only starts in tests that call [showScanner].
Future<void> tearDownScanner(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(milliseconds: 600));
}

/// Lets the visibility detector start the camera of a pumped scanner.
Future<void> showScanner(WidgetTester tester) async {
  await tester.pump();
  await tester.pump();
}

/// Makes the visibility detector report on the next frame, for one test.
void reportVisibilityAtOnce() {
  final VisibilityDetectorController detector =
      VisibilityDetectorController.instance;

  final Duration interval = detector.updateInterval;
  detector.updateInterval = Duration.zero;

  addTearDown(() => detector.updateInterval = interval);
}

Future<void> mountCameraView(
  WidgetTester tester,
  CustomScannerController controller,
) => tester.pumpWidget(
  MaterialApp(home: controller.buildCameraView(onScan: (_) {})),
);

zxing.BarcodeCapture capture(String text) => zxing.BarcodeCapture(
  barcodes: <zxing.Barcode>[
    zxing.Barcode(
      format: zxing.BarcodeFormat.ean13,
      text: text,
      bytes: Uint8List.fromList(text.codeUnits),
      position: const zxing.BarcodePosition(
        topLeft: Offset.zero,
        topRight: Offset(1, 0),
        bottomRight: Offset(1, 1),
        bottomLeft: Offset(0, 1),
      ),
    ),
  ],
  imageSize: const Size(100, 100),
  time: DateTime.now(),
);

/// A scanner without camera: records what the app asks of it, and lets a test
/// decide when an asynchronous step ends.
class FakeScanner extends zxing.ScannerController {
  FakeScanner({
    this.torchAvailable = true,
    zxing.CameraFacing facing = zxing.CameraFacing.back,
  }) : super(autoStart: false) {
    value = value.copyWith(facing: facing);
  }

  final bool torchAvailable;
  final List<String> calls = <String>[];

  /// While set, the matching call waits for it.
  Completer<void>? startGate;
  Completer<void>? stopGate;
  Completer<void>? switchGate;
  Completer<void>? torchGate;

  /// When true, [switchCamera] ends without changing the camera, as the real
  /// scanner does without a camera on that side.
  bool failSwitch = false;

  bool throwOnSwitch = false;

  /// A camera that fails to open. The real scanner does not throw; it enters
  /// the error state while still facing that camera.
  zxing.CameraFacing? unopenable;

  /// When true, [setTorch] reports no torch, as the real scanner does when
  /// the camera fails to change it.
  bool failTorch = false;

  /// Bumped by every start and stop, as in the real scanner.
  int _session = 0;

  /// The torch choice, applied again by every start.
  bool _torchWanted = false;

  /// Whether the next start lights the torch.
  bool get torchWanted => _torchWanted;

  int disposeCount = 0;
  int activeSwitches = 0;
  int maxActiveSwitches = 0;

  @override
  Future<void> start() async {
    // As the real scanner: ignored while it starts or runs.
    if (value.status == zxing.ScannerStatus.starting ||
        value.status == zxing.ScannerStatus.running ||
        value.status == zxing.ScannerStatus.paused) {
      return;
    }
    calls.add('start');
    final int session = ++_session;
    value = zxing.ScannerState(
      facing: value.facing,
      status: zxing.ScannerStatus.starting,
    );
    final Completer<void>? gate = startGate;
    if (gate != null) {
      await gate.future;
    }
    if (disposeCount > 0 || session != _session) {
      return; // Stopped or disposed meanwhile, as the real scanner does.
    }
    if (value.facing == unopenable) {
      _fail(value.facing);
      return;
    }
    value = value.copyWith(
      status: zxing.ScannerStatus.running,
      torch: !torchAvailable
          ? zxing.TorchState.unavailable
          : _torchWanted
          ? zxing.TorchState.on
          : zxing.TorchState.off,
    );
  }

  void _fail(zxing.CameraFacing facing) {
    _session++;
    value = zxing.ScannerState(
      facing: facing,
      status: zxing.ScannerStatus.error,
      error: const zxing.CameraInUseException(),
    );
  }

  @override
  Future<void> stop() async {
    calls.add('stop');

    _session++;
    value = zxing.ScannerState(facing: value.facing);

    final Completer<void>? gate = stopGate;
    if (gate != null) {
      await gate.future;
    }
  }

  @override
  Future<void> switchCamera([zxing.CameraFacing? facing]) async {
    calls.add('switch');
    final bool open =
        value.status == zxing.ScannerStatus.starting ||
        value.status == zxing.ScannerStatus.running ||
        value.status == zxing.ScannerStatus.paused;
    activeSwitches++;
    if (activeSwitches > maxActiveSwitches) {
      maxActiveSwitches = activeSwitches;
    }
    final Completer<void>? gate = switchGate;
    if (gate != null) {
      await gate.future;
    }
    activeSwitches--;
    if (throwOnSwitch) {
      throw StateError('switch failed');
    }
    if (failSwitch || disposeCount > 0) {
      return;
    }
    final zxing.CameraFacing target =
        facing ??
        (value.facing == zxing.CameraFacing.back
            ? zxing.CameraFacing.front
            : zxing.CameraFacing.back);

    if (open && target == unopenable) {
      _fail(target);
      return;
    }

    value = value.copyWith(facing: target);
  }

  @override
  Future<void> setTorch(bool enabled) async {
    calls.add('torch:$enabled');
    final Completer<void>? gate = torchGate;
    if (gate != null) {
      await gate.future;
    }
    if (disposeCount > 0 || value.torch == zxing.TorchState.unavailable) {
      return;
    }
    _torchWanted = enabled;
    value = value.copyWith(
      torch: failTorch
          ? zxing.TorchState.unavailable
          : enabled
          ? zxing.TorchState.on
          : zxing.TorchState.off,
    );
  }

  @override
  void dispose() {
    disposeCount++;
    super.dispose();
  }
}

void main() {
  test('getType', () {
    expect(const ScannerZXing().getType(), 'ZXing');
  });

  for (final bool twoCameras in <bool>[false, true]) {
    testWidgets('visor and buttons, two cameras: $twoCameras', (
      WidgetTester tester,
    ) async {
      int haptics = 0;
      await pumpScanner(
        tester,
        hasMoreThanOneCamera: twoCameras,
        hapticFeedback: () async => haptics++,
      );

      expect(find.byType(SmoothBarcodeScannerVisor), findsOneWidget);
      expect(find.byType(zxing.BarcodeScanner), findsNothing);
      expect(find.byType(VisorButton), findsNWidgets(twoCameras ? 1 : 0));

      if (twoCameras) {
        expect(find.byTooltip('Toggle camera'), findsOneWidget);
        expect(find.byIcon(Icons.camera_rear), findsOneWidget);
        await tester.tap(find.byType(VisorButton));
        await tester.pump();
        expect(haptics, 1);
        expect(find.byIcon(Icons.camera_front), findsOneWidget);
        expect(find.byIcon(Icons.camera_rear), findsNothing);
      }

      await tearDownScanner(tester);
    });
  }

  group('getController', () {
    test('is not a Listenable', () {
      expect(const ScannerZXing().getController(), isNot(isA<Listenable>()));
    });

    test('starts stopped and notifies once per change', () async {
      final CustomScannerController controller = const ScannerZXing()
          .getController();
      int notifications = 0;
      controller.hasTorchState.addListener(() => notifications++);

      expect(controller.isStarted, isFalse);
      expect(controller.hasTorch, isFalse);

      await controller.start();
      await controller.start();
      expect(controller.isStarted, isTrue);
      expect(notifications, 1);

      await controller.stop();
      await controller.stop();
      expect(controller.isStarted, isFalse);
      expect(notifications, 2);

      controller.toggleCamera();
      expect(notifications, 3);
    });

    testWidgets('camera view mounts the scanner only while started', (
      WidgetTester tester,
    ) async {
      final CustomScannerController controller = const ScannerZXing()
          .getController();
      await tester.pumpWidget(
        MaterialApp(home: controller.buildCameraView(onScan: (_) {})),
      );
      expect(find.byType(zxing.BarcodeScanner), findsNothing);

      await controller.start();
      await tester.pump();
      expect(find.byType(zxing.BarcodeScanner), findsOneWidget);

      await controller.stop();
      await tester.pump();
      expect(find.byType(zxing.BarcodeScanner), findsNothing);
    });

    testWidgets('camera view forwards non-empty scans, at most every 250 ms', (
      WidgetTester tester,
    ) async {
      // A fake monotonic clock: nothing waits in real time.
      Duration now = Duration.zero;
      final CustomScannerController controller = ScannerZXing(
        createScanner: (zxing.CameraFacing facing) =>
            FakeScanner(facing: facing),
        elapsed: () => now,
      ).getController();
      final List<String> scanned = <String>[];
      await tester.pumpWidget(
        MaterialApp(home: controller.buildCameraView(onScan: scanned.add)),
      );
      await controller.start();
      await tester.pump();
      final zxing.BarcodeScanner scanner = tester.widget<zxing.BarcodeScanner>(
        find.byType(zxing.BarcodeScanner),
      );

      scanner.onDetect!(capture(''));
      scanner.onDetect!(capture('3017620422003'));
      expect(scanned, <String>['3017620422003']);

      now = const Duration(milliseconds: 249);
      scanner.onDetect!(capture('5449000000996')); // within the delay
      expect(scanned, <String>['3017620422003']);

      now = const Duration(milliseconds: 250);
      scanner.onDetect!(capture('5449000000996'));
      expect(scanned, <String>['3017620422003', '5449000000996']);

      // The delay counts from the last forwarded scan, not from the last one.
      now = const Duration(milliseconds: 499);
      scanner.onDetect!(capture('7622210449283'));
      expect(scanned, hasLength(2));

      now = const Duration(milliseconds: 500);
      scanner.onDetect!(capture('7622210449283'));
      expect(scanned, hasLength(3));

      await controller.stop();
      await tester.pump();
    });

    testWidgets('scanner decodes the whole frame, same formats, every frame', (
      WidgetTester tester,
    ) async {
      final CustomScannerController controller = const ScannerZXing()
          .getController();
      await tester.pumpWidget(
        MaterialApp(home: controller.buildCameraView(onScan: (_) {})),
      );
      await controller.start();
      await tester.pump();
      final zxing.ScannerController scanner = tester
          .widget<zxing.BarcodeScanner>(find.byType(zxing.BarcodeScanner))
          .controller!;

      expect(scanner.scanWindow, const zxing.ScanWindow.full());
      expect(
        tester
            .widget<zxing.BarcodeScanner>(find.byType(zxing.BarcodeScanner))
            .fit,
        BoxFit.cover,
      );
      expect(scanner.detection, zxing.DetectionMode.continuous);
      expect(scanner.facing, zxing.CameraFacing.back);
      expect(scanner.stopInBackground, isTrue);
      expect(scanner.autoStart, isFalse);
      expect(scanner.formats, <zxing.BarcodeFormat>{
        zxing.BarcodeFormat.code39,
        zxing.BarcodeFormat.code93,
        zxing.BarcodeFormat.code128,
        zxing.BarcodeFormat.ean8,
        zxing.BarcodeFormat.ean13,
        zxing.BarcodeFormat.itf,
        zxing.BarcodeFormat.upcA,
        zxing.BarcodeFormat.upcE,
        zxing.BarcodeFormat.dataMatrix,
        zxing.BarcodeFormat.qrCode,
      });

      await controller.stop();
      await tester.pump();
    });

    testWidgets('a camera chosen while stopped is the one the scanner opens', (
      WidgetTester tester,
    ) async {
      final CustomScannerController controller = const ScannerZXing()
          .getController();
      await tester.pumpWidget(
        MaterialApp(home: controller.buildCameraView(onScan: (_) {})),
      );
      controller.toggleCamera();
      await controller.start();
      await tester.pump();

      expect(
        tester
            .widget<zxing.BarcodeScanner>(find.byType(zxing.BarcodeScanner))
            .controller!
            .facing,
        zxing.CameraFacing.front,
      );

      await controller.stop();
      await tester.pump();
    });
  });

  group('homepage controller with a fake scanner', () {
    late FakeScanner fake;
    late int created;
    late List<FakeScanner> scanners;
    late List<bool> previousDisposed;
    late CustomScannerController controller;

    setUp(() {
      created = 0;
      scanners = <FakeScanner>[];
      previousDisposed = <bool>[];
      controller = ScannerZXing(
        createScanner: (zxing.CameraFacing facing) {
          created++;
          previousDisposed.add(
            scanners.isEmpty || scanners.last.disposeCount > 0,
          );
          fake = FakeScanner(facing: facing);
          scanners.add(fake);
          return fake;
        },
      ).getController();
    });

    testWidgets('repeated start and stop reach the scanner once per change', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);

      await controller.start();
      await controller.start();
      await tester.pump();
      expect(fake.calls, <String>['start']);

      await controller.stop();
      await controller.stop();
      await tester.pump();
      expect(fake.calls, <String>['start', 'stop']);
    });

    testWidgets('a stop and a start in one turn ask the camera for nothing', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);
      await controller.start();
      await tester.pump();

      unawaited(controller.stop());
      unawaited(controller.start());
      await tester.pump();

      expect(fake.calls, <String>['start']);
      expect(controller.isStarted, isTrue);
      expect(find.byType(zxing.BarcodeScanner), findsOneWidget);
    });

    testWidgets('stop then start, one after the other, reach the scanner in '
        'order', (WidgetTester tester) async {
      await mountCameraView(tester, controller);

      await controller.start();
      await controller.stop();
      await controller.start();
      await tester.pump();

      expect(fake.calls, <String>['start', 'stop', 'start']);
      expect(find.byType(zxing.BarcodeScanner), findsOneWidget);
    });

    testWidgets('stop during startup stops the camera and the late start '
        'changes nothing', (WidgetTester tester) async {
      await mountCameraView(tester, controller);
      fake.startGate = Completer<void>();

      await controller.start();
      await tester.pump();
      expect(fake.calls, <String>['start']);
      expect(fake.value.status, zxing.ScannerStatus.starting);

      await controller.stop();
      await tester.pump();
      expect(fake.calls, <String>['start', 'stop']);

      fake.startGate!.complete();
      await tester.pump();
      expect(fake.value.status, zxing.ScannerStatus.idle);
      expect(controller.isStarted, isFalse);
      expect(controller.hasTorch, isFalse);
    });

    testWidgets('restart while the first start is pending ends up running', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);
      fake.startGate = Completer<void>();

      await controller.start();
      await tester.pump();
      await controller.stop();
      await tester.pump();
      await controller.start();
      await tester.pump();
      expect(fake.calls, <String>['start', 'stop', 'start']);

      fake.startGate!.complete();
      await tester.pump();
      expect(fake.value.status, zxing.ScannerStatus.running);

      await controller.stop();
      await tester.pump();
    });

    testWidgets('switches camera while running', (WidgetTester tester) async {
      await mountCameraView(tester, controller);
      await controller.start();
      await tester.pump();

      controller.toggleCamera();
      await tester.pump();

      expect(fake.calls, <String>['start', 'switch']);
      expect(fake.value.facing, zxing.CameraFacing.front);
      expect(fake.value.status, zxing.ScannerStatus.running);

      await controller.stop();
      await tester.pump();
    });

    testWidgets('stop during a camera switch leaves the camera stopped', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);
      await controller.start();
      await tester.pump();
      fake.switchGate = Completer<void>();

      controller.toggleCamera();
      await controller.stop();
      await tester.pump();
      fake.switchGate!.complete();
      await tester.pump();

      expect(fake.calls, <String>['start', 'switch', 'stop']);
      expect(fake.value.status, zxing.ScannerStatus.idle);
    });

    testWidgets(
      'a switch that throws is reported and does not block the next',
      (WidgetTester tester) async {
        await mountCameraView(tester, controller);
        fake.throwOnSwitch = true;

        controller.toggleCamera();
        await tester.pump();
        expect(tester.takeException(), isStateError);
        expect(fake.value.facing, zxing.CameraFacing.back);

        fake.throwOnSwitch = false;
        controller.toggleCamera();
        await tester.pump();
        expect(fake.value.facing, zxing.CameraFacing.front);
      },
    );

    testWidgets(
      'a failed torch enable replaces the scanner and clears its saved preference',
      (WidgetTester tester) async {
        await mountCameraView(tester, controller);
        await controller.start();
        await tester.pump();
        fake.failTorch = true;

        controller.turnTorchOn();
        await tester.pump();

        expect(tester.takeException(), isStateError);
        expect(created, 2);
        expect(scanners.first.disposeCount, 1);
        expect(scanners.first.torchWanted, isTrue);

        final FakeScanner replacement = scanners.last;
        expect(replacement.torchWanted, isFalse);
        expect(replacement.value.status, zxing.ScannerStatus.running);
        expect(replacement.value.torch, zxing.TorchState.off);
        expect(controller.hasTorch, isTrue);
        expect(controller.isTorchOn, isFalse);

        // The fresh scanner can still toggle its torch normally.
        controller.turnTorchOn();
        await tester.pump();
        expect(replacement.torchWanted, isTrue);
        expect(controller.isTorchOn, isTrue);

        await controller.stop();
        await tester.pump();
      },
    );

    testWidgets(
      'stop during scanner replacement does not start the fresh scanner',
      (WidgetTester tester) async {
        await mountCameraView(tester, controller);
        await controller.start();
        await tester.pump();

        final FakeScanner original = fake;
        original.failTorch = true;
        original.stopGate = Completer<void>();

        // A failed torch enable starts replacement, but the old scanner
        // cannot finish stopping until the gate is released.
        controller.turnTorchOn();
        await tester.pump();

        expect(tester.takeException(), isStateError);
        expect(original.calls, <String>['start', 'torch:true', 'stop']);
        expect(original.disposeCount, 0);
        expect(created, 1);

        // The homepage no longer wants the camera while replacement waits.
        await controller.stop();
        await tester.pump();

        expect(controller.isStarted, isFalse);
        expect(created, 1);

        // Let the old scanner close. A fresh scanner is created, but the
        // homepage has stopped, so it must not start.
        original.stopGate!.complete();
        await tester.pump();

        expect(created, 2);
        expect(scanners, hasLength(2));
        expect(original.disposeCount, 1);
        expect(previousDisposed.last, isTrue);

        final FakeScanner replacement = scanners.last;

        expect(replacement.calls, isEmpty);
        expect(replacement.value.status, zxing.ScannerStatus.idle);
        expect(replacement.torchWanted, isFalse);
        expect(controller.isStarted, isFalse);
        expect(find.byType(zxing.BarcodeScanner), findsNothing);
      },
    );

    testWidgets('the torch is turned off when the scanner stops', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);
      await controller.start();
      await tester.pump();
      controller.turnTorchOn();
      expect(fake.torchWanted, isTrue);

      await controller.stop();
      await tester.pump();

      expect(fake.calls, <String>[
        'start',
        'torch:true',
        'torch:false',
        'stop',
      ]);
      expect(fake.torchWanted, isFalse);
      expect(fake.value.status, zxing.ScannerStatus.idle);
    });

    testWidgets('a scanner stopped with the torch off gets no torch request', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);
      await controller.start();
      await tester.pump();

      await controller.stop();
      await tester.pump();

      expect(fake.calls, <String>['start', 'stop']);
    });

    testWidgets('the torch can be turned on and off during a session', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);
      await controller.start();
      await tester.pump();

      controller.turnTorchOn();
      await tester.pump();
      expect(controller.isTorchOn, isTrue);
      expect(fake.torchWanted, isTrue);
      expect(fake.calls, <String>['start', 'torch:true']);

      controller.turnTorchOff();
      await tester.pump();
      expect(controller.isTorchOn, isFalse);
      expect(fake.calls, <String>['start', 'torch:true', 'torch:false']);

      await controller.stop();
      await tester.pump();
    });

    testWidgets('restarting the scanner does not restore the torch', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);
      await controller.start();
      await tester.pump();
      controller.turnTorchOn();
      await controller.stop();
      await tester.pump();

      await controller.start();
      await tester.pump();

      expect(fake.value.status, zxing.ScannerStatus.running);
      expect(fake.value.torch, zxing.TorchState.off);
      expect(controller.isTorchOn, isFalse);

      await controller.stop();
      await tester.pump();
    });

    testWidgets('a start while the torch is turned off keeps the camera on', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);
      await controller.start();
      await tester.pump();
      controller.turnTorchOn();
      fake.torchGate = Completer<void>();

      await controller.stop();
      await tester.pump();
      await controller.start();
      await tester.pump();
      fake.torchGate!.complete();
      await tester.pump();

      expect(fake.calls, <String>['start', 'torch:true', 'torch:false']);
      expect(fake.value.status, zxing.ScannerStatus.running);

      await controller.stop();
      await tester.pump();
    });

    testWidgets(
      'a torch that cannot be turned off before a switch is reported',
      (WidgetTester tester) async {
        await mountCameraView(tester, controller);
        await controller.start();
        await tester.pump();
        controller.turnTorchOn();
        fake.failTorch = true;

        controller.toggleCamera();
        await tester.pump();

        expect(tester.takeException(), isStateError);
        // The switch goes on: closing the camera releases the torch anyway.
        expect(fake.calls.last, 'switch');
        expect(fake.value.facing, zxing.CameraFacing.front);

        await controller.stop();
        await tester.pump();
      },
    );

    testWidgets('a camera that fails to open while the app is in the '
        'background opens again when it returns', (WidgetTester tester) async {
      await mountCameraView(tester, controller);
      await controller.start();
      await tester.pump();
      fake.unopenable = zxing.CameraFacing.front;

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      controller.toggleCamera();
      await tester.pump();

      expect(tester.takeException(), isA<zxing.CameraInUseException>());
      expect(fake.calls, <String>['start', 'switch', 'switch']);
      expect(fake.value.status, zxing.ScannerStatus.error);
      expect(fake.value.facing, zxing.CameraFacing.back);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();
      expect(fake.calls, <String>['start', 'switch', 'switch', 'start']);
      expect(fake.value.status, zxing.ScannerStatus.running);
      expect(fake.value.facing, zxing.CameraFacing.back);

      // Not started a second time.
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();
      expect(fake.calls, hasLength(4));

      await controller.stop();
      await tester.pump();
    });

    testWidgets('a stop clears the restart waiting for the app to return', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);
      await controller.start();
      await tester.pump();
      fake.unopenable = zxing.CameraFacing.front;
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      controller.toggleCamera();
      await tester.pump();
      expect(tester.takeException(), isA<zxing.CameraInUseException>());

      await controller.stop();
      await tester.pump();
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();

      expect(fake.calls, <String>['start', 'switch', 'switch', 'stop']);
      expect(fake.value.status, zxing.ScannerStatus.idle);
    });

    testWidgets('removing the view clears the restart waiting for the app', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);
      await controller.start();
      await tester.pump();
      fake.unopenable = zxing.CameraFacing.front;
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      controller.toggleCamera();
      await tester.pump();
      expect(tester.takeException(), isA<zxing.CameraInUseException>());

      await tester.pumpWidget(const SizedBox());
      // No frame is scheduled while the app is hidden: force the one that
      // removes the view, so that it is gone before the app returns.
      tester.binding.scheduleForcedFrame();
      await tester.pump();
      expect(fake.disposeCount, 1);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();

      expect(fake.calls, <String>['start', 'switch', 'switch']);
      expect(fake.disposeCount, 1);
    });

    testWidgets('restart after stopping reuses the same scanner', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);

      await controller.start();
      await tester.pump();
      await controller.stop();
      await tester.pump();
      await controller.start();
      await tester.pump();

      expect(fake.calls, <String>['start', 'stop', 'start']);
      expect(created, 1);
      expect(find.byType(zxing.BarcodeScanner), findsOneWidget);
    });

    testWidgets('a camera chosen while stopped changes the scanner it '
        'already has', (WidgetTester tester) async {
      await mountCameraView(tester, controller);

      controller.toggleCamera();
      await tester.pump();
      expect(fake.calls, <String>['switch']);
      expect(fake.value.facing, zxing.CameraFacing.front);

      await controller.start();
      await tester.pump();
      expect(fake.calls, <String>['switch', 'start']);
      expect(created, 1);
    });

    testWidgets('a camera chosen before the view exists is the one the '
        'view opens', (WidgetTester tester) async {
      controller.toggleCamera();
      expect(created, 0);

      await mountCameraView(tester, controller);

      expect(created, 1);
      expect(fake.value.facing, zxing.CameraFacing.front);
      expect(fake.calls, isEmpty);
    });

    testWidgets('rapid camera switches are queued, none is dropped', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);
      fake.switchGate = Completer<void>();

      controller.toggleCamera();
      controller.toggleCamera();
      controller.toggleCamera();
      expect(fake.calls, <String>['switch']);

      fake.switchGate!.complete();
      await tester.pump();

      expect(fake.calls, <String>['switch', 'switch', 'switch']);
      expect(fake.maxActiveSwitches, 1);
      expect(fake.value.facing, zxing.CameraFacing.front);
    });

    testWidgets('switching the camera waits for the torch to go off', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);
      await controller.start();
      await tester.pump();
      controller.turnTorchOn();
      expect(controller.isTorchOn, isTrue);

      fake.torchGate = Completer<void>();
      controller.toggleCamera();
      expect(fake.calls.last, 'torch:false');
      expect(fake.calls, isNot(contains('switch')));

      fake.torchGate!.complete();
      await tester.pump();

      expect(fake.calls.sublist(fake.calls.length - 2), <String>[
        'torch:false',
        'switch',
      ]);
      expect(fake.value.torch, zxing.TorchState.off);
      expect(fake.value.facing, zxing.CameraFacing.front);
    });

    testWidgets('torch follows the scanner state', (WidgetTester tester) async {
      int notifications = 0;
      controller.hasTorchState.addListener(() => notifications++);
      await mountCameraView(tester, controller);

      // Stopped: nothing reaches the scanner.
      controller.turnTorchOn();
      expect(fake.calls, isEmpty);
      expect(controller.hasTorch, isFalse);

      await controller.start();
      await tester.pump();
      expect(controller.hasTorch, isTrue);
      expect(controller.isTorchOn, isFalse);

      controller.turnTorchOn();
      expect(fake.calls.last, 'torch:true');
      expect(controller.isTorchOn, isTrue);

      controller.turnTorchOff();
      expect(fake.calls.last, 'torch:false');
      expect(controller.isTorchOn, isFalse);

      // The camera loses its torch (a switch to a camera without one).
      final int before = notifications;
      fake.value = fake.value.copyWith(torch: zxing.TorchState.unavailable);
      expect(controller.hasTorch, isFalse);
      expect(notifications, before + 1);

      fake.value = fake.value.copyWith(torch: zxing.TorchState.off);
      expect(controller.hasTorch, isTrue);

      // Stopped: the torch is gone from the UI and out of reach.
      await controller.stop();
      expect(controller.hasTorch, isFalse);
      controller.turnTorchOn();
      expect(
        fake.calls.where((String call) => call == 'torch:true'),
        hasLength(1),
      );
      await tester.pump();
    });

    testWidgets('a camera without torch never gets a torch request', (
      WidgetTester tester,
    ) async {
      late FakeScanner noTorch;
      final CustomScannerController noTorchController = ScannerZXing(
        createScanner: (zxing.CameraFacing facing) =>
            noTorch = FakeScanner(torchAvailable: false, facing: facing),
      ).getController();
      await mountCameraView(tester, noTorchController);
      await noTorchController.start();
      await tester.pump();

      expect(noTorchController.hasTorch, isFalse);
      noTorchController.turnTorchOn();
      expect(noTorch.calls, <String>['start']);

      await noTorchController.stop();
      await tester.pump();
    });

    testWidgets('removing the view disposes its scanner once, also while it '
        'starts', (WidgetTester tester) async {
      await mountCameraView(tester, controller);
      fake.startGate = Completer<void>();
      await controller.start();
      await tester.pump();
      expect(fake.calls, <String>['start']);
      expect(fake.disposeCount, 0);

      await tester.pumpWidget(const SizedBox());
      expect(fake.disposeCount, 1);

      // The late end of the start does not touch the disposed scanner.
      fake.startGate!.complete();
      await tester.pump();
      expect(fake.disposeCount, 1);
    });

    testWidgets('a new view opens the camera the last one used', (
      WidgetTester tester,
    ) async {
      await mountCameraView(tester, controller);
      controller.toggleCamera();
      await tester.pump();
      expect(fake.value.facing, zxing.CameraFacing.front);

      await tester.pumpWidget(const SizedBox());
      expect(fake.disposeCount, 1);

      await mountCameraView(tester, controller);
      expect(created, 2);
      expect(fake.value.facing, zxing.CameraFacing.front);
    });
  });

  group('scanner widget with a fake scanner', () {
    testWidgets('camera button follows the camera the scanner reports', (
      WidgetTester tester,
    ) async {
      final FakeScanner fake = FakeScanner();
      await pumpScanner(
        tester,
        hasMoreThanOneCamera: true,
        scanner: ScannerZXing(createScanner: (_) => fake),
      );
      expect(find.byIcon(Icons.camera_rear), findsOneWidget);

      await tester.tap(find.byType(VisorButton));
      await tester.pump();
      expect(fake.calls, <String>['switch']);
      expect(find.byIcon(Icons.camera_front), findsOneWidget);

      await tester.tap(find.byType(VisorButton));
      await tester.pump();
      expect(find.byIcon(Icons.camera_rear), findsOneWidget);

      await tearDownScanner(tester);
    });

    testWidgets('a switch that fails keeps showing the camera in use', (
      WidgetTester tester,
    ) async {
      final FakeScanner fake = FakeScanner()..failSwitch = true;
      await pumpScanner(
        tester,
        hasMoreThanOneCamera: true,
        scanner: ScannerZXing(createScanner: (_) => fake),
      );

      await tester.tap(find.byType(VisorButton));
      await tester.pump();

      expect(fake.calls, <String>['switch']);
      expect(find.byIcon(Icons.camera_rear), findsOneWidget);
      expect(find.byIcon(Icons.camera_front), findsNothing);

      await tearDownScanner(tester);
    });

    testWidgets('a camera that fails to open gives way to the one in use', (
      WidgetTester tester,
    ) async {
      reportVisibilityAtOnce();

      final FakeScanner fake = FakeScanner()
        ..unopenable = zxing.CameraFacing.front;

      await pumpScanner(
        tester,
        hasMoreThanOneCamera: true,
        scanner: ScannerZXing(createScanner: (_) => fake),
      );
      await showScanner(tester);

      expect(fake.value.status, zxing.ScannerStatus.running);

      await tester.tap(find.byTooltip('Toggle camera'));
      await tester.pump();

      expect(tester.takeException(), isA<zxing.CameraInUseException>());
      expect(fake.calls, <String>['start', 'switch', 'switch', 'start']);
      expect(fake.value.status, zxing.ScannerStatus.running);
      expect(fake.value.facing, zxing.CameraFacing.back);
      expect(find.byIcon(Icons.camera_rear), findsOneWidget);
      expect(find.byIcon(Icons.camera_front), findsNothing);

      // Make the front camera available and try again.
      fake.unopenable = null;

      await tester.tap(find.byTooltip('Toggle camera'));
      await tester.pump();

      expect(fake.value.status, zxing.ScannerStatus.running);
      expect(fake.value.facing, zxing.CameraFacing.front);
      expect(find.byIcon(Icons.camera_front), findsOneWidget);

      await tearDownScanner(tester);
    });

    testWidgets('a torch that fails calls onCameraFlashError', (
      WidgetTester tester,
    ) async {
      reportVisibilityAtOnce();
      int errors = 0;

      final List<FakeScanner> scanners = <FakeScanner>[];

      await pumpScanner(
        tester,
        hasMoreThanOneCamera: false,
        onCameraFlashError: (_) => errors++,
        scanner: ScannerZXing(
          createScanner: (zxing.CameraFacing facing) {
            final FakeScanner scanner = FakeScanner(facing: facing)
              ..failTorch = scanners.isEmpty;
            scanners.add(scanner);
            return scanner;
          },
        ),
      );

      await showScanner(tester);

      await tester.tap(find.byIcon(Icons.flash_off));
      await tester.pump();
      await tester.pump();

      expect(errors, 1);
      expect(scanners, hasLength(2));

      final FakeScanner original = scanners.first;
      final FakeScanner replacement = scanners.last;

      expect(
        original.calls,
        <String>['start', 'torch:true', 'stop'],
      );
      expect(original.disposeCount, 1);
      expect(replacement.calls, <String>['start']);
      expect(replacement.value.torch, zxing.TorchState.off);
      expect(find.byIcon(Icons.flash_off), findsOneWidget);

      await tearDownScanner(tester);
    });

    testWidgets('taps while a switch is running are not dropped', (
      WidgetTester tester,
    ) async {
      final FakeScanner fake = FakeScanner();
      await pumpScanner(
        tester,
        hasMoreThanOneCamera: true,
        scanner: ScannerZXing(createScanner: (_) => fake),
      );
      fake.switchGate = Completer<void>();

      await tester.tap(find.byType(VisorButton));
      await tester.tap(find.byType(VisorButton));
      await tester.tap(find.byType(VisorButton));
      expect(fake.calls, <String>['switch']);

      fake.switchGate!.complete();
      await tester.pump();

      expect(fake.calls, <String>['switch', 'switch', 'switch']);
      expect(fake.maxActiveSwitches, 1);
      expect(find.byIcon(Icons.camera_front), findsOneWidget);

      await tearDownScanner(tester);
    });

    testWidgets('removing the scanner widget disposes its scanner once', (
      WidgetTester tester,
    ) async {
      final FakeScanner fake = FakeScanner();
      await pumpScanner(
        tester,
        hasMoreThanOneCamera: true,
        scanner: ScannerZXing(createScanner: (_) => fake),
      );
      expect(fake.disposeCount, 0);

      await tearDownScanner(tester);

      expect(fake.disposeCount, 1);
    });
  });

  group('preview of a frame that does not fit the view', () {
    late FakeScanner fake;
    late CustomScannerController controller;

    setUp(() {
      controller = ScannerZXing(
        createScanner: (zxing.CameraFacing facing) =>
            fake = FakeScanner(facing: facing),
      ).getController();
    });

    Future<void> mountView(WidgetTester tester, {Size? preview}) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await mountCameraView(tester, controller);
      await controller.start();
      await tester.pump();
      if (preview != null) {
        fake.value = fake.value.copyWith(previewSize: preview);
        await tester.pump();
      }
    }

    Finder scanner() => find.byType(zxing.BarcodeScanner);

    testWidgets('shows the whole frame, cut off only by the view', (
      WidgetTester tester,
    ) async {
      // A 3:4 frame in a 1:2 view: BoxFit.cover alone would decode only the
      // 400 middle pixels of the 600 wide picture, 100 on each side are lost.
      await mountView(tester, preview: const Size(1080, 1440));

      final Rect rect = tester.getRect(scanner());
      expect(rect.width, closeTo(600, 0.01));
      expect(rect.height, closeTo(800, 0.01));
      expect(rect.width / rect.height, closeTo(1080 / 1440, 0.0001));
      // The part cover cuts off lies outside the view: it is not drawn...
      expect(rect.left, closeTo(-100, 0.01));
      expect(rect.right, closeTo(500, 0.01));
      expect(
        tester.getSize(
          find.ancestor(of: scanner(), matching: find.byType(ClipRect)).first,
        ),
        const Size(400, 800),
      );
      // ...but the scanner's view of the frame is whole: nothing is cropped.
      expect(tester.widget<zxing.BarcodeScanner>(scanner()).fit, BoxFit.cover);
      // The window of the app's scanner (the fake has its own) is all of
      // that box.
      final zxing.ScannerController real = const ScannerZXing().createScanner(
        zxing.CameraFacing.back,
      );
      addTearDown(real.dispose);
      expect(real.scanWindow.resolve(rect.size), Offset.zero & rect.size);
    });

    testWidgets('follows a frame that turns', (WidgetTester tester) async {
      await mountView(tester, preview: const Size(1080, 1440));

      fake.value = fake.value.copyWith(previewSize: const Size(1440, 1080));
      await tester.pump();

      final Rect rect = tester.getRect(scanner());
      expect(rect.height, closeTo(800, 0.01));
      expect(rect.width, closeTo(800 * 1440 / 1080, 0.01));
      expect(rect.width / rect.height, closeTo(1440 / 1080, 0.0001));
    });

    testWidgets('keeps the view when the shapes match', (
      WidgetTester tester,
    ) async {
      await mountView(tester, preview: const Size(600, 1200));

      final Rect rect = tester.getRect(scanner());
      expect(rect.left, closeTo(0, 0.01));
      expect(rect.top, closeTo(0, 0.01));
      expect(rect.width, closeTo(400, 0.01));
      expect(rect.height, closeTo(800, 0.01));
    });

    testWidgets('keeps the view while the preview size is unknown', (
      WidgetTester tester,
    ) async {
      await mountView(tester);

      expect(tester.getRect(scanner()), const Rect.fromLTWH(0, 0, 400, 800));
    });
  });
}
