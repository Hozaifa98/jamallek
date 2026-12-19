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

/// قطرة (البشرة)، بنفس سماكة الخط.
class DropIcon extends StatelessWidget {
  final double size;
  final Color color;

  const DropIcon({super.key, required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _DropPainter(color)),
    );
  }
}

class _DropPainter extends CustomPainter {
  final Color color;

  const _DropPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 24.0);
    final Paint line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.55
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final Path drop = Path()
      ..moveTo(12, 3.6)
      ..cubicTo(9.2, 7.6, 6.6, 11.0, 6.6, 14.2)
      ..cubicTo(6.6, 17.18, 9.02, 19.6, 12, 19.6)
      ..cubicTo(14.98, 19.6, 17.4, 17.18, 17.4, 14.2)
      ..cubicTo(17.4, 11.0, 14.8, 7.6, 12, 3.6)
      ..close();
    canvas.drawPath(drop, line);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_DropPainter oldDelegate) => oldDelegate.color != color;
}

/// جسم واقف (الجسم)، بنفس سماكة الخط.
class BodyIcon extends StatelessWidget {
  final double size;
  final Color color;

  const BodyIcon({super.key, required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _BodyPainter(color)),
    );
  }
}

class _BodyPainter extends CustomPainter {
  final Color color;

  const _BodyPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 24.0);
    final Paint line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.55
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawOval(const Rect.fromLTRB(10.1, 3.5, 13.9, 7.3), line);
    canvas.drawLine(const Offset(7.2, 10.2), const Offset(16.8, 10.2), line);
    canvas.drawLine(const Offset(12, 7.9), const Offset(12, 14.6), line);
    canvas.drawLine(const Offset(12, 14.6), const Offset(9.4, 19.9), line);
    canvas.drawLine(const Offset(12, 14.6), const Offset(14.6, 19.9), line);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_BodyPainter oldDelegate) => oldDelegate.color != color;
}
