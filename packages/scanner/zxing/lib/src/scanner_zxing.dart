import 'dart:async';
import 'dart:math' as math;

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

/// Elapsed time of a monotonic clock, unlike [DateTime.now] not moved by a
/// change of the wall clock. Only tests replace the default.
typedef ZXingElapsed = Duration Function();

final Stopwatch _monotonicClock = Stopwatch()..start();

Duration _monotonicElapsed() => _monotonicClock.elapsed;

/// Creates the camera scanner of a camera view, opening [facing]. Only tests
/// replace the default.
typedef ZXingScannerFactory = zxing.ScannerController Function(
  zxing.CameraFacing facing,
);

zxing.ScannerController _newScanner(zxing.CameraFacing facing) =>
    zxing.ScannerController(
      formats: _formats,
      detection: zxing.DetectionMode.continuous,
      // Previously `cropPercent: 0`: the whole frame is decoded. The camera
      // view gives the preview the frame's shape (see [_frameFill]), as
      // this window is only the visible part of it.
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
  const ScannerZXing({
    this.createScanner = _newScanner,
    this.elapsed = _monotonicElapsed,
  });

  final ZXingScannerFactory createScanner;
  final ZXingElapsed elapsed;

  @override
  String getType() => 'ZXing';

  @override
  CustomScannerController getController() =>
      _ZXingController(createScanner, elapsed);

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
      elapsed: elapsed,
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
typedef _Shown = ({bool hasTorch, bool isTorchOn, zxing.CameraFacing facing});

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
  _ZXingController(this._createScanner, this._elapsed);

  final ZXingScannerFactory _createScanner;
  final ZXingElapsed _elapsed;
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

  _Shown get _shown =>
      (hasTorch: hasTorch, isTorchOn: isTorchOn, facing: facing);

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
      _ZXingCameraView(key: ObjectKey(this), controller: this, onScan: onScan);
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

class _ZXingCameraViewState extends State<_ZXingCameraView>
    with WidgetsBindingObserver {
  /// Owned by this state, which disposes it. Replaced when a failed attempt
  /// to turn the torch on has left its torch choice behind (see
  /// [_replaceScanner]).
  late zxing.ScannerController _scanner;

  /// Whether the scanner was last asked to run.
  bool _applied = false;
  bool _applyScheduled = false;

  /// Bumped by every start and stop request: a stop that waited for the
  /// torch gives way to a later request.
  int _lifecycleRequest = 0;

  /// Whether the torch was asked to be on since it was last asked to be off.
  bool _torchRequested = false;

  /// Counts torch requests: only the last one reports a failure, as the
  /// torch state it checks is the outcome of the last request.
  int _torchRequests = 0;

  /// The camera that was in use must open again once the app returns.
  bool _restartPending = false;

  /// A new scanner is replacing [_scanner]: it is created once the old one
  /// has closed its camera and is disposed, and nothing starts, or shows the
  /// preview of, a scanner meanwhile. [_replacement] ends with it.
  bool _replacing = false;
  Completer<void>? _replacement;

  int _pendingSwitches = 0;
  bool _switching = false;
  Duration? _lastScan;

  @override
  void initState() {
    super.initState();
    final _ZXingController controller = widget.controller;
    _scanner = controller._createScanner(controller._facing);
    _scanner.addListener(_onScannerChanged);
    controller._changes.addListener(_scheduleApply);
    controller._attach(this);
    WidgetsBinding.instance.addObserver(this);
    _scheduleApply();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    final _ZXingController controller = widget.controller;
    controller._changes.removeListener(_scheduleApply);
    controller._detach(this);
    _scanner.removeListener(_onScannerChanged);
    // Releases the camera, also if it is still opening: the scanner drops a
    // start that was stopped meanwhile. A scanner being replaced is disposed
    // by [_replaceScanner], once its camera is closed.
    if (!_replacing) {
      _scanner.dispose();
    }
    super.dispose();
  }

  void _onScannerChanged() => widget.controller._onScannerChanged();

  bool get _inBackground {
    final AppLifecycleState? app = WidgetsBinding.instance.lifecycleState;
    return app == AppLifecycleState.hidden || app == AppLifecycleState.paused;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Opened by [_replaceScanner] if a scanner is being replaced.
    if (!_restartPending ||
        !mounted ||
        _replacing ||
        (state != AppLifecycleState.resumed &&
            state != AppLifecycleState.inactive)) {
      return;
    }
    _restartPending = false;
    if (widget.controller._started) {
      // Ignored by the scanner if it already starts or runs.
      unawaited(_observe(_scanner.start(), 'starting the camera'));
    }
  }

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
    final int request = ++_lifecycleRequest;
    if (wanted) {
      // Started by [_replaceScanner] if a scanner is being replaced.
      if (!_replacing) {
        unawaited(_observe(_scanner.start(), 'starting the camera'));
      }
    } else {
      _restartPending = false;
      unawaited(_observe(_stopCamera(request), 'stopping the camera'));
    }
  }

  /// The scanner keeps the torch choice across a stop: turned off first, the
  /// next start does not light it again.
  Future<void> _stopCamera(int request) async {
    if (_torchNeedsOff) {
      await _turnTorchOff('turning the torch off');
    }
    // Disposed, or started or stopped again meanwhile.
    if (!mounted || request != _lifecycleRequest) {
      return;
    }
    if (!_replacing) {
      await _scanner.stop();
    }
  }

  /// Whether the torch is, or is about to be, lit. Checked before awaiting
  /// [_turnTorchOff], which would otherwise delay what follows by a turn.
  bool get _torchNeedsOff {
    final zxing.TorchState torch = _scanner.value.torch;
    return torch != zxing.TorchState.unavailable &&
        (torch == zxing.TorchState.on || _torchRequested);
  }

  Future<void> _turnTorchOff(String action) async {
    try {
      await setTorch(false);
    } catch (error, stackTrace) {
      _reportError(error, stackTrace, action);
    }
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

        // Waits for the new scanner, which takes the switches from here.
        final Completer<void>? replacement = _replacement;
        if (replacement != null) {
          await replacement.future;
          if (!mounted) {
            return;
          }
        }

        try {
          if (_torchNeedsOff) {
            await _turnTorchOff('turning the torch off before switching');
            if (!mounted) {
              return;
            }
            final Completer<void>? pendingReplacement = _replacement;
            if (pendingReplacement != null) {
              await pendingReplacement.future;
              if (!mounted) {
                return;
              }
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
    final zxing.ScannerController scanner = _scanner;
    final zxing.CameraFacing previous = scanner.value.facing;

    final bool wasOpen = switch (scanner.value.status) {
      zxing.ScannerStatus.starting ||
      zxing.ScannerStatus.running ||
      zxing.ScannerStatus.paused => true,
      _ => false,
    };

    await scanner.switchCamera();

    if (!mounted ||
        !identical(scanner, _scanner) ||
        !wasOpen ||
        scanner.value.status != zxing.ScannerStatus.error) {
      return;
    }

    final Object? error = scanner.value.error;

    if (error != null) {
      _reportError(error, StackTrace.current, 'switching the camera');
    }

    // The scanner has closed after the failed camera switch.
    // Switching now only changes the selected facing.
    await scanner.switchCamera(previous);

    if (!mounted ||
        !identical(scanner, _scanner) ||
        !widget.controller._started) {
      return;
    }
    if (_inBackground) {
      // Opened by [didChangeAppLifecycleState] when the app returns.
      _restartPending = true;
      return;
    }
    await scanner.start();
  }

  Future<void> setTorch(bool on) async {
    if (!mounted || _replacing) {
      return;
    }
    _torchRequested = on;
    final int request = ++_torchRequests;
    final zxing.ScannerController scanner = _scanner;
    final zxing.CameraFacing facing = scanner.value.facing;
    await scanner.setTorch(on);
    // Disposed, or the scanner was replaced meanwhile.
    if (!mounted || _replacing || !identical(scanner, _scanner)) {
      return;
    }
    if (scanner.value.torch == zxing.TorchState.unavailable) {
      _torchRequested = false;
    }
    // A later request decides the outcome.
    if (request != _torchRequests) {
      return;
    }
    // The scanner does not throw when the torch fails: it reports no torch.
    if (scanner.value.status == zxing.ScannerStatus.running &&
        scanner.value.facing == facing &&
        scanner.value.torch == zxing.TorchState.unavailable) {
      if (on) {
        unawaited(_replaceScanner());
      }
      throw StateError('The camera torch could not be changed');
    }
  }

  /// The scanner keeps its torch choice, also when turning the torch on
  /// failed, and lights the torch at its next start. It cannot be reset (the
  /// scanner ignores a torch request while it has no torch), so a new scanner
  /// takes its place, on the same camera.
  ///
  /// In order: the preview is removed and the old scanner closes its camera
  /// and is disposed (it is not used after that); only then is the new scanner
  /// created, shown and, if the controller still runs and the app is in the
  /// foreground, started. Nothing else starts a scanner meanwhile.
  Future<void> _replaceScanner() async {
    if (_replacing) {
      return;
    }
    final Completer<void> done = Completer<void>();
    final zxing.ScannerController failed = _scanner;
    final zxing.CameraFacing facing = failed.value.facing;
    _replacement = done;
    _torchRequested = false;
    setState(() => _replacing = true);
    try {
      await _observe(failed.stop(), 'stopping the camera');
      failed.removeListener(_onScannerChanged);
      failed.dispose();
      if (!mounted) {
        return;
      }

      final zxing.ScannerController fresh = widget.controller._createScanner(
        facing,
      );
      fresh.addListener(_onScannerChanged);
      setState(() {
        _scanner = fresh;
        _replacing = false;
      });
      widget.controller._onScannerChanged();

      if (!widget.controller._started) {
        return;
      }
      if (_inBackground) {
        // Opened by [didChangeAppLifecycleState] when the app returns.
        _restartPending = true;
        return;
      }
      _restartPending = false;
      unawaited(_observe(fresh.start(), 'starting the camera'));
    } finally {
      _replacement = null;
      done.complete();
    }
  }

  void _onDetect(zxing.BarcodeCapture capture) {
    final String text = capture.barcode.text;
    if (text.isEmpty) {
      return;
    }
    final Duration now = widget.controller._elapsed();
    final Duration? last = _lastScan;
    if (last != null && now - last < _scanDelay) {
      return;
    }
    _lastScan = now;
    widget.onScan(text);
  }

  /// The frame's shape, as small as it can be while covering [view]: with
  /// [BoxFit.cover] it shows the whole camera frame.
  ///
  /// [zxing.ScanWindow.full] is the whole *visible* preview, so the scanner
  /// decodes only what [BoxFit.cover] leaves visible. Given this size and
  /// clipped to [view], the picture looks the same, and all of it is decoded.
  Size? _frameFill(Size view, zxing.ScannerState state) {
    final Size? preview = state.previewSize;
    final bool open =
        state.status == zxing.ScannerStatus.running ||
        state.status == zxing.ScannerStatus.paused;
    if (!open ||
        preview == null ||
        preview.isEmpty ||
        !view.isFinite ||
        view.isEmpty) {
      return null;
    }
    final double scale = math.max(
      view.width / preview.width,
      view.height / preview.height,
    );
    return Size(preview.width * scale, preview.height * scale);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.controller._changes,
    builder: (BuildContext context, _) {
      if (!widget.controller._started || _replacing) {
        return SCANNER_EMPTY_WIDGET;
      }
      return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) =>
            ValueListenableBuilder<zxing.ScannerState>(
              valueListenable: _scanner,
              builder: (BuildContext context, zxing.ScannerState state, _) {
                final Size? fill = _frameFill(constraints.biggest, state);
                return ClipRect(
                  child: OverflowBox(
                    minWidth: fill?.width,
                    maxWidth: fill?.width,
                    minHeight: fill?.height,
                    maxHeight: fill?.height,
                    child: zxing.BarcodeScanner(
                      key: ObjectKey(_scanner),
                      controller: _scanner,
                      onDetect: _onDetect,
                      overlayBuilder: (BuildContext _, zxing.ScannerLayout _) =>
                          const SizedBox.shrink(),
                      placeholderBuilder: (BuildContext _) =>
                          SCANNER_EMPTY_WIDGET,
                      pinchToZoom: false,
                    ),
                  ),
                );
              },
            ),
      );
    },
  );
}

/// Barcode scanner based on ZXing.
class _SmoothBarcodeScannerZXing extends StatefulWidget {
  const _SmoothBarcodeScannerZXing({
    required this.createScanner,
    required this.elapsed,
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
  final ZXingElapsed elapsed;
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
    widget.elapsed,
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
