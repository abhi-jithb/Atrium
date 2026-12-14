
import 'dart:async';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class SpriteAnimation extends StatefulWidget {
  const SpriteAnimation({
    super.key,
    required this.imagePath,
    this.width = 140,
    this.height = 140,
    this.columns = 8,
    this.rows = 7,
    this.startFrame = 0,
    this.frameCount = 7,
    this.fps = 8,
  });

  final String imagePath;
  final double width;
  final double height;
  final int columns;
  final int rows;
  final int startFrame;
  final int frameCount;
  final int fps;

  @override
  State<SpriteAnimation> createState() => _SpriteAnimationState();
}

class _SpriteAnimationState extends State<SpriteAnimation>
    with SingleTickerProviderStateMixin {
  ui.Image? _image;
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(
        milliseconds: (widget.frameCount * 1000 / widget.fps).round(),
      ),
    )..repeat();

    _loadImage();
  }

  Future<void> _loadImage() async {
    final data = await rootBundle.load(widget.imagePath);
    final codec = await ui.instantiateImageCodec(
      data.buffer.asUint8List(),
    );
    final frame = await codec.getNextFrame();

    if (!mounted) {
      frame.image.dispose();
      return;
    }

    setState(() {
      _image = frame.image;
    });

    codec.dispose();
  }

  @override
  void dispose() {
    _controller.dispose();
    _image?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final image = _image;

    if (image == null) {
      return SizedBox(width: widget.width, height: widget.height);
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final currentFrame =
              (widget.startFrame +
                      (_controller.value * widget.frameCount).floor())
                  .clamp(
                    widget.startFrame,
                    widget.startFrame + widget.frameCount - 1,
                  );

          return CustomPaint(
            painter: _SpritePainter(
              image: image,
              columns: widget.columns,
              rows: widget.rows,
              frameIndex: currentFrame,
            ),
          );
        },
      ),
    );
  }
}

class _SpritePainter extends CustomPainter {
  const _SpritePainter({
    required this.image,
    required this.columns,
    required this.rows,
    required this.frameIndex,
  });

  final ui.Image image;
  final int columns;
  final int rows;
  final int frameIndex;

  @override
  void paint(Canvas canvas, Size size) {
    final frameWidth = image.width / columns;
    final frameHeight = image.height / rows;

    final column = frameIndex % columns;
    final row = frameIndex ~/ columns;

    // Slight inset avoids drawing the grid lines between cells.
    final source = Rect.fromLTWH(
      column * frameWidth + frameWidth * 0.025,
      row * frameHeight + frameHeight * 0.025,
      frameWidth * 0.95,
      frameHeight * 0.95,
    );

    final destination = Rect.fromLTWH(
      0,
      0,
      size.width,
      size.height,
    );

    final paint = Paint()
      ..filterQuality = FilterQuality.none;

    canvas.drawImageRect(
      image,
      source,
      destination,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _SpritePainter oldDelegate) {
    return oldDelegate.frameIndex != frameIndex ||
        oldDelegate.image != image;
  }
}
