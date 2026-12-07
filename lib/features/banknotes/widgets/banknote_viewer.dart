import 'package:flutter/material.dart';
import 'package:nile_pocket/features/banknotes/banknote.dart';

/// Opens [note]'s picture full screen. Pinch or double-tap to zoom.
Future<void> openBanknoteViewer(BuildContext context, Banknote note) {
  return Navigator.of(context).push(
    PageRouteBuilder<void>(
      opaque: false,
      barrierColor: Colors.black,
      pageBuilder: (_, _, _) => BanknoteViewer(note: note),
      transitionsBuilder: (_, animation, _, child) =>
          FadeTransition(opacity: animation, child: child),
    ),
  );
}

class BanknoteViewer extends StatefulWidget {
  const BanknoteViewer({super.key, required this.note});

  final Banknote note;

  @override
  State<BanknoteViewer> createState() => _BanknoteViewerState();
}

class _BanknoteViewerState extends State<BanknoteViewer>
    with SingleTickerProviderStateMixin {
  final _transform = TransformationController();
  late final AnimationController _zoomAnim;
  Animation<Matrix4>? _zoomTween;
  TapDownDetails? _doubleTapAt;

  static const _doubleTapScale = 2.5;

  @override
  void initState() {
    super.initState();
    _zoomAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    )..addListener(() => _transform.value = _zoomTween!.value);
  }

  @override
  void dispose() {
    _zoomAnim.dispose();
    _transform.dispose();
    super.dispose();
  }

  void _onDoubleTap() {
    final zoomedIn = _transform.value.getMaxScaleOnAxis() > 1.01;
    final Matrix4 target;
    if (zoomedIn) {
      target = Matrix4.identity();
    } else {
      final p = _doubleTapAt?.localPosition ?? Offset.zero;
      target = Matrix4.identity()
        ..translate(
          -p.dx * (_doubleTapScale - 1),
          -p.dy * (_doubleTapScale - 1),
        )
        ..scale(_doubleTapScale);
    }
    _zoomTween = Matrix4Tween(
      begin: _transform.value,
      end: target,
    ).animate(CurvedAnimation(parent: _zoomAnim, curve: Curves.easeOut));
    _zoomAnim.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final note = widget.note;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text('${note.value} ${note.currency.code}'),
      ),
      extendBodyBehindAppBar: true,
      body: GestureDetector(
        onDoubleTapDown: (d) => _doubleTapAt = d,
        onDoubleTap: _onDoubleTap,
        child: InteractiveViewer(
          transformationController: _transform,
          minScale: 1,
          maxScale: 5,
          child: SizedBox.expand(
            child: Hero(
              tag: note.imagePath,
              child: Image.asset(note.imagePath, fit: BoxFit.contain),
            ),
          ),
        ),
      ),
    );
  }
}
