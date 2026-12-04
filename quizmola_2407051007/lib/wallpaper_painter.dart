import 'package:flutter/material.dart';

class WallpaperPainter extends CustomPainter {
  const WallpaperPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final backgroundPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF060A12),
          Color(0xFF171D2A),
          Color(0xFF03060B),
          Color(0xFF10141D),
        ],
      ).createShader(rect);

    canvas.drawRect(rect, backgroundPaint);

    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFB5C1D0).withValues(alpha: 0.38),
          const Color(0xFF5B6575).withValues(alpha: 0.12),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width * 0.28,
            size.height * 0.52,
          ),
          radius: size.width * 0.72,
        ),
      );

    canvas.drawRect(rect, glowPaint);

    _drawShape(
      canvas,
      size,
      [
        const Offset(0.00, 0.25),
        const Offset(0.32, 0.12),
        const Offset(0.50, 0.24),
        const Offset(0.13, 0.57),
        const Offset(0.13, 0.72),
        const Offset(0.46, 0.92),
      ],
      const Color(0xFF090D14),
      30,
    );

    const shape = [
      Offset(1.08, 0.20),
      Offset(0.43, 0.49),
      Offset(0.43, 0.60),
      Offset(1.05, 0.93),
    ];

    _drawShape(
      canvas,
      size,
      shape,
      const Color(0xFF05070C),
      48,
    );

    _drawShape(
      canvas,
      size,
      shape,
      const Color(0xFF555E6B),
      7,
    );

    _drawShape(
      canvas,
      size,
      shape,
      const Color(0xFFFF4B20),
      20,
    );

    _drawShape(
      canvas,
      size,
      shape,
      const Color(0xFFFFB24A),
      5,
    );

    _drawShape(
      canvas,
      size,
      [
        const Offset(-0.08, 0.72),
        const Offset(0.18, 0.80),
        const Offset(0.48, 1.03),
      ],
      const Color(0xFF555E6B),
      12,
    );

    canvas.drawRect(
      rect,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.13),
    );
  }

  void _drawShape(
    Canvas canvas,
    Size size,
    List<Offset> points,
    Color color,
    double strokeWidth,
  ) {
    final path = Path();

    for (int i = 0; i < points.length; i++) {
      final point = Offset(
        points[i].dx * size.width,
        points[i].dy * size.height,
      );

      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(
    covariant WallpaperPainter oldDelegate,
  ) {
    return false;
  }
}