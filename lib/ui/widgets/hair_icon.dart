import 'package:flutter/material.dart';

/// وش بشعر، بنفس سماكة خطوط أيقونات ماتيريال (خط رفيع).
class HairIcon extends StatelessWidget {
  final double size;
  final Color color;

  const HairIcon({super.key, required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _HairPainter(color)),
    );
  }
}

class _HairPainter extends CustomPainter {
  final Color color;

  const _HairPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.width / 24.0;
    canvas.save();
    canvas.scale(s);

    final Paint line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.55
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // الوش
    canvas.drawOval(const Rect.fromLTRB(8.3, 9.4, 15.7, 18.4), line);

    // الشعر: قوس من فوق ونازل على الجانبين
    final Path hair = Path()
      ..moveTo(6.0, 17.4)
      ..cubicTo(5.3, 9.4, 7.9, 3.0, 12, 3.0)
      ..cubicTo(16.1, 3.0, 18.7, 9.4, 18.0, 17.4);
    canvas.drawPath(hair, line);

    // خط الشعر فوق الجبهة
    final Path fringe = Path()
      ..moveTo(8.2, 8.9)
      ..cubicTo(10.3, 7.0, 13.7, 7.0, 15.8, 8.9);
    canvas.drawPath(fringe, line);

    // العينين
    final Paint dot = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawCircle(const Offset(10.6, 13.65), 0.45, dot);
    canvas.drawCircle(const Offset(13.4, 13.65), 0.45, dot);

    canvas.restore();
  }

  @override
  bool shouldRepaint(_HairPainter oldDelegate) => oldDelegate.color != color;
}
