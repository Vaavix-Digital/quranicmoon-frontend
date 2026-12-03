import 'package:material_ui/material_ui.dart';

/// Paints subtle concentric circular rings behind the splash logo.
class ConcentricRingsPainter extends CustomPainter {
  const ConcentricRingsPainter({
    this.ringCount = 4,
    this.ringColor = const Color(0x26FFFFFF),
  });

  final int ringCount;
  final Color ringColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.47);
    final baseRadius = size.width * 0.36;
    final step = size.width * 0.16;

    final paint = Paint()
      ..color = ringColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    for (var i = 0; i < ringCount; i++) {
      canvas.drawCircle(center, baseRadius + (step * i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant ConcentricRingsPainter oldDelegate) {
    return oldDelegate.ringCount != ringCount ||
        oldDelegate.ringColor != ringColor;
  }
}
