import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// Habesha cross mark from the splash mockup SVG.
class HabeshaMark extends StatelessWidget {
  const HabeshaMark({
    super.key,
    this.size = 46,
    this.color = AppColors.accent,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _HabeshaMarkPainter(color: color),
    );
  }
}

class _HabeshaMarkPainter extends CustomPainter {
  _HabeshaMarkPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final sx = size.width / 100;
    final sy = size.height / 100;

    // Central cross path (viewBox 0 0 100 100)
    final cross = Path()
      ..moveTo(42 * sx, 12 * sy)
      ..lineTo(58 * sx, 12 * sy)
      ..lineTo(58 * sx, 32 * sy)
      ..lineTo(78 * sx, 32 * sy)
      ..lineTo(78 * sx, 46 * sy)
      ..lineTo(58 * sx, 46 * sy)
      ..lineTo(58 * sx, 68 * sy)
      ..lineTo(78 * sx, 68 * sy)
      ..lineTo(78 * sx, 82 * sy)
      ..lineTo(58 * sx, 82 * sy)
      ..lineTo(58 * sx, 88 * sy)
      ..lineTo(42 * sx, 88 * sy)
      ..lineTo(42 * sx, 82 * sy)
      ..lineTo(22 * sx, 82 * sy)
      ..lineTo(22 * sx, 68 * sy)
      ..lineTo(42 * sx, 68 * sy)
      ..lineTo(42 * sx, 46 * sy)
      ..lineTo(22 * sx, 46 * sy)
      ..lineTo(22 * sx, 32 * sy)
      ..lineTo(42 * sx, 32 * sy)
      ..close();
    canvas.drawPath(cross, paint);

    // Four diamond accents at cardinal points
    void diamond(double cx, double cy) {
      final half = 3 * sx;
      final d = Path()
        ..moveTo(cx, cy - half)
        ..lineTo(cx + half, cy)
        ..lineTo(cx, cy + half)
        ..lineTo(cx - half, cy)
        ..close();
      canvas.drawPath(d, paint);
    }

    diamond(50 * sx, 1 * sy);
    diamond(50 * sx, 99 * sy);
    diamond(1 * sx, 50 * sy);
    diamond(99 * sx, 50 * sy);
  }

  @override
  bool shouldRepaint(covariant _HabeshaMarkPainter oldDelegate) =>
      oldDelegate.color != color;
}
