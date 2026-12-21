import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'brand_action_icons.dart';

enum _TechBrandKind {
  spring,
  springSecurity,
  microservices,
  restApi,
  jwt,
  hibernate,
  langChain,
  apachePoi,
  mysql,
  mongodb,
  redis,
  schema,
  queryPerf,
  junit,
  sonarqube,
  gitlab,
  docker,
  jenkins,
  git,
  postman,
  grafana,
  azure,
  dart,
  provider,
  validation,
  localStorage,
  react,
  htmlCss,
  javascript,
  python,
  gemini,
  openAi,
  materialUi,
  nlpChatbot,
  firebase,
}

/// Returns the authentic brand logo widget for a skill chip label.
class SkillBrandIcon extends StatelessWidget {
  const SkillBrandIcon({
    super.key,
    required this.skill,
    this.size = 20,
  });

  final String skill;
  final double size;

  @override
  Widget build(BuildContext context) {
    final s = skill.toLowerCase();
    if (s.contains('java') && !s.contains('script')) {
      return JavaLogoIcon(size: size);
    }
    if (s.contains('graphql') && !s.contains('postman')) {
      return GraphQLLogoIcon(size: size);
    }
    if (s.contains('flutter')) {
      return FlutterLogoIcon(size: size);
    }

    final kind = _resolveKind(s);
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _TechBrandPainter(kind)),
    );
  }

  static _TechBrandKind _resolveKind(String s) {
    if (s.contains('spring security')) return _TechBrandKind.springSecurity;
    if (s.contains('spring')) return _TechBrandKind.spring;
    if (s.contains('microservice')) return _TechBrandKind.microservices;
    if (s.contains('restful') || s.contains('rest')) {
      return _TechBrandKind.restApi;
    }
    if (s.contains('jwt') || s.contains('rbac')) return _TechBrandKind.jwt;
    if (s.contains('jpa') || s.contains('hibernate')) {
      return _TechBrandKind.hibernate;
    }
    if (s.contains('langchain')) return _TechBrandKind.langChain;
    if (s.contains('poi')) return _TechBrandKind.apachePoi;
    if (s.contains('mysql')) return _TechBrandKind.mysql;
    if (s.contains('mongo')) return _TechBrandKind.mongodb;
    if (s.contains('redis')) return _TechBrandKind.redis;
    if (s.contains('schema')) return _TechBrandKind.schema;
    if (s.contains('query')) return _TechBrandKind.queryPerf;
    if (s.contains('junit') || s.contains('mockito')) {
      return _TechBrandKind.junit;
    }
    if (s.contains('sonar')) return _TechBrandKind.sonarqube;
    if (s.contains('gitlab')) return _TechBrandKind.gitlab;
    if (s.contains('docker')) return _TechBrandKind.docker;
    if (s.contains('jenkins')) return _TechBrandKind.jenkins;
    if (s.contains('postman')) return _TechBrandKind.postman;
    if (s.contains('git')) return _TechBrandKind.git;
    if (s.contains('grafana')) return _TechBrandKind.grafana;
    if (s.contains('azure')) return _TechBrandKind.azure;
    if (s.contains('dart')) return _TechBrandKind.dart;
    if (s.contains('provider') || s.contains('changenotifier')) {
      return _TechBrandKind.provider;
    }
    if (s.contains('validation') || s.contains('json')) {
      return _TechBrandKind.validation;
    }
    if (s.contains('storage')) return _TechBrandKind.localStorage;
    if (s.contains('react')) return _TechBrandKind.react;
    if (s.contains('html') || s.contains('css')) return _TechBrandKind.htmlCss;
    if (s.contains('javascript')) return _TechBrandKind.javascript;
    if (s.contains('python')) return _TechBrandKind.python;
    if (s.contains('gemini')) return _TechBrandKind.gemini;
    if (s.contains('openai')) return _TechBrandKind.openAi;
    if (s.contains('material')) return _TechBrandKind.materialUi;
    if (s.contains('firebase') || s.contains('fcm')) {
      return _TechBrandKind.firebase;
    }
    if (s.contains('nlp') || s.contains('transformer') || s.contains('chatbot')) {
      return _TechBrandKind.nlpChatbot;
    }
    return _TechBrandKind.restApi;
  }
}

