import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Full-screen loading view in the Grand Line theme: a ship bobbing on
/// moving waves, a swinging compass and the app name.
class AtriumLoadingScreen extends StatefulWidget {
  const AtriumLoadingScreen({super.key, this.message = 'Setting sail'});

  final String message;

  @override
  State<AtriumLoadingScreen> createState() => _AtriumLoadingScreenState();
}

class _AtriumLoadingScreenState extends State<AtriumLoadingScreen>
    with SingleTickerProviderStateMixin {
  static const _deepSea = Color(0xFF071A2E);
  static const _ocean = Color(0xFF0E3A5C);
  static const _parchment = Color(0xFFF2DFB0);
  static const _strawRed = Color(0xFFC62828);
  static const _gold = Color(0xFFFFC43D);

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _deepSea,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_deepSea, _ocean],
          ),
        ),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final t = _controller.value;
            final angle = t * 2 * math.pi;

            return Stack(
              children: [
                // Waves along the bottom
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 170,
                  child: CustomPaint(painter: _WavePainter(t)),
                ),

                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Compass with a swinging needle
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: _gold, width: 3),
                          color: _ocean,
                        ),
                        child: Transform.rotate(
                          angle: math.sin(angle * 2) * 0.5,
                          child: const Icon(
                            Icons.explore,
                            size: 76,
                            color: _gold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      const Text(
                        'Atrium',
                        style: TextStyle(
                          color: _parchment,
                          fontFamily: 'serif',
                          fontSize: 38,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 3,
                        ),
                      ),

                      const SizedBox(height: 6),

                      const Text(
                        'Personal Locker.',
                        style: TextStyle(
                          color: _gold,
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                        ),
                      ),

                      const SizedBox(height: 22),

                      Container(width: 70, height: 3, color: _strawRed),

                      const SizedBox(height: 18),

                      // Message with animated dots (width reserved so the
                      // text doesn't jump as dots appear)
                      SizedBox(
                        width: 190,
                        child: Text(
                          '${widget.message}${'.' * ((t * 4).floor() % 4)}',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: _parchment.withValues(alpha: 0.85),
                            fontSize: 15,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Ship bobbing on the waves
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 110,
                  child: Transform.translate(
                    offset: Offset(0, math.sin(angle) * 8),
                    child: Transform.rotate(
                      angle: math.sin(angle) * 0.08,
                      child: const Icon(
                        Icons.sailing,
                        size: 56,
                        color: _parchment,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  _WavePainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    _wave(canvas, size, const Color(0xFF145A8A), 0.55, 14, 1, 0);
    _wave(canvas, size, const Color(0xFF0E3A5C), 0.7, 12, 1.6, 2);
    _wave(canvas, size, const Color(0xFF071A2E), 0.85, 10, 2.2, 4);
  }

  void _wave(
    Canvas canvas,
    Size size,
    Color color,
    double level,
    double amplitude,
    double frequency,
    double phase,
  ) {
    final path = Path()..moveTo(0, size.height);

    for (double x = 0; x <= size.width; x += 4) {
      final y = size.height * level +
          math.sin((x / size.width) * 2 * math.pi * frequency +
                  t * 2 * math.pi +
                  phase) *
              amplitude;
      path.lineTo(x, y);
    }

    path
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_WavePainter oldDelegate) => oldDelegate.t != t;
}