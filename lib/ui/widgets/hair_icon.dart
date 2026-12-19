import 'package:flutter/material.dart';

/// وش جانبي بشعر، بنفس لغة شعار التطبيق (خط رفيع 1.9).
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
      ..strokeWidth = 1.9
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // الوش في وضع جانبي: جبهة، أنف، شفة، دقن، فك
    final Path face = Path()
      ..moveTo(13.8, 4.4)
      ..cubicTo(15.6, 4.8, 16.6, 6.6, 16.7, 8.4)
      ..cubicTo(16.7, 8.9, 17.5, 9.6, 16.7, 10.0)
      ..cubicTo(16.2, 10.3, 16.6, 10.9, 16.0, 11.3)
      ..cubicTo(16.3, 11.9, 15.9, 12.4, 15.0, 12.7)
      ..cubicTo(14.0, 13.1, 12.8, 13.6, 11.9, 14.4)
      ..lineTo(11.9, 16.4);
    canvas.drawPath(face, line);

    // الشعر: كتلة فوق الراس ونازلة ورا الكتف
    final Path hair = Path()
      ..moveTo(13.8, 4.4)
      ..cubicTo(10.4, 4.4, 6.4, 6.0, 5.4, 9.6)
      ..cubicTo(4.6, 12.8, 5.6, 16.0, 6.2, 19.4)
      ..cubicTo(8.2, 19.0, 8.6, 16.6, 8.6, 14.0)
      ..cubicTo(8.6, 10.6, 9.6, 6.4, 13.8, 4.4);
    canvas.drawPath(hair, line);

    // خصلة جوّه كتلة الشعر
    final Path strand = Path()
      ..moveTo(8.6, 13.2)
      ..cubicTo(8.0, 16.0, 7.6, 17.6, 7.4, 18.8);
    canvas.drawPath(strand, line);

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