/// Returns the authentic brand logo widget for a skill group category header.
class SkillCategoryBrandIcon extends StatelessWidget {
  const SkillCategoryBrandIcon({
    super.key,
    required this.title,
    this.size = 28,
  });

  final String title;
  final double size;

  @override
  Widget build(BuildContext context) {
    final lower = title.toLowerCase();
    if (lower.contains('backend')) return JavaLogoIcon(size: size);
    if (lower.contains('mobile') || lower.contains('frontend')) {
      return FlutterLogoIcon(size: size);
    }
    final kind = lower.contains('database')
        ? _TechBrandKind.mysql
        : _TechBrandKind.docker;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _TechBrandPainter(kind)),
    );
  }
}

class _TechBrandPainter extends CustomPainter {
  const _TechBrandPainter(this.kind);

  final _TechBrandKind kind;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    switch (kind) {
      case _TechBrandKind.spring:
      case _TechBrandKind.springSecurity:
        final color = kind == _TechBrandKind.springSecurity
            ? const Color(0xFF4ADE80)
            : const Color(0xFF6DB33F);
        final hex = _regularPolygon(Offset(w * 0.5, h * 0.5), w * 0.44, 6);
        canvas.drawPath(hex, Paint()..color = color.withValues(alpha: 0.22));
        canvas.drawPath(
          hex,
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = w * 0.085
            ..strokeJoin = StrokeJoin.round,
        );
        // Inner leaf curve
        final leaf = Path()
          ..moveTo(w * 0.34, h * 0.68)
          ..quadraticBezierTo(w * 0.36, h * 0.32, w * 0.68, h * 0.30)
          ..quadraticBezierTo(w * 0.66, h * 0.64, w * 0.34, h * 0.68);
        canvas.drawPath(leaf, Paint()..color = color);

      case _TechBrandKind.microservices:
        final nodePaint = Paint()..color = const Color(0xFF38BDF8);
        final linePaint = Paint()
          ..color = const Color(0xFF818CF8)
          ..strokeWidth = w * 0.08;
        final pts = [
          Offset(w * 0.5, h * 0.22),
          Offset(w * 0.22, h * 0.72),
          Offset(w * 0.78, h * 0.72),
        ];
        canvas.drawLine(pts[0], pts[1], linePaint);
        canvas.drawLine(pts[1], pts[2], linePaint);
        canvas.drawLine(pts[2], pts[0], linePaint);
        for (final p in pts) {
          canvas.drawCircle(p, w * 0.14, nodePaint);
        }

      case _TechBrandKind.restApi:
        final bracePaint = Paint()
          ..color = const Color(0xFF38BDF8)
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.095
          ..strokeCap = StrokeCap.round;
        final left = Path()
          ..moveTo(w * 0.38, h * 0.22)
          ..lineTo(w * 0.18, h * 0.50)
          ..lineTo(w * 0.38, h * 0.78);
        final right = Path()
          ..moveTo(w * 0.62, h * 0.22)
          ..lineTo(w * 0.82, h * 0.50)
          ..lineTo(w * 0.62, h * 0.78);
        canvas.drawPath(left, bracePaint);
        canvas.drawPath(right, bracePaint);
        canvas.drawCircle(
          Offset(w * 0.50, h * 0.50),
          w * 0.09,
          Paint()..color = const Color(0xFF34D399),
        );

      case _TechBrandKind.jwt:
        final colors = [
          const Color(0xFFFB015B),
          const Color(0xFFD63AFF),
          const Color(0xFF00B9F1),
        ];
        for (var i = 0; i < 3; i++) {
          final a = -math.pi / 2 + i * math.pi / 3;
          final dx = math.cos(a) * w * 0.38;
          final dy = math.sin(a) * h * 0.38;
          canvas.drawLine(
            Offset(w * 0.5 - dx, h * 0.5 - dy),
            Offset(w * 0.5 + dx, h * 0.5 + dy),
            Paint()
              ..color = colors[i]
              ..strokeWidth = w * 0.13
              ..strokeCap = StrokeCap.round,
          );
        }

      case _TechBrandKind.hibernate:
        final gold = Paint()..color = const Color(0xFFBCAE79);
        final dark = Paint()..color = const Color(0xFF7D7450);
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.22, h * 0.18)
            ..lineTo(w * 0.50, h * 0.18)
            ..lineTo(w * 0.64, h * 0.44)
            ..lineTo(w * 0.36, h * 0.44)
            ..close(),
          gold,
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.36, h * 0.56)
            ..lineTo(w * 0.64, h * 0.56)
            ..lineTo(w * 0.78, h * 0.82)
            ..lineTo(w * 0.50, h * 0.82)
            ..close(),
          gold,
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.22, h * 0.18)
            ..lineTo(w * 0.36, h * 0.44)
            ..lineTo(w * 0.22, h * 0.70)
            ..lineTo(w * 0.08, h * 0.44)
            ..close(),
          dark,
        );

      case _TechBrandKind.langChain:
        final linkPaint = Paint()
          ..color = const Color(0xFF10B981)
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.10;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.14, h * 0.34, w * 0.44, h * 0.32),
            Radius.circular(w * 0.16),
          ),
          linkPaint,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.42, h * 0.34, w * 0.44, h * 0.32),
            Radius.circular(w * 0.16),
          ),
          Paint()
            ..color = const Color(0xFF38BDF8)
            ..style = PaintingStyle.stroke
            ..strokeWidth = w * 0.10,
        );

      case _TechBrandKind.apachePoi:
        final doc = RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.22, h * 0.14, w * 0.56, h * 0.72),
          Radius.circular(w * 0.10),
        );
        canvas.drawRRect(doc, Paint()..color = const Color(0xFFD22128));
        final line = Paint()
          ..color = Colors.white
          ..strokeWidth = w * 0.08
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(Offset(w * 0.34, h * 0.40), Offset(w * 0.66, h * 0.40), line);
        canvas.drawLine(Offset(w * 0.34, h * 0.56), Offset(w * 0.66, h * 0.56), line);
        canvas.drawLine(Offset(w * 0.34, h * 0.72), Offset(w * 0.54, h * 0.72), line);

      case _TechBrandKind.mysql:
        final blue = Paint()..color = const Color(0xFF00758F);
        final orange = Paint()..color = const Color(0xFFF29111);
        canvas.drawOval(
          Rect.fromLTWH(w * 0.18, h * 0.16, w * 0.64, h * 0.22),
          blue,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.18, h * 0.27, w * 0.64, h * 0.54),
            Radius.circular(w * 0.10),
          ),
          blue,
        );
        canvas.drawOval(
          Rect.fromLTWH(w * 0.18, h * 0.16, w * 0.64, h * 0.22),
          orange,
        );

      case _TechBrandKind.mongodb:
        final leaf = Path()
          ..moveTo(w * 0.50, h * 0.10)
          ..quadraticBezierTo(w * 0.80, h * 0.44, w * 0.54, h * 0.82)
          ..lineTo(w * 0.50, h * 0.90)
          ..lineTo(w * 0.46, h * 0.82)
          ..quadraticBezierTo(w * 0.20, h * 0.44, w * 0.50, h * 0.10);
        canvas.drawPath(leaf, Paint()..color = const Color(0xFF47A248));
        canvas.drawLine(
          Offset(w * 0.50, h * 0.22),
          Offset(w * 0.50, h * 0.84),
          Paint()
            ..color = const Color(0xFFBBF7D0)
            ..strokeWidth = w * 0.06,
        );

      case _TechBrandKind.redis:
        final red = Paint()..color = const Color(0xFFDC382D);
        final light = Paint()..color = const Color(0xFFFF6B6B);
        for (final dy in [0.22, 0.0, -0.20]) {
          final diamond = Path()
            ..moveTo(w * 0.50, h * (0.34 + dy))
            ..lineTo(w * 0.84, h * (0.50 + dy))
            ..lineTo(w * 0.50, h * (0.66 + dy))
            ..lineTo(w * 0.16, h * (0.50 + dy))
            ..close();
          canvas.drawPath(diamond, dy < 0 ? light : red);
        }

      case _TechBrandKind.schema:
        final stroke = Paint()
          ..color = const Color(0xFF60A5FA)
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.08;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.16, h * 0.18, w * 0.68, h * 0.64),
            Radius.circular(w * 0.08),
          ),
          stroke,
        );
        canvas.drawLine(Offset(w * 0.16, h * 0.40), Offset(w * 0.84, h * 0.40), stroke);
        canvas.drawLine(Offset(w * 0.50, h * 0.40), Offset(w * 0.50, h * 0.82), stroke);

      case _TechBrandKind.queryPerf:
        canvas.drawArc(
          Rect.fromLTWH(w * 0.14, h * 0.20, w * 0.72, h * 0.72),
          math.pi,
          math.pi,
          false,
          Paint()
            ..color = const Color(0xFF34D399)
            ..style = PaintingStyle.stroke
            ..strokeWidth = w * 0.12
            ..strokeCap = StrokeCap.round,
        );
        canvas.drawLine(
          Offset(w * 0.50, h * 0.68),
          Offset(w * 0.72, h * 0.42),
          Paint()
            ..color = const Color(0xFFFBBF24)
            ..strokeWidth = w * 0.10
            ..strokeCap = StrokeCap.round,
        );

      case _TechBrandKind.junit:
        canvas.drawCircle(
          Offset(w * 0.50, h * 0.50),
          w * 0.42,
          Paint()..color = const Color(0xFF25A162),
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.28, h * 0.52)
            ..lineTo(w * 0.44, h * 0.68)
            ..lineTo(w * 0.74, h * 0.34),
          Paint()
            ..color = Colors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = w * 0.11
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round,
        );

      case _TechBrandKind.sonarqube:
        final sonarPaint = Paint()
          ..color = const Color(0xFF4E9BCD)
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.09
          ..strokeCap = StrokeCap.round;
        for (final r in [0.24, 0.46, 0.68]) {
          canvas.drawArc(
            Rect.fromLTWH(w * (0.84 - r), h * (0.84 - r), w * r, h * r),
            math.pi,
            math.pi * 0.5,
            false,
            sonarPaint,
          );
        }

      case _TechBrandKind.gitlab:
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.50, h * 0.86)
            ..lineTo(w * 0.14, h * 0.52)
            ..lineTo(w * 0.26, h * 0.18)
            ..lineTo(w * 0.40, h * 0.46)
            ..lineTo(w * 0.60, h * 0.46)
            ..lineTo(w * 0.74, h * 0.18)
            ..lineTo(w * 0.86, h * 0.52)
            ..close(),
          Paint()..color = const Color(0xFFFC6D26),
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.50, h * 0.86)
            ..lineTo(w * 0.36, h * 0.46)
            ..lineTo(w * 0.64, h * 0.46)
            ..close(),
          Paint()..color = const Color(0xFFE24329),
        );

      case _TechBrandKind.docker:
        final dockerBlue = Paint()..color = const Color(0xFF2496ED);
        for (final x in [0.24, 0.42, 0.60]) {
          canvas.drawRect(
            Rect.fromLTWH(w * x, h * 0.32, w * 0.14, h * 0.14),
            dockerBlue,
          );
        }
        canvas.drawRect(
          Rect.fromLTWH(w * 0.42, h * 0.16, w * 0.14, h * 0.14),
          dockerBlue,
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.12, h * 0.50)
            ..lineTo(w * 0.84, h * 0.50)
            ..quadraticBezierTo(w * 0.82, h * 0.82, w * 0.44, h * 0.82)
            ..quadraticBezierTo(w * 0.14, h * 0.82, w * 0.12, h * 0.50),
          dockerBlue,
        );

      case _TechBrandKind.jenkins:
        canvas.drawCircle(
          Offset(w * 0.50, h * 0.50),
          w * 0.42,
          Paint()..color = const Color(0xFFD33833),
        );
        canvas.drawCircle(
          Offset(w * 0.50, h * 0.46),
          w * 0.22,
          Paint()..color = const Color(0xFFF0D6B7),
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.32, h * 0.72)
            ..lineTo(w * 0.50, h * 0.62)
            ..lineTo(w * 0.68, h * 0.72)
            ..lineTo(w * 0.50, h * 0.80)
            ..close(),
          Paint()..color = const Color(0xFF1F2937),
        );

      case _TechBrandKind.git:
        canvas.save();
        canvas.translate(w * 0.50, h * 0.50);
        canvas.rotate(math.pi / 4);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: w * 0.62, height: h * 0.62),
            Radius.circular(w * 0.12),
          ),
          Paint()..color = const Color(0xFFF05032),
        );
        canvas.restore();
        final white = Paint()..color = Colors.white;
        canvas.drawCircle(Offset(w * 0.50, h * 0.34), w * 0.08, white);
        canvas.drawCircle(Offset(w * 0.50, h * 0.66), w * 0.08, white);
        canvas.drawCircle(Offset(w * 0.66, h * 0.50), w * 0.08, white);

      case _TechBrandKind.postman:
        canvas.drawCircle(
          Offset(w * 0.50, h * 0.50),
          w * 0.42,
          Paint()..color = const Color(0xFFFF6C37),
        );
        canvas.drawLine(
          Offset(w * 0.50, h * 0.50),
          Offset(w * 0.74, h * 0.28),
          Paint()
            ..color = Colors.white
            ..strokeWidth = w * 0.10
            ..strokeCap = StrokeCap.round,
        );
        canvas.drawCircle(
          Offset(w * 0.50, h * 0.50),
          w * 0.12,
          Paint()..color = Colors.white,
        );

      case _TechBrandKind.grafana:
        canvas.drawCircle(
          Offset(w * 0.50, h * 0.50),
          w * 0.36,
          Paint()
            ..color = const Color(0xFFF46800)
            ..style = PaintingStyle.stroke
            ..strokeWidth = w * 0.14,
        );
        canvas.drawCircle(
          Offset(w * 0.50, h * 0.50),
          w * 0.13,
          Paint()..color = const Color(0xFFFFB347),
        );

      case _TechBrandKind.azure:
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.46, h * 0.16)
            ..lineTo(w * 0.14, h * 0.80)
            ..lineTo(w * 0.38, h * 0.80)
            ..lineTo(w * 0.56, h * 0.40)
            ..close(),
          Paint()..color = const Color(0xFF0078D4),
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.52, h * 0.28)
            ..lineTo(w * 0.86, h * 0.82)
            ..lineTo(w * 0.36, h * 0.82)
            ..lineTo(w * 0.62, h * 0.68)
            ..close(),
          Paint()..color = const Color(0xFF50E6FF),
        );

      case _TechBrandKind.dart:
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.22, h * 0.28)
            ..lineTo(w * 0.56, h * 0.16)
            ..lineTo(w * 0.86, h * 0.46)
            ..lineTo(w * 0.52, h * 0.78)
            ..close(),
          Paint()..color = const Color(0xFF0175C2),
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.22, h * 0.28)
            ..lineTo(w * 0.56, h * 0.16)
            ..lineTo(w * 0.56, h * 0.52)
            ..close(),
          Paint()..color = const Color(0xFF13B9FD),
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.22, h * 0.28)
            ..lineTo(w * 0.52, h * 0.78)
            ..lineTo(w * 0.18, h * 0.64)
            ..close(),
          Paint()..color = const Color(0xFF00D2B8),
        );

      case _TechBrandKind.provider:
        final stroke = Paint()
          ..color = const Color(0xFF22D3EE)
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.08;
        canvas.drawRect(Rect.fromLTWH(w * 0.34, h * 0.16, w * 0.32, h * 0.20), stroke);
        canvas.drawRect(Rect.fromLTWH(w * 0.14, h * 0.62, w * 0.28, h * 0.20), stroke);
        canvas.drawRect(Rect.fromLTWH(w * 0.58, h * 0.62, w * 0.28, h * 0.20), stroke);
        canvas.drawLine(Offset(w * 0.50, h * 0.36), Offset(w * 0.28, h * 0.62), stroke);
        canvas.drawLine(Offset(w * 0.50, h * 0.36), Offset(w * 0.72, h * 0.62), stroke);

      case _TechBrandKind.validation:
        canvas.drawCircle(
          Offset(w * 0.50, h * 0.50),
          w * 0.42,
          Paint()..color = const Color(0xFF10B981),
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.28, h * 0.52)
            ..lineTo(w * 0.44, h * 0.68)
            ..lineTo(w * 0.74, h * 0.34),
          Paint()
            ..color = Colors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = w * 0.11
            ..strokeCap = StrokeCap.round,
        );

      case _TechBrandKind.localStorage:
        final p = Paint()..color = const Color(0xFF38BDF8);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.18, h * 0.20, w * 0.64, h * 0.60),
            Radius.circular(w * 0.10),
          ),
          p,
        );
        canvas.drawRect(
          Rect.fromLTWH(w * 0.28, h * 0.34, w * 0.44, h * 0.14),
          Paint()..color = const Color(0xFF0F172A),
        );

      case _TechBrandKind.react:
        final reactPaint = Paint()
          ..color = const Color(0xFF61DAFB)
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.07;
        for (var i = 0; i < 3; i++) {
          canvas.save();
          canvas.translate(w * 0.50, h * 0.50);
          canvas.rotate(i * math.pi / 3);
          canvas.drawOval(
            Rect.fromCenter(center: Offset.zero, width: w * 0.84, height: h * 0.32),
            reactPaint,
          );
          canvas.restore();
        }
        canvas.drawCircle(
          Offset(w * 0.50, h * 0.50),
          w * 0.09,
          Paint()..color = const Color(0xFF61DAFB),
        );

      case _TechBrandKind.htmlCss:
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.18, h * 0.14)
            ..lineTo(w * 0.82, h * 0.14)
            ..lineTo(w * 0.74, h * 0.76)
            ..lineTo(w * 0.50, h * 0.88)
            ..lineTo(w * 0.26, h * 0.76)
            ..close(),
          Paint()..color = const Color(0xFFE34F26),
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.50, h * 0.22)
            ..lineTo(w * 0.74, h * 0.22)
            ..lineTo(w * 0.68, h * 0.70)
            ..lineTo(w * 0.50, h * 0.78)
            ..close(),
          Paint()..color = const Color(0xFF1572B6),
        );

      case _TechBrandKind.javascript:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.12, h * 0.12, w * 0.76, h * 0.76),
            Radius.circular(w * 0.14),
          ),
          Paint()..color = const Color(0xFFF7DF1E),
        );
        final tp = TextPainter(
          text: TextSpan(
            text: 'JS',
            style: TextStyle(
              color: const Color(0xFF111827),
              fontSize: w * 0.44,
              fontWeight: FontWeight.w900,
              height: 1.0,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(canvas, Offset(w * 0.52 - tp.width / 2, h * 0.54 - tp.height / 2));

      case _TechBrandKind.python:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.24, h * 0.14, w * 0.42, h * 0.36),
            Radius.circular(w * 0.14),
          ),
          Paint()..color = const Color(0xFF3776AB),
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.34, h * 0.50, w * 0.42, h * 0.36),
            Radius.circular(w * 0.14),
          ),
          Paint()..color = const Color(0xFFFFD43B),
        );
        canvas.drawCircle(
          Offset(w * 0.36, h * 0.24),
          w * 0.05,
          Paint()..color = Colors.white,
        );
        canvas.drawCircle(
          Offset(w * 0.64, h * 0.76),
          w * 0.05,
          Paint()..color = Colors.white,
        );

      case _TechBrandKind.gemini:
        final star = Path()
          ..moveTo(w * 0.50, h * 0.08)
          ..quadraticBezierTo(w * 0.54, h * 0.46, w * 0.92, h * 0.50)
          ..quadraticBezierTo(w * 0.54, h * 0.54, w * 0.50, h * 0.92)
          ..quadraticBezierTo(w * 0.46, h * 0.54, w * 0.08, h * 0.50)
          ..quadraticBezierTo(w * 0.46, h * 0.46, w * 0.50, h * 0.08);
        canvas.drawPath(
          star,
          Paint()
            ..shader = const LinearGradient(
              colors: [Color(0xFF4285F4), Color(0xFF9B72CB), Color(0xFFD96570)],
            ).createShader(Rect.fromLTWH(0, 0, w, h)),
        );

      case _TechBrandKind.openAi:
        final p = Paint()
          ..color = const Color(0xFF10A37F)
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.095;
        for (var i = 0; i < 6; i++) {
          final a = i * (math.pi / 3);
          canvas.drawCircle(
            Offset(
              w * 0.50 + math.cos(a) * w * 0.18,
              h * 0.50 + math.sin(a) * h * 0.18,
            ),
            w * 0.22,
            p,
          );
        }

      case _TechBrandKind.materialUi:
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.12, h * 0.78)
            ..lineTo(w * 0.12, h * 0.24)
            ..lineTo(w * 0.50, h * 0.56)
            ..lineTo(w * 0.88, h * 0.24)
            ..lineTo(w * 0.88, h * 0.78),
          Paint()
            ..color = const Color(0xFF007FFF)
            ..style = PaintingStyle.stroke
            ..strokeWidth = w * 0.13
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round,
        );

      case _TechBrandKind.nlpChatbot:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.14, h * 0.18, w * 0.72, h * 0.54),
            Radius.circular(w * 0.16),
          ),
          Paint()..color = const Color(0xFF8B5CF6),
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.30, h * 0.70)
            ..lineTo(w * 0.24, h * 0.88)
            ..lineTo(w * 0.48, h * 0.70)
            ..close(),
          Paint()..color = const Color(0xFF8B5CF6),
        );
        final dot = Paint()..color = Colors.white;
        for (final dx in [0.34, 0.50, 0.66]) {
          canvas.drawCircle(Offset(w * dx, h * 0.45), w * 0.06, dot);
        }

      case _TechBrandKind.firebase:
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.24, h * 0.78)
            ..lineTo(w * 0.34, h * 0.14)
            ..lineTo(w * 0.54, h * 0.46)
            ..close(),
          Paint()..color = const Color(0xFFFFA000),
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.24, h * 0.78)
            ..lineTo(w * 0.54, h * 0.46)
            ..lineTo(w * 0.68, h * 0.22)
            ..lineTo(w * 0.78, h * 0.78)
            ..lineTo(w * 0.50, h * 0.90)
            ..close(),
          Paint()..color = const Color(0xFFFFCA28),
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.24, h * 0.78)
            ..lineTo(w * 0.54, h * 0.46)
            ..lineTo(w * 0.50, h * 0.90)
            ..close(),
          Paint()..color = const Color(0xFFF57C00),
        );
    }
  }

  Path _regularPolygon(Offset center, double radius, int sides) {
    final path = Path();
    for (var i = 0; i < sides; i++) {
      final a = -math.pi / 2 + i * (2 * math.pi / sides);
      final p = Offset(
        center.dx + radius * math.cos(a),
        center.dy + radius * math.sin(a),
      );
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    return path..close();
  }

  @override
  bool shouldRepaint(covariant _TechBrandPainter oldDelegate) =>
      oldDelegate.kind != kind;
}
