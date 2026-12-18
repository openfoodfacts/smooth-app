import 'dart:async';

import 'package:camera/camera.dart'
    show CameraDescription, CameraLensDirection, availableCameras;
import 'package:flutter_zxing/scanner.dart' as zxing;
import 'package:material_ui/material_ui.dart';
import 'package:scanner_shared/scanner_shared.dart';
import 'package:visibility_detector/visibility_detector.dart';

const Set<zxing.BarcodeFormat> _formats = <zxing.BarcodeFormat>{
  zxing.BarcodeFormat.code39,
  zxing.BarcodeFormat.code93,
  zxing.BarcodeFormat.code128,
  zxing.BarcodeFormat.ean8,
  zxing.BarcodeFormat.ean13,
  zxing.BarcodeFormat.itf,
  zxing.BarcodeFormat.upcA,
  zxing.BarcodeFormat.upcE,
  // 2D formats for GS1 Sunrise 2027
  zxing.BarcodeFormat.dataMatrix,
  zxing.BarcodeFormat.qrCode,
};

/// Minimum delay between two scans forwarded to the app.
const Duration _scanDelay = Duration(milliseconds: 250);

/// Creates the camera scanner of a camera view, opening [facing]. Only tests
/// replace the default.
typedef ZXingScannerFactory = zxing.ScannerController Function(
  zxing.CameraFacing facing,
);

zxing.ScannerController _newScanner(zxing.CameraFacing facing) =>
    zxing.ScannerController(
      formats: _formats,
      detection: zxing.DetectionMode.continuous,
      // Previously `cropPercent: 0`: the whole frame is decoded.
      scanWindow: const zxing.ScanWindow.full(),
      facing: facing,
      // The camera view starts and stops it (see [_ZXingCameraViewState]).
      autoStart: false,
      // Released in the background, opened again when the app returns.
      stopInBackground: true,
    );

void _reportError(Object error, StackTrace stackTrace, String action) =>
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stackTrace,
        library: 'scanner_zxing',
        context: ErrorDescription('while $action'),
      ),
    );

/// Scanner implementation using ZXing
class ScannerZXing extends Scanner {
  const ScannerZXing({this.createScanner = _newScanner});

  final ZXingScannerFactory createScanner;

  @override
  String getType() => 'ZXing';

  @override
  CustomScannerController getController() => _ZXingController(createScanner);

  @override
  Future<bool> hasCamera({required bool front}) async {
    final CameraLensDirection direction = front
        ? CameraLensDirection.front
        : CameraLensDirection.back;
    return (await availableCameras()).any(
      (CameraDescription camera) => camera.lensDirection == direction,
    );
  }

  @override
  Widget getScanner({
    required Future<bool> Function(String) onScan,
    required Future<void> Function() hapticFeedback,
    required Function(BuildContext)? onCameraFlashError,
    required Function(
      String msg,
      String category, {
      int? eventValue,
      String? barcode,
    })
    trackCustomEvent,
    required bool hasMoreThanOneCamera,
    required Widget barcodeScannerIcon,
    required Widget torchOnIcon,
    required Widget torchOffIcon,
    String? toggleCameraModeTooltip,
    String? toggleFlashModeTooltip,
    EdgeInsetsGeometry? contentPadding,
  }) {
    return _SmoothBarcodeScannerZXing(
      createScanner: createScanner,
      onScan: onScan,
      hapticFeedback: hapticFeedback,
      onCameraFlashError: onCameraFlashError,
      hasMoreThanOneCamera: hasMoreThanOneCamera,
      toggleCameraModeTooltip: toggleCameraModeTooltip,
      toggleFlashModeTooltip: toggleFlashModeTooltip,
      barcodeScannerIcon: barcodeScannerIcon,
      torchOnIcon: torchOnIcon,
      torchOffIcon: torchOffIcon,
      contentPadding: contentPadding,
    );
  }
}

/// What the UI shows of the camera: a change of it notifies
/// [_ZXingController.hasTorchState].
typedef _Shown = ({
  bool hasTorch,
  bool isTorchOn,
  zxing.CameraFacing facing,
});

/// The controller the app (the homepage, the scanner widget) talks to.
///
/// Not a [Listenable] itself: the app hands it to a plain `Provider`, which
/// rejects listenables. Changes go through [hasTorchState] instead.
///
/// It holds no camera resource. It says whether the camera should run
/// ([start], [stop]) and forwards camera and torch requests to the
/// [_ZXingCameraView] it builds, which owns and disposes the actual
/// [zxing.ScannerController]. What the UI shows (camera, torch) is read from
/// that scanner, so it cannot disagree with the camera.
class _ZXingController implements CustomScannerController {
  _ZXingController(this._createScanner);

