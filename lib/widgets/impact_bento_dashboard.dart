import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'brand_action_icons.dart';

class ImpactBentoDashboard extends StatelessWidget {
  const ImpactBentoDashboard({
    super.key,
    required this.isWide,
  });

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(isWide ? 20 : 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
        gradient: const RadialGradient(
          center: Alignment(0.15, -0.35),
          radius: 1.15,
          colors: [
            Color(0xFF132A22),
            Color(0xFF0E1518),
            Color(0xFF090C0E),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDashboardTopBar(theme),
          const SizedBox(height: 16),
          if (isWide)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 5, child: _buildLeftOverviewPanel(theme)),
                  const SizedBox(width: 16),
                  Expanded(flex: 8, child: _buildRightTelemetryColumn(theme)),
                ],
              ),
            )
          else
            Column(
              children: [
                _buildLeftOverviewPanel(theme),
                const SizedBox(height: 16),
                _buildRightTelemetryColumn(theme),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildDashboardTopBar(ThemeData theme) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        spacing: 12,
        runSpacing: 10,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF22C55E), Color(0xFF10B981)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.emerald.withValues(alpha: 0.35),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: const Icon(Icons.hub_rounded, size: 17, color: Colors.black),
              ),
              const SizedBox(width: 10),
              Text(
                'Engineering Core',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              _topPill('Overview', Icons.grid_view_rounded, active: true),
              _topPill('Java 17', Icons.coffee_rounded),
              _topPill('Spring Boot', Icons.bolt_rounded),
              _topPill('Flutter', Icons.flutter_dash_rounded),
            ],
          ),
        ],
      ),
    );
  }

  Widget _topPill(String label, IconData icon, {bool active = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: active
            ? AppTheme.emerald.withValues(alpha: 0.16)
            : Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: active
              ? AppTheme.emerald.withValues(alpha: 0.5)
              : Colors.white.withValues(alpha: 0.09),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 13,
            color: active ? AppTheme.emerald : Colors.white70,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: active ? Colors.white : Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeftOverviewPanel(ThemeData theme) {
    return _glassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.radar_rounded, size: 16, color: AppTheme.emerald),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Impact Overview',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              Icon(
                Icons.north_east_rounded,
                size: 16,
                color: Colors.white.withValues(alpha: 0.55),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Center(
            child: SizedBox(
              width: 146,
              height: 146,
              child: CustomPaint(
                painter: _EmeraldGaugePainter(progress: 0.87),
                child: const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '85%+',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Test Coverage',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white60,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _gradientMetricTile(
                  title: 'Maintainability',
                  value: '35%',
                  sub: 'Microservices',
                  color: AppTheme.amber,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _gradientMetricTile(
                  title: 'API Speedup',
                  value: '30%',
                  sub: 'Redis & SQL',
                  color: AppTheme.cyan,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _gradientMetricTile(
                  title: 'DB Schema',
                  value: '250+',
                  sub: 'MySQL Tables',
                  color: const Color(0xFF60A5FA),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _gradientMetricTile(
                  title: 'Experience',
                  value: '2+ Yrs',
                  sub: 'Incl. Intern',
                  color: AppTheme.violet,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _stackBarRow('Spring Boot & Microservices', '92%', 0.92, AppTheme.amber),
          const SizedBox(height: 10),
          _stackBarRow('MySQL, MongoDB & Redis', '88%', 0.88, AppTheme.cyan),
          const SizedBox(height: 10),
          _stackBarRow('JUnit, SonarQube & CI/CD', '85%', 0.85, const Color(0xFF60A5FA)),
          const SizedBox(height: 10),
          _stackBarRow('Flutter & Dart (Learning)', '65%', 0.65, AppTheme.violet),
        ],
      ),
    );
  }

  Widget _gradientMetricTile({
    required String title,
    required String value,
    required String sub,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: color.withValues(alpha: 0.35)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withValues(alpha: 0.24),
            color.withValues(alpha: 0.06),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10.5,
              color: Colors.white70,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 3),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  sub,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stackBarRow(String label, String pct, double ratio, Color color) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11.5, color: Colors.white70),
              ),
            ),
            Text(
              pct,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 7,
            child: Stack(
              children: [
                Container(color: Colors.white.withValues(alpha: 0.08)),
                FractionallySizedBox(
                  widthFactor: ratio,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [color.withValues(alpha: 0.65), color],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRightTelemetryColumn(ThemeData theme) {
    return Column(
      children: [
        _buildSystemsTablePanel(theme),
        const SizedBox(height: 16),
        if (isWide)
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 6, child: _buildVelocityChartPanel(theme)),
                const SizedBox(width: 16),
                Expanded(flex: 6, child: _buildDomainPillarsPanel(theme)),
              ],
            ),
          )
        else ...[
          _buildVelocityChartPanel(theme),
          const SizedBox(height: 16),
          _buildDomainPillarsPanel(theme),
        ],
      ],
    );
  }

  Widget _buildSystemsTablePanel(ThemeData theme) {
    return _glassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.dns_rounded, size: 16, color: AppTheme.cyan),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Production Systems & Practice Matrix',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Live Stack',
                style: TextStyle(
                  fontSize: 11,
                  color: AppTheme.emerald,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _matrixRow(
            'SBIOA ERP',
            '250+ Tables',
            'Spring Boot • JWT',
            AppTheme.coral,
            highlighted: true,
          ),
          const SizedBox(height: 6),
          _matrixRow(
            'ATS Platform',
            'Gemini AI',
            'Microservices • POI',
            AppTheme.cyan,
          ),
          const SizedBox(height: 6),
          _matrixRow(
            'Ozono Carbon',
            'Auth + Master',
            'Security • Workflows',
            AppTheme.emerald,
          ),
          const SizedBox(height: 6),
          _matrixRow(
            'Student Hub',
            'Flutter App',
            'Provider • Local DB',
            AppTheme.violet,
          ),
        ],
      ),
    );
  }

  Widget _matrixRow(
    String name,
    String metric,
    String stack,
    Color dotColor, {
    bool highlighted = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: highlighted
            ? LinearGradient(
                colors: [
                  dotColor.withValues(alpha: 0.25),
                  dotColor.withValues(alpha: 0.08),
                ],
              )
            : null,
        color: highlighted ? null : Colors.white.withValues(alpha: 0.03),
        border: Border.all(
          color: highlighted
              ? dotColor.withValues(alpha: 0.45)
              : Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: dotColor,
              boxShadow: [BoxShadow(color: dotColor, blurRadius: 8)],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 3,
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              metric,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: dotColor,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              stack,
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11.5, color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVelocityChartPanel(ThemeData theme) {
    return _glassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Engineering Metrics',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Text(
                '2024 – 2026',
                style: TextStyle(fontSize: 11, color: Colors.white60),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 12,
            children: [
              _legendDot('Java APIs', AppTheme.cyan),
              _legendDot('Test Gates', AppTheme.emerald),
              _legendDot('Flutter UI', AppTheme.coral),
            ],
          ),
          const SizedBox(height: 12),
          if (isWide)
            Expanded(
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 136),
                child: SizedBox(
                  width: double.infinity,
                  child: CustomPaint(painter: _TelemetryWavePainter()),
                ),
              ),
            )
          else
            SizedBox(
              height: 136,
              width: double.infinity,
              child: CustomPaint(painter: _TelemetryWavePainter()),
            ),
        ],
      ),
    );
  }

  Widget _legendDot(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildDomainPillarsPanel(ThemeData theme) {
    return _glassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Core Focus Pillars',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Text(
                'Production + Self',
                style: TextStyle(fontSize: 11, color: Colors.white60),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (isWide)
            Expanded(child: _buildPillarCardsRow(stretch: true))
          else
            _buildPillarCardsRow(stretch: false),
        ],
      ),
    );
  }

  Widget _buildPillarCardsRow({required bool stretch}) {
    final logoSize = isWide ? 54.0 : 46.0;
    return Row(
      crossAxisAlignment:
          stretch ? CrossAxisAlignment.stretch : CrossAxisAlignment.center,
      children: [
        Expanded(
          child: _pillarGlowCard(
            iconWidget: JavaLogoIcon(size: logoSize),
            title: 'Java Core',
            line1: 'Spring Boot',
            line2: 'Aug 24–Dec 26',
            color: AppTheme.cyan,
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: _pillarGlowCard(
            iconWidget: GraphQLLogoIcon(size: logoSize),
            title: 'APIs & AI',
            line1: 'GraphQL/JWT',
            line2: 'LangChain4j',
            color: AppTheme.coral,
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: _pillarGlowCard(
            iconWidget: FlutterLogoIcon(size: logoSize),
            title: 'Flutter',
            line1: 'Intermediate',
            line2: 'Provider UI',
            color: AppTheme.emerald,
          ),
        ),
      ],
    );
  }

  Widget _pillarGlowCard({
    required Widget iconWidget,
    required String title,
    required String line1,
    required String line2,
    required Color color,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 196),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.35)),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0.04),
            color.withValues(alpha: 0.24),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          iconWidget,
          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                line1,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12.5, color: Colors.white70),
              ),
              const SizedBox(height: 3),
              Text(
                line2,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _glassPanel({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: const Color(0xFF12181C).withValues(alpha: 0.78),
        border: Border.all(color: Colors.white.withValues(alpha: 0.09)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _EmeraldGaugePainter extends CustomPainter {
  const _EmeraldGaugePainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.42;

    // Soft radial emerald halo
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          AppTheme.emerald.withValues(alpha: 0.25),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius * 1.15));
    canvas.drawCircle(center, radius * 1.15, glowPaint);

    // Outer dashed tick ring
    final tickPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.16)
      ..strokeWidth = 1.4;
    for (var i = 0; i < 40; i++) {
      final angle = (i / 40) * math.pi * 2;
      final p1 = center + Offset(math.cos(angle), math.sin(angle)) * (radius - 10);
      final p2 = center + Offset(math.cos(angle), math.sin(angle)) * (radius - 5);
      canvas.drawLine(p1, p2, tickPaint);
    }

    // Track arc
    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 9
      ..color = Colors.white.withValues(alpha: 0.08);
    canvas.drawCircle(center, radius, trackPaint);

    // Glowing green progress arc
    const startAngle = -math.pi * 0.75;
    final sweepAngle = math.pi * 2 * progress;
    final arcRect = Rect.fromCircle(center: center, radius: radius);
    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: math.pi * 2,
        colors: [
          AppTheme.emerald.withValues(alpha: 0.2),
          AppTheme.emerald,
          const Color(0xFF4ADE80),
        ],
      ).createShader(arcRect);
    canvas.drawArc(arcRect, startAngle, sweepAngle, false, arcPaint);

    // End indicator dot
    final endAngle = startAngle + sweepAngle;
    final dotPos = center + Offset(math.cos(endAngle), math.sin(endAngle)) * radius;
    canvas.drawCircle(
      dotPos,
      5,
      Paint()..color = const Color(0xFF86EFAC),
    );
  }

  @override
  bool shouldRepaint(_EmeraldGaugePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _TelemetryWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..strokeWidth = 1;

    for (var i = 1; i <= 3; i++) {
      final y = size.height * (i / 4);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    _drawWave(
      canvas,
      size,
      color: AppTheme.cyan,
      pts: const [0.72, 0.35, 0.56, 0.22, 0.45, 0.26, 0.18],
      fill: true,
    );
    _drawWave(
      canvas,
      size,
      color: AppTheme.emerald,
      pts: const [0.85, 0.62, 0.38, 0.52, 0.28, 0.34, 0.14],
    );
    _drawWave(
      canvas,
      size,
      color: AppTheme.coral,
      pts: const [0.90, 0.78, 0.72, 0.62, 0.58, 0.42, 0.32],
    );
  }

  void _drawWave(
    Canvas canvas,
    Size size, {
    required Color color,
    required List<double> pts,
    bool fill = false,
  }) {
    final path = Path();
    final stepX = size.width / (pts.length - 1);
    for (var i = 0; i < pts.length; i++) {
      final x = i * stepX;
      final y = size.height * pts[i];
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        final prevX = (i - 1) * stepX;
        final prevY = size.height * pts[i - 1];
        final midX = (prevX + x) / 2;
        path.cubicTo(midX, prevY, midX, y, x, y);
      }
    }

    if (fill) {
      final fillPath = Path.from(path)
        ..lineTo(size.width, size.height)
        ..lineTo(0, size.height)
        ..close();
      final fillPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color.withValues(alpha: 0.26),
            Colors.transparent,
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
      canvas.drawPath(fillPath, fillPaint);
    }

    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..color = color;
    canvas.drawPath(path, strokePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
