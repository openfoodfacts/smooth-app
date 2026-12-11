import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:scanner_shared/scanner_shared.dart';

class MLKitScannerController implements CustomScannerController {
  MLKitScannerController(this._controller)
    : _torchState = ScannerTorchState(),
      _availableCamerasState = AvailableCamerasState(),
      _cameraFacingState = CameraFacingState();

  final MobileScannerController _controller;
  final ScannerTorchState _torchState;
  final AvailableCamerasState _availableCamerasState;
  final CameraFacingState _cameraFacingState;

  Future<void> _pendingTransition = Future<void>.value();
  Future<void>? _disposeFuture;

  bool _isStarted = false;
  bool _isStarting = false;
  bool _isClosing = false;
  bool _isClosed = false;
  bool _isDisposed = false;

  Future<void> _enqueueTransition(Future<void> Function() action) {
    final Future<void> next = _pendingTransition
        .catchError((Object _) {})
        .then((_) => action());
    _pendingTransition = next;
    return next;
  }

  @override
  Future<void> start() {
    return _enqueueTransition(() async {
      if (_isDisposed || _isStarted) {
        return;
      }

      _isStarting = true;
      _isClosed = false;
      try {
        _controller.removeListener(_onControllerChanged);
        _controller.addListener(_onControllerChanged);
        await _controller.start();
        if (_isDisposed) {
          _controller.removeListener(_onControllerChanged);
          return;
        }
        _isStarted = true;

        if (isTorchOn) {
          // Slight delay, because it doesn't always work if called immediately
          Future<void>.delayed(const Duration(milliseconds: 250), () {
            if (isStarted && !_isDisposed) {
              turnTorchOn();
            }
          });
        }
      } catch (_) {
        if (!_isDisposed) {
          _controller.removeListener(_onControllerChanged);
        }
      } finally {
        _isStarting = false;
      }
    });
  }

  @override
  void onPause() {
    _isStarted = false;
    _isStarting = false;
    _isClosing = false;
    _isClosed = false;
  }

  void _onControllerChanged() {
    _availableCamerasState.value = _controller.value.availableCameras ?? 0;
    _cameraFacingState.value = _controller.facing;
    _torchState.value = _controller.value.torchState;
  }

  MobileScannerController get controller => _controller;

  @override
  bool get isStarted => _isStarted;

  bool get isStarting => _isStarting;

  bool get isClosing => _isClosing;

  bool get isClosed => _isClosed;

  bool get isDisposed => _isDisposed;

  @override
  Future<void> stop() {
    return _enqueueTransition(() async {
      if (_isDisposed || _isClosed) {
        return;
      }

      _isClosing = true;
      _isStarted = false;
      try {
        await _controller.stop();
        _isClosed = true;
      } catch (_) {
      } finally {
        if (!_isDisposed) {
          _controller.removeListener(_onControllerChanged);
        }
        _isClosing = false;
      }
    });
  }

  @override
  bool get hasTorch => _torchState.value != null;

  @override
  ValueNotifier<TorchState?> get hasTorchState => _torchState;

  // ugly
  @override
  bool get isTorchOn => _torchState.value == TorchState.on;

  @override
  void turnTorchOff() {
    if (_isDisposed) {
      return;
    }
    if (isTorchOn) {
      unawaited(_controller.toggleTorch());
    }
  }

  @override
  void turnTorchOn() {
    if (_isDisposed) {
      return;
    }
    if (!isTorchOn) {
      unawaited(_controller.toggleTorch());
    }
  }

  void toggleTorch() {
    if (isTorchOn) {
      turnTorchOff();
    } else {
      turnTorchOn();
    }
  }

  ValueNotifier<int> get availableCameras => _availableCamerasState;

  ValueNotifier<CameraFacing> get cameraFacing => _cameraFacingState;

  @override
  void toggleCamera() {
    if (_isDisposed) {
      return;
    }
    _controller.switchCamera();
    if (_controller.facing == CameraFacing.front) {
      _torchState.value = null;
      _cameraFacingState.value = CameraFacing.front;
    } else if (_controller.facing == CameraFacing.front) {
      _torchState.value = TorchState.off;
      _cameraFacingState.value = CameraFacing.back;
    }
  }

  Future<void> dispose() {
    if (_disposeFuture != null) {
      return _disposeFuture!;
    }

    _isDisposed = true;
    _disposeFuture = _enqueueTransition(() async {
      _isStarting = false;
      _isClosing = false;
      _isStarted = false;
      _isClosed = true;
      try {
        _controller.removeListener(_onControllerChanged);
      } catch (_) {}
      try {
        await _controller.dispose();
      } catch (_) {}
    });
    return _disposeFuture!;
  }

  @override
  Widget buildCameraView({required void Function(String barcode) onScan}) =>
      MobileScanner(
        controller: _controller,
        placeholderBuilder: (_) =>
            const SizedBox.expand(child: ColoredBox(color: Colors.black)),
        onDetect: (BarcodeCapture capture) {
          final String? value = capture.barcodes.firstOrNull?.rawValue;
          if (value != null) {
            onScan(value);
          }
        },
      );
}

class ScannerTorchState extends ValueNotifier<TorchState?> {
  ScannerTorchState({TorchState? value}) : super(value);
}

class AvailableCamerasState extends ValueNotifier<int> {
  AvailableCamerasState() : super(0);
}

class CameraFacingState extends ValueNotifier<CameraFacing> {
  CameraFacingState() : super(CameraFacing.back);
}