  final ZXingScannerFactory _createScanner;
  final _Changes _changes = _Changes();

  _ZXingCameraViewState? _view;
  bool _started = false;
  bool _disposed = false;

  /// The camera the next view opens; the camera in use while a view exists.
  zxing.CameraFacing _facing = zxing.CameraFacing.back;

  _Shown _published = (
    hasTorch: false,
    isTorchOn: false,
    facing: zxing.CameraFacing.back,
  );

  zxing.ScannerState? get _state => _view?._scanner.value;

  /// The camera in use, or the one the next start opens.
  zxing.CameraFacing get facing => _state?.facing ?? _facing;

  @override
  bool get isStarted => _started;

  @override
  Listenable get hasTorchState => _changes;

  @override
  bool get hasTorch =>
      _started &&
      (_state?.torch ?? zxing.TorchState.unavailable) !=
          zxing.TorchState.unavailable;

  @override
  bool get isTorchOn => _started && _state?.torch == zxing.TorchState.on;

  @override
  Future<void> start() async {
    if (_started || _disposed) {
      return;
    }
    _started = true;
    _publish(force: true);
  }

  @override
  Future<void> stop() async {
    if (!_started) {
      return;
    }
    _started = false;
    _publish(force: true);
  }

  /// Intentionally empty. Nothing to reset here (unlike ML Kit's controller,
  /// which clears its own start/close flags): the scanner releases the camera
  /// by itself when the app is hidden and opens it again when it returns
  /// (`stopInBackground`), and [stop] releases it explicitly.
  @override
  void onPause() {}

  @override
  void toggleCamera() {
    final _ZXingCameraViewState? view = _view;
    if (view != null) {
      view.requestSwitch();
      return;
    }
    // No camera view yet: the one built next opens the other camera.
    _facing = _facing == zxing.CameraFacing.back
        ? zxing.CameraFacing.front
        : zxing.CameraFacing.back;
    _publish();
  }

  @override
  void turnTorchOn() => unawaited(_trySetTorch(true));

  @override
  void turnTorchOff() => unawaited(_trySetTorch(false));

  Future<void> _trySetTorch(bool on) async {
    try {
      await setTorch(on);
    } catch (error, stackTrace) {
      _reportError(error, stackTrace, 'changing the torch');
    }
  }

  Future<void> setTorch(bool on) async {
    final _ZXingCameraViewState? view = _view;
    if (view == null || !hasTorch) {
      return;
    }
    await view.setTorch(on);
  }

  void _attach(_ZXingCameraViewState view) => _view = view;

  void _detach(_ZXingCameraViewState view) {
    if (!identical(_view, view)) {
      return;
    }
    // The next view opens the camera this one used.
    _facing = view._scanner.value.facing;
    _view = null;
    _publish();
  }

  void _onScannerChanged() => _publish();

  _Shown get _shown => (
    hasTorch: hasTorch,
    isTorchOn: isTorchOn,
    facing: facing,
  );

  void _publish({bool force = false}) {
    final _Shown shown = _shown;
    if (force || shown != _published) {
      _published = shown;
      _notify();
    }
  }

  void _notify() {
    if (!_disposed) {
      _changes.notify();
    }
  }

  void dispose() {
    _disposed = true;
    _view = null;
    _changes.dispose();
  }

  @override
  Widget buildCameraView({required void Function(String barcode) onScan}) =>
      _ZXingCameraView(
        key: ObjectKey(this),
        controller: this,
        onScan: onScan,
      );
}

/// The camera preview. It owns the [zxing.ScannerController] and disposes it,
/// which also releases the camera, even while it is still opening.
class _ZXingCameraView extends StatefulWidget {
  const _ZXingCameraView({
    required this.controller,
    required this.onScan,
    super.key,
  });

  final _ZXingController controller;
  final void Function(String barcode) onScan;

  @override
  State<_ZXingCameraView> createState() => _ZXingCameraViewState();
}

class _ZXingCameraViewState extends State<_ZXingCameraView> {
  late final zxing.ScannerController _scanner;

  /// Whether the scanner was last asked to run.
  bool _applied = false;
  bool _applyScheduled = false;

