import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:scanner_ml_kit/src/mobile_scanner_controller.dart';
import 'package:scanner_shared/scanner_shared.dart';
import 'package:visibility_detector/visibility_detector.dart';

const List<BarcodeFormat> _barcodeFormats = <BarcodeFormat>[
  BarcodeFormat.code39,
  BarcodeFormat.code93,
  BarcodeFormat.code128,
  BarcodeFormat.ean8,
  BarcodeFormat.ean13,
  BarcodeFormat.itf14,
  BarcodeFormat.upcA,
  BarcodeFormat.upcE,
  // 2D formats for GS1 Sunrise 2027
  BarcodeFormat.dataMatrix,
  BarcodeFormat.qrCode,
];

/// Scanner implementation using ML Kit
class ScannerMLKit extends Scanner {
  const ScannerMLKit();

  @override
  String getType() => 'ML Kit';

  @override
  CustomScannerController getController() => MLKitScannerController(
    MobileScannerController(autoStart: false, formats: _barcodeFormats),
  );

  @override
  Future<bool> hasCamera({required bool front}) async =>
      (await MobileScannerPlatform.instance.getSupportedLenses(
        facing: front ? CameraFacing.front : CameraFacing.back,
      )).isNotEmpty;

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
    return _SmoothBarcodeScannerMLKit(
      onScan: onScan,
      hapticFeedback: hapticFeedback,
      trackCustomEvent: trackCustomEvent,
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

/// Barcode scanner based on MLKit.
class _SmoothBarcodeScannerMLKit extends StatefulWidget {
  const _SmoothBarcodeScannerMLKit({
    required this.onScan,
    required this.hapticFeedback,
    required this.trackCustomEvent,
    required this.onCameraFlashError,
    required this.hasMoreThanOneCamera,
    required this.barcodeScannerIcon,
    required this.torchOnIcon,
    required this.torchOffIcon,
    this.toggleCameraModeTooltip,
    this.toggleFlashModeTooltip,
    this.contentPadding,
  });

  final Future<bool> Function(String) onScan;
  final Future<void> Function() hapticFeedback;

  final Function(
    String msg,
    String category, {
    int? eventValue,
    String? barcode,
  })
  trackCustomEvent;
  final Function(BuildContext)? onCameraFlashError;
  final bool hasMoreThanOneCamera;

  final Widget barcodeScannerIcon;
  final Widget torchOnIcon;
  final Widget torchOffIcon;

  final EdgeInsetsGeometry? contentPadding;
  final String? toggleCameraModeTooltip;
  final String? toggleFlashModeTooltip;

  @override
  State<StatefulWidget> createState() => _SmoothBarcodeScannerMLKitState();
}

class _SmoothBarcodeScannerMLKitState extends State<_SmoothBarcodeScannerMLKit>
    with SingleTickerProviderStateMixin {
  static const ValueKey<String> _visibilityKey = ValueKey<String>(
    'VisibilityDetector',
  );

  late MLKitScannerController _cameraController;
  late final AppLifecycleListener _lifecycleListener;
  bool _screenVisible = false;
  late bool _isAppResumed;

  @override
  void initState() {
    super.initState();

    final AppLifecycleState? lifecycleState =
        WidgetsBinding.instance.lifecycleState;
    _isAppResumed =
        lifecycleState == null || lifecycleState == AppLifecycleState.resumed;

    _cameraController = MLKitScannerController(
      MobileScannerController(
        autoStart: false,
        torchEnabled: false,
        formats: _barcodeFormats,
        facing: CameraFacing.back,
        detectionSpeed: DetectionSpeed.normal,
        detectionTimeoutMs: 250,
        // to be raised in order to avoid crashes
        returnImage: false,
      ),
    );
    _lifecycleListener = AppLifecycleListener(
      onPause: _onPause,
      onHide: _onPause,
      onDetach: _onPause,
      onResume: _onResume,
    );
  }

  void _onResume() {
    _isAppResumed = true;
    _updateCameraState();
  }

  void _onPause() {
    _isAppResumed = false;
    _updateCameraState();
  }

  void _updateCameraState() {
    if (!mounted) {
      return;
    }

    if (_screenVisible && _isAppResumed) {
      unawaited(_cameraController.start());
    } else {
      unawaited(_cameraController.stop());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Provider<MLKitScannerController>.value(
      value: _cameraController,
      child: VisibilityDetector(
        key: _visibilityKey,
        onVisibilityChanged: (VisibilityInfo info) {
          if (!mounted) {
            return;
          }
          _screenVisible = info.visibleFraction > 0;
          _updateCameraState();
        },
        child: Stack(
          children: <Widget>[
            MobileScanner(
              controller: _cameraController.controller,
              fit: BoxFit.cover,
              errorBuilder: (_, _) => SCANNER_EMPTY_WIDGET,
              onDetect: (BarcodeCapture capture) async {
                for (final Barcode barcode in capture.barcodes) {
                  final String? string = barcode.displayValue;
                  if (string != null) {
                    await widget.onScan(string);
                  }
                }
              },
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    _ToggleCameraIcon(
                      toggleCameraModeTooltip: widget.toggleCameraModeTooltip,
                      hapticFeedback: widget.hapticFeedback,
                    ),
                    _TorchIcon(
                      torchOnIcon: widget.torchOnIcon,
                      torchOffIcon: widget.torchOffIcon,
                      toggleFlashModeTooltip: widget.toggleFlashModeTooltip,
                      hapticFeedback: widget.hapticFeedback,
                      onCameraFlashError: widget.onCameraFlashError,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _lifecycleListener.dispose();
    unawaited(_cameraController.dispose());
    super.dispose();
  }
}

class _TorchIcon extends StatefulWidget {
  const _TorchIcon({
    required this.hapticFeedback,
    required this.onCameraFlashError,
    required this.torchOnIcon,
    required this.torchOffIcon,
    this.toggleFlashModeTooltip,
  });

  final Widget torchOnIcon;
  final Widget torchOffIcon;

  final String? toggleFlashModeTooltip;
  final Future<void> Function() hapticFeedback;
  final Function(BuildContext)? onCameraFlashError;

  @override
  State<_TorchIcon> createState() => _TorchIconState();
}

class _TorchIconState extends State<_TorchIcon> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TorchState?>(
      valueListenable: context.watch<MLKitScannerController>().hasTorchState,
      builder: (BuildContext context, TorchState? hasTorch, _) {
        if (hasTorch == null) {
          return SCANNER_EMPTY_WIDGET;
        }

        final MLKitScannerController controller = context
            .watch<MLKitScannerController>();
        final bool isTorchOn = controller.isTorchOn;

        return VisorButton(
          tooltip:
              widget.toggleFlashModeTooltip ??
              'Turn ON or OFF the flash of the camera',
          onTap: () async {
            widget.hapticFeedback.call();

            try {
              context.read<MLKitScannerController>().toggleTorch();
            } catch (err) {
              if (context.mounted) {
                widget.onCameraFlashError?.call(context);
              }
            }
          },
          child: switch (isTorchOn) {
            true => widget.torchOnIcon,
            false => widget.torchOffIcon,
          },
        );
      },
    );
  }
}

class _ToggleCameraIcon extends StatelessWidget {
  const _ToggleCameraIcon({
    required this.hapticFeedback,
    this.toggleCameraModeTooltip,
  });

  final Future<void> Function() hapticFeedback;
  final String? toggleCameraModeTooltip;

  @override
  Widget build(BuildContext context) {
    final MLKitScannerController controller = context
        .watch<MLKitScannerController>();

    return ValueListenableBuilder<int>(
      valueListenable: controller.availableCameras,
      builder: (BuildContext context, int cameras, _) {
        if (cameras <= 1) {
          return SCANNER_EMPTY_WIDGET;
        }

        return VisorButton(
          onTap: () async {
            hapticFeedback.call();
            controller.toggleCamera();
          },
          tooltip:
              toggleCameraModeTooltip ?? 'Switch between back and front camera',
          child: ValueListenableBuilder<CameraFacing>(
            valueListenable: controller.cameraFacing,
            builder: (BuildContext context, CameraFacing state, Widget? child) {
              return switch (state) {
                CameraFacing.front => const Icon(Icons.camera_front),
                CameraFacing.back => const Icon(Icons.camera_rear),
                CameraFacing.external => const Icon(Icons.camera_alt),
                CameraFacing.unknown => const Icon(Icons.camera_alt),
              };
            },
          ),
        );
      },
    );
  }
}
