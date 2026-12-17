import 'package:material_ui/material_ui.dart';

/// Custom barcode-in-brackets icon matching Dukkani's scanner mockups.
class DukkaniBarcodeIcon extends StatelessWidget {
  const DukkaniBarcodeIcon({
    this.size = 24,
    this.color,
    super.key,
  });

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final resolvedColor = color ?? IconTheme.of(context).color ?? Colors.black;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _BarcodePainter(color: resolvedColor),
      ),
    );
  }
}

class _BarcodePainter extends CustomPainter {
  const _BarcodePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.085
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;
    final inset = w * 0.1;
    final corner = w * 0.24;

    // Top-left bracket
    final tl = Path()
      ..moveTo(inset, inset + corner)
      ..lineTo(inset, inset + corner * 0.35)
      ..quadraticBezierTo(inset, inset, inset + corner * 0.35, inset)
      ..lineTo(inset + corner, inset);
    canvas.drawPath(tl, paint);

    // Top-right bracket
    final tr = Path()
      ..moveTo(w - inset - corner, inset)
      ..lineTo(w - inset - corner * 0.35, inset)
      ..quadraticBezierTo(w - inset, inset, w - inset, inset + corner * 0.35)
      ..lineTo(w - inset, inset + corner);
    canvas.drawPath(tr, paint);

    // Bottom-left bracket
    final bl = Path()
      ..moveTo(inset, h - inset - corner)
      ..lineTo(inset, h - inset - corner * 0.35)
      ..quadraticBezierTo(inset, h - inset, inset + corner * 0.35, h - inset)
      ..lineTo(inset + corner, h - inset);
    canvas.drawPath(bl, paint);

    // Bottom-right bracket
    final br = Path()
      ..moveTo(w - inset - corner, h - inset)
      ..lineTo(w - inset - corner * 0.35, h - inset)
      ..quadraticBezierTo(
          w - inset, h - inset, w - inset, h - inset - corner * 0.35)
      ..lineTo(w - inset, h - inset - corner);
    canvas.drawPath(br, paint);

    // Three vertical barcode bars
    final barTop = h * 0.32;
    final barBottom = h * 0.68;
    canvas.drawLine(Offset(w * 0.34, barTop), Offset(w * 0.34, barBottom), paint);
    canvas.drawLine(
      Offset(w * 0.50, barTop - h * 0.04),
      Offset(w * 0.50, barBottom + h * 0.04),
      paint,
    );
    canvas.drawLine(Offset(w * 0.66, barTop), Offset(w * 0.66, barBottom), paint);
  }

  @override
  bool shouldRepaint(covariant _BarcodePainter oldDelegate) =>
      oldDelegate.color != color;
}