  int _pendingSwitches = 0;
  bool _switching = false;
  DateTime? _lastScan;

  @override
  void initState() {
    super.initState();
    final _ZXingController controller = widget.controller;
    _scanner = controller._createScanner(controller._facing);
    _scanner.addListener(_onScannerChanged);
    controller._changes.addListener(_scheduleApply);
    controller._attach(this);
    _scheduleApply();
  }

  @override
  void dispose() {
    final _ZXingController controller = widget.controller;
    controller._changes.removeListener(_scheduleApply);
    controller._detach(this);
    _scanner.removeListener(_onScannerChanged);
    // Releases the camera, also if it is still opening: the scanner drops a
    // start that was stopped meanwhile.
    _scanner.dispose();
    super.dispose();
  }

  void _onScannerChanged() => widget.controller._onScannerChanged();

  /// Applies [_ZXingController.isStarted] to the scanner once per turn of the
  /// event loop: a `stop(); start();` in one turn asks the camera for
  /// nothing. The scanner itself orders opening and closing the camera and
  /// drops a start that was stopped meanwhile, so asks made one after the
  /// other cannot overlap.
  void _scheduleApply() {
    if (_applyScheduled) {
      return;
    }
    _applyScheduled = true;
    scheduleMicrotask(() {
      _applyScheduled = false;
      if (mounted) {
        _applyStarted();
      }
    });
  }

  void _applyStarted() {
    final bool wanted = widget.controller._started;
    if (wanted == _applied) {
      return;
    }
    _applied = wanted;
    unawaited(
      wanted
          ? _observe(_scanner.start(), 'starting the camera')
          : _observe(_scanner.stop(), 'stopping the camera'),
    );
  }

  Future<void> _observe(Future<void> operation, String action) async {
    try {
      await operation;
    } catch (error, stackTrace) {
      _reportError(error, stackTrace, action);
    }
  }

  /// Switches camera. Requests made before the previous one finished wait
  /// their turn: none is dropped, and each one first waits for the torch to
  /// be off.
  void requestSwitch() {
    _pendingSwitches++;
    if (!_switching) {
      unawaited(_drainSwitches());
    }
  }

  Future<void> _drainSwitches() async {
    _switching = true;
    try {
      while (_pendingSwitches > 0 && mounted) {
        _pendingSwitches--;

        try {
          if (_scanner.value.torch == zxing.TorchState.on) {
            await _scanner.setTorch(false);
            if (!mounted) {
              return;
            }
          }

          await _switchCamera();
        } catch (error, stackTrace) {
          // Queued requests are still processed.
          _reportError(error, stackTrace, 'switching the camera');
        }
      }
    } finally {
      _switching = false;
    }
  }

  /// Switches camera. If the requested camera fails to open, the scanner
  /// enters the error state without throwing. In that case, return to
  /// the camera that was previously in use and restart it.
  Future<void> _switchCamera() async {
    final zxing.CameraFacing previous = _scanner.value.facing;

    final bool wasOpen = switch (_scanner.value.status) {
      zxing.ScannerStatus.starting ||
      zxing.ScannerStatus.running ||
      zxing.ScannerStatus.paused => true,
      _ => false,
    };

    await _scanner.switchCamera();

    if (!mounted ||
        !wasOpen ||
        _scanner.value.status != zxing.ScannerStatus.error) {
      return;
    }

    final Object? error = _scanner.value.error;

    if (error != null) {
      _reportError(
        error,
        StackTrace.current,
        'switching the camera',
      );
    }

    // The scanner has closed after the failed camera switch.
    // Switching now only changes the selected facing.
    await _scanner.switchCamera(previous);

    final AppLifecycleState? app = WidgetsBinding.instance.lifecycleState;

    if (mounted &&
        widget.controller._started &&
        app != AppLifecycleState.hidden &&
        app != AppLifecycleState.paused) {
      await _scanner.start();
    }
  }

  Future<void> setTorch(bool on) async {
    if (!mounted) {
      return;
    }
    final zxing.CameraFacing facing = _scanner.value.facing;
    await _scanner.setTorch(on);
    // The scanner does not throw when the torch fails: it reports no torch.
    if (mounted &&
        _scanner.value.status == zxing.ScannerStatus.running &&
        _scanner.value.facing == facing &&
        _scanner.value.torch == zxing.TorchState.unavailable) {
      throw StateError('The camera torch could not be changed');
    }
  }

