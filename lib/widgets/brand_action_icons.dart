import 'package:material_ui/material_ui.dart';

class PdfBrandIcon extends StatelessWidget {
  const PdfBrandIcon({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFEF4444),
        borderRadius: BorderRadius.circular(5),
      ),
      child: const Text(
        'PDF',
        style: TextStyle(
          color: Colors.white,
          fontSize: 7.5,
          fontWeight: FontWeight.w900,
          letterSpacing: -0.3,
        ),
      ),
    );
  }
}

class ProjectsBrandIcon extends StatelessWidget {
  const ProjectsBrandIcon({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFF59E0B).withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          color: const Color(0xFFF59E0B).withValues(alpha: 0.5),
        ),
      ),
      child: Icon(
        Icons.folder_rounded,
        size: size * 0.72,
        color: const Color(0xFFFBBF24),
      ),
    );
  }
}

class GitHubBrandIcon extends StatelessWidget {
  const GitHubBrandIcon({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _GitHubMarkPainter()),
    );
  }
}

class LinkedInBrandIcon extends StatelessWidget {
  const LinkedInBrandIcon({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFF0A66C2),
        borderRadius: BorderRadius.circular(5),
      ),
      child: const Text(
        'in',
        style: TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w900,
          height: 1.0,
        ),
      ),
    );
  }
}

class EmailBrandIcon extends StatelessWidget {
  const EmailBrandIcon({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _GmailMarkPainter()),
    );
  }
}

class JavaLogoIcon extends StatelessWidget {
  const JavaLogoIcon({super.key, this.size = 34});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _JavaLogoPainter()),
    );
  }
}

class GraphQLLogoIcon extends StatelessWidget {
  const GraphQLLogoIcon({super.key, this.size = 34});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _GraphQLLogoPainter()),
    );
  }
}

class FlutterLogoIcon extends StatelessWidget {
  const FlutterLogoIcon({super.key, this.size = 34});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _FlutterLogoPainter()),
    );
  }
}

