import 'dart:math';
import 'package:flutter/material.dart';

/// A dark, gently twinkling starfield meant to sit behind every screen.
/// Drop it at the bottom of a Stack (see main.dart's MaterialApp.builder)
/// and make sure Scaffolds above it use a transparent background so it
/// shows through.
class StarryBackground extends StatefulWidget {
  const StarryBackground({super.key});

  @override
  State<StarryBackground> createState() => _StarryBackgroundState();
}

class _Star {
  final double dx, dy, radius, phase, speed;
  _Star(this.dx, this.dy, this.radius, this.phase, this.speed);
}

class _StarryBackgroundState extends State<StarryBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  final List<_Star> _stars = [];

  @override
  void initState() {
    super.initState();
    final rand = Random(7); // fixed seed so the layout doesn't jump around
    for (int i = 0; i < 110; i++) {
      _stars.add(
        _Star(
          rand.nextDouble(),
          rand.nextDouble(),
          rand.nextDouble() * 1.6 + 0.5,
          rand.nextDouble() * pi * 2,
          rand.nextDouble() * 0.7 + 0.3,
        ),
      );
    }
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: _StarryPainter(_stars, _controller.value, isDark),
          size: Size.infinite,
        );
      },
    );
  }
}

class _StarryPainter extends CustomPainter {
  final List<_Star> stars;
  final double t;
  final bool isDark;
  _StarryPainter(this.stars, this.t, this.isDark);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final bgPaint = Paint()
      ..shader =
          (isDark
                  ? const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF04060F),
                        Color(0xFF0B1030),
                        Color(0xFF160B33),
                      ],
                    )
                  : const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFFFFFFFF),
                        Color(0xFFF3F5FF),
                        Color(0xFFEAF0FF),
                      ],
                    ))
              .createShader(rect);
    canvas.drawRect(rect, bgPaint);

    final starPaint = Paint();
    for (final star in stars) {
      final twinkle = 0.5 + 0.5 * sin((t * 2 * pi * star.speed) + star.phase);
      final baseColor = isDark
          ? Colors.white
          : const Color(0xFF9AAAD8); // soft periwinkle glitter on white
      starPaint.color = baseColor.withOpacity(
        isDark ? (0.2 + 0.7 * twinkle) : (0.25 + 0.55 * twinkle),
      );
      canvas.drawCircle(
        Offset(star.dx * size.width, star.dy * size.height),
        star.radius,
        starPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _StarryPainter oldDelegate) => true;
}
