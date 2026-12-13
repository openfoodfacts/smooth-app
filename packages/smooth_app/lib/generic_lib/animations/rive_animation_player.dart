import 'package:material_ui/material_ui.dart';
import 'package:rive/rive.dart';

class RiveAnimationPlayer extends StatefulWidget {
  const RiveAnimationPlayer(
    this.path, {

    required this.artboard,
    this.size,
    super.key,
  });

  final String path;
  final String artboard;
  final Size? size;

  @override
  State<RiveAnimationPlayer> createState() => _RiveAnimationPlayerState();
}

class _RiveAnimationPlayerState extends State<RiveAnimationPlayer> {
  /// Null until the animation is loaded.
  File? _file;
  RiveWidgetController? _controller;

  @override
  void initState() {
    super.initState();
    initRive();
  }

  Future<void> initRive() async {
    final File file = (await File.asset(
      widget.path,
      riveFactory: Factory.flutter,
    ))!;
    if (!mounted) {
      // The widget was removed while the file was loading.
      file.dispose();
      return;
    }
    setState(() {
      _file = file;
      _controller = RiveWidgetController(file);
    });
  }

  @override
  Widget build(BuildContext context) {
    final Widget child;
    final RiveWidgetController? controller = _controller;
    if (controller == null) {
      child = const Center(child: CircularProgressIndicator.adaptive());
    } else {
      child = RiveWidget(controller: controller, fit: Fit.cover);
    }

    return SizedBox.fromSize(size: widget.size, child: child);
  }

  @override
  void dispose() {
    _controller?.dispose();
    _file?.dispose();
    super.dispose();
  }
}