class _GitHubMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24.0;
    final bgPaint = Paint()..color = const Color(0xFF24292F);
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width / 2,
      bgPaint,
    );

    final fgPaint = Paint()..color = Colors.white;
    final path = Path()
      ..moveTo(12 * s, 2.5 * s)
      ..cubicTo(6.75 * s, 2.5 * s, 2.5 * s, 6.75 * s, 2.5 * s, 12 * s)
      ..cubicTo(2.5 * s, 16.2 * s, 5.22 * s, 19.76 * s, 9.0 * s, 21.02 * s)
      ..cubicTo(9.47 * s, 21.11 * s, 9.65 * s, 20.82 * s, 9.65 * s, 20.57 * s)
      ..lineTo(9.65 * s, 18.88 * s)
      ..cubicTo(7.0 * s, 19.45 * s, 6.45 * s, 17.75 * s, 6.45 * s, 17.75 * s)
      ..cubicTo(6.02 * s, 16.65 * s, 5.39 * s, 16.36 * s, 5.39 * s, 16.36 * s)
      ..cubicTo(4.53 * s, 15.77 * s, 5.46 * s, 15.78 * s, 5.46 * s, 15.78 * s)
      ..cubicTo(6.41 * s, 15.85 * s, 6.92 * s, 16.76 * s, 6.92 * s, 16.76 * s)
      ..cubicTo(7.77 * s, 18.21 * s, 9.15 * s, 17.79 * s, 9.69 * s, 17.55 * s)
      ..cubicTo(9.78 * s, 16.94 * s, 10.02 * s, 16.52 * s, 10.3 * s, 16.28 * s)
      ..cubicTo(8.18 * s, 16.04 * s, 5.96 * s, 15.22 * s, 5.96 * s, 11.58 * s)
      ..cubicTo(5.96 * s, 10.54 * s, 6.33 * s, 9.69 * s, 6.94 * s, 9.03 * s)
      ..cubicTo(6.84 * s, 8.79 * s, 6.51 * s, 7.82 * s, 7.03 * s, 6.51 * s)
      ..cubicTo(7.03 * s, 6.51 * s, 7.83 * s, 6.25 * s, 9.65 * s, 7.48 * s)
      ..cubicTo(10.41 * s, 7.27 * s, 11.21 * s, 7.16 * s, 12.01 * s, 7.16 * s)
      ..cubicTo(12.81 * s, 7.16 * s, 13.61 * s, 7.27 * s, 14.37 * s, 7.48 * s)
      ..cubicTo(16.19 * s, 6.25 * s, 16.98 * s, 6.51 * s, 16.98 * s, 6.51 * s)
      ..cubicTo(17.5 * s, 7.82 * s, 17.17 * s, 8.79 * s, 17.07 * s, 9.03 * s)
      ..cubicTo(17.68 * s, 9.69 * s, 18.05 * s, 10.54 * s, 18.05 * s, 11.58 * s)
      ..cubicTo(18.05 * s, 15.23 * s, 15.83 * s, 16.04 * s, 13.7 * s, 16.27 * s)
      ..cubicTo(14.04 * s, 16.57 * s, 14.35 * s, 17.15 * s, 14.35 * s, 18.04 * s)
      ..lineTo(14.35 * s, 20.57 * s)
      ..cubicTo(14.35 * s, 20.82 * s, 14.53 * s, 21.12 * s, 15.01 * s, 21.02 * s)
      ..cubicTo(18.78 * s, 19.76 * s, 21.5 * s, 16.2 * s, 21.5 * s, 12 * s)
      ..cubicTo(21.5 * s, 6.75 * s, 17.25 * s, 2.5 * s, 12 * s, 2.5 * s)
      ..close();
    canvas.drawPath(path, fgPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _GmailMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, h * 0.14, w, h * 0.72),
      const Radius.circular(4),
    );
    canvas.drawRRect(rrect, Paint()..color = Colors.white);

    final leftPaint = Paint()..color = const Color(0xFF4285F4);
    final rightPaint = Paint()..color = const Color(0xFF34A853);
    final redPaint = Paint()
      ..color = const Color(0xFFEA4335)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.14
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, h * 0.16, w * 0.22, h * 0.68),
        const Radius.circular(3),
      ),
      leftPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.78, h * 0.16, w * 0.22, h * 0.68),
        const Radius.circular(3),
      ),
      rightPaint,
    );

    final vPath = Path()
      ..moveTo(w * 0.11, h * 0.24)
      ..lineTo(w * 0.50, h * 0.56)
      ..lineTo(w * 0.89, h * 0.24);
    canvas.drawPath(vPath, redPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _JavaLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24.0;
    final steamPaint = Paint()
      ..color = const Color(0xFFEA2D2E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6 * s
      ..strokeCap = StrokeCap.round;

    final steam1 = Path()
      ..moveTo(11.0 * s, 9.2 * s)
      ..cubicTo(9.0 * s, 7.2 * s, 13.5 * s, 5.2 * s, 11.2 * s, 2.4 * s);
    final steam2 = Path()
      ..moveTo(14.5 * s, 9.0 * s)
      ..cubicTo(13.0 * s, 7.4 * s, 16.4 * s, 6.0 * s, 14.8 * s, 3.6 * s);
    canvas.drawPath(steam1, steamPaint);
    canvas.drawPath(steam2, steamPaint);

    final cupPaint = Paint()
      ..color = const Color(0xFF5382A1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cup = Path()
      ..moveTo(6.5 * s, 11.2 * s)
      ..lineTo(15.5 * s, 11.2 * s)
      ..cubicTo(15.5 * s, 15.2 * s, 14.2 * s, 17.0 * s, 11.0 * s, 17.0 * s)
      ..cubicTo(7.8 * s, 17.0 * s, 6.5 * s, 15.2 * s, 6.5 * s, 11.2 * s);
    final handle = Path()
      ..moveTo(15.8 * s, 12.0 * s)
      ..cubicTo(19.0 * s, 11.8 * s, 19.0 * s, 15.4 * s, 15.2 * s, 15.4 * s);
    canvas.drawPath(cup, cupPaint);
    canvas.drawPath(handle, cupPaint);

    final saucer1 = Path()
      ..moveTo(5.0 * s, 19.2 * s)
      ..quadraticBezierTo(11.0 * s, 20.6 * s, 17.5 * s, 19.0 * s);
    final saucer2 = Path()
      ..moveTo(6.5 * s, 21.4 * s)
      ..quadraticBezierTo(11.2 * s, 22.4 * s, 16.0 * s, 21.2 * s);
    canvas.drawPath(saucer1, cupPaint);
    canvas.drawPath(saucer2, cupPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _GraphQLLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width * 0.39;
    const pink = Color(0xFFE535AB);

    final linePaint = Paint()
      ..color = pink
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.065
      ..strokeJoin = StrokeJoin.round;

    final pts = <Offset>[
      Offset(cx, cy - r),
      Offset(cx + r * 0.8660254, cy - r * 0.5),
      Offset(cx + r * 0.8660254, cy + r * 0.5),
      Offset(cx, cy + r),
      Offset(cx - r * 0.8660254, cy + r * 0.5),
      Offset(cx - r * 0.8660254, cy - r * 0.5),
    ];

    final hex = Path()..addPolygon(pts, true);
    final tri = Path()..addPolygon([pts[0], pts[2], pts[4]], true);
    canvas.drawPath(hex, linePaint);
    canvas.drawPath(tri, linePaint);

    final dotPaint = Paint()..color = pink;
    for (final p in pts) {
      canvas.drawCircle(p, size.width * 0.088, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FlutterLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24.0;

    final topWing = Path()
      ..moveTo(14.3 * s, 2.0 * s)
      ..lineTo(4.5 * s, 11.8 * s)
      ..lineTo(7.6 * s, 14.9 * s)
      ..lineTo(20.4 * s, 2.0 * s)
      ..close();
    canvas.drawPath(topWing, Paint()..color = const Color(0xFF54C5F8));

    final midWing = Path()
      ..moveTo(14.3 * s, 11.0 * s)
      ..lineTo(9.1 * s, 16.2 * s)
      ..lineTo(12.2 * s, 19.3 * s)
      ..lineTo(20.4 * s, 11.0 * s)
      ..close();
    canvas.drawPath(midWing, Paint()..color = const Color(0xFF54C5F8));

    final fold = Path()
      ..moveTo(12.2 * s, 19.3 * s)
      ..lineTo(15.2 * s, 16.3 * s)
      ..lineTo(18.0 * s, 19.1 * s)
      ..lineTo(14.3 * s, 21.5 * s)
      ..close();
    canvas.drawPath(fold, Paint()..color = const Color(0xFF01579B));

    final bottomLeg = Path()
      ..moveTo(12.2 * s, 19.3 * s)
      ..lineTo(14.3 * s, 21.5 * s)
      ..lineTo(20.4 * s, 21.5 * s)
      ..lineTo(15.2 * s, 16.3 * s)
      ..close();
    canvas.drawPath(bottomLeg, Paint()..color = const Color(0xFF29B6F6));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
