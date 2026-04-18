import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// EarlyAlert Logo Widget — reusable across all screens.
// Concept: Academic signal / early-warning indicator with a rising graph shape.
class LogoWidget extends StatelessWidget {
  final double size;
  final bool showText;
  final bool lightMode; // true = white text (for dark backgrounds)

  const LogoWidget({
    super.key,
    this.size = 36,
    this.showText = true,
    this.lightMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _LogoMark(size: size),
        if (showText) ...[
          const SizedBox(width: 10),
          _LogoText(size: size, lightMode: lightMode),
        ],
      ],
    );
  }
}

// The icon mark — a shield with a rising signal/graph line inside
class _LogoMark extends StatelessWidget {
  final double size;
  const _LogoMark({required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _LogoMarkPainter(),
      ),
    );
  }
}

class _LogoMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // Background circle
    final bgPaint = Paint()
      ..color = AppTheme.primary
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, w, h),
        Radius.circular(w * 0.22),
      ),
      bgPaint,
    );

    // Rising graph line (signal indicator)
    final linePaint = Paint()
      ..color = Colors.white
      ..strokeWidth = w * 0.09
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(w * 0.18, h * 0.72);
    path.lineTo(w * 0.35, h * 0.52);
    path.lineTo(w * 0.52, h * 0.60);
    path.lineTo(w * 0.72, h * 0.30);

    canvas.drawPath(path, linePaint);

    // Dot at top of line (alert point)
    final dotPaint = Paint()
      ..color = const Color(0xFFFFAB91)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.72, h * 0.30), w * 0.08, dotPaint);

    // Small horizontal baseline
    final basePaint = Paint()
      ..color = Colors.white.withOpacity(0.4)
      ..strokeWidth = w * 0.05
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.18, h * 0.78),
      Offset(w * 0.82, h * 0.78),
      basePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LogoText extends StatelessWidget {
  final double size;
  final bool lightMode;
  const _LogoText({required this.size, required this.lightMode});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Early',
            style: TextStyle(
              fontSize: size * 0.58,
              fontWeight: FontWeight.w700,
              color: lightMode ? Colors.white : AppTheme.textPrimary,
              letterSpacing: -0.3,
            ),
          ),
          TextSpan(
            text: 'Alert',
            style: TextStyle(
              fontSize: size * 0.58,
              fontWeight: FontWeight.w700,
              color: AppTheme.primary,
              letterSpacing: -0.3,
            ),
          ),
        ],
      ),
    );
  }
}

// Compact logo for AppBar (icon only with text inline)
class AppBarLogo extends StatelessWidget {
  const AppBarLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(left: 4),
      child: LogoWidget(size: 30, showText: true),
    );
  }
}