  void _onDetect(zxing.BarcodeCapture capture) {
    final String text = capture.barcode.text;
    if (text.isEmpty) {
      return;
    }
    final DateTime now = DateTime.now();
    final DateTime? last = _lastScan;
    if (last != null && now.difference(last) < _scanDelay) {
      return;
    }
    _lastScan = now;
    widget.onScan(text);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.controller._changes,
    builder: (BuildContext context, _) {
      if (!widget.controller._started) {
        return SCANNER_EMPTY_WIDGET;
      }
      return zxing.BarcodeScanner(
        key: ObjectKey(_scanner),
        controller: _scanner,
        onDetect: _onDetect,
        overlayBuilder: (BuildContext _, zxing.ScannerLayout _) =>
            const SizedBox.shrink(),
        placeholderBuilder: (BuildContext _) => SCANNER_EMPTY_WIDGET,
        pinchToZoom: false,
      );
    },
  );
}

/// Barcode scanner based on ZXing.
class _SmoothBarcodeScannerZXing extends StatefulWidget {
  const _SmoothBarcodeScannerZXing({
    required this.createScanner,
    required this.onScan,
    required this.hapticFeedback,
    required this.onCameraFlashError,
    required this.hasMoreThanOneCamera,
    required this.barcodeScannerIcon,
    required this.torchOnIcon,
    required this.torchOffIcon,
    this.toggleCameraModeTooltip,
    this.toggleFlashModeTooltip,
    this.contentPadding,
  });

  final ZXingScannerFactory createScanner;
  final Future<bool> Function(String) onScan;
  final Future<void> Function() hapticFeedback;
  final Function(BuildContext)? onCameraFlashError;
  final bool hasMoreThanOneCamera;

  final Widget barcodeScannerIcon;
  final Widget torchOnIcon;
  final Widget torchOffIcon;

  final EdgeInsetsGeometry? contentPadding;
  final String? toggleCameraModeTooltip;
  final String? toggleFlashModeTooltip;

  @override
  State<StatefulWidget> createState() => _SmoothBarcodeScannerZXingState();
}

class _SmoothBarcodeScannerZXingState
    extends State<_SmoothBarcodeScannerZXing> {
  late final _ZXingController _controller = _ZXingController(
    widget.createScanner,
  );

  @override
  void dispose() {
    // The camera view, disposed before this state, owns the scanner.
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => VisibilityDetector(
    key: const ValueKey<String>('VisibilityDetector'),
    onVisibilityChanged: (VisibilityInfo info) {
      if (!mounted) {
        return;
      }
      if (info.visibleFraction > 0) {
        _controller.start();
      } else {
        _controller.stop();
      }
    },
    child: Stack(
      children: <Widget>[
        _controller.buildCameraView(
          onScan: (String barcode) => unawaited(widget.onScan(barcode)),
        ),
        Center(
          child: SmoothBarcodeScannerVisor(
            icon: widget.barcodeScannerIcon,
            contentPadding: widget.contentPadding,
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsetsDirectional.all(
              SmoothBarcodeScannerVisor.CORNER_PADDING,
            ),
            child: ListenableBuilder(
              listenable: _controller.hasTorchState,
              builder: (BuildContext context, _) => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  if (widget.hasMoreThanOneCamera)
                    VisorButton(
                      tooltip:
                          widget.toggleCameraModeTooltip ??
                          'Switch between back and front camera',
                      onTap: () {
                        widget.hapticFeedback();
                        _controller.toggleCamera();
                      },
                      child: Icon(
                        _controller.facing == zxing.CameraFacing.front
                            ? Icons.camera_front
                            : Icons.camera_rear,
                      ),
                    )
                  else
                    SCANNER_EMPTY_WIDGET,
                  if (_controller.hasTorch)
                    VisorButton(
                      tooltip:
                          widget.toggleFlashModeTooltip ??
                          'Turn ON or OFF the flash of the camera',
                      onTap: _toggleTorch,
                      child: _controller.isTorchOn
                          ? widget.torchOnIcon
                          : widget.torchOffIcon,
                    )
                  else
                    SCANNER_EMPTY_WIDGET,
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );

  Future<void> _toggleTorch() async {
    widget.hapticFeedback();
    try {
      await _controller.setTorch(!_controller.isTorchOn);
    } catch (_) {
      if (mounted) {
        widget.onCameraFlashError?.call(context);
      }
    }
  }
}

class _Changes extends ChangeNotifier {
  void notify() => notifyListeners();
}
