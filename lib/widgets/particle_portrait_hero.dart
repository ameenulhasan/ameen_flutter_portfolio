import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class _ParticleBucket {
  _ParticleBucket({
    required this.color,
    required this.strokeWidth,
  });

  final Color color;
  final double strokeWidth;
  final List<_DotPoint> points = [];
}

class _DotPoint {
  _DotPoint({
    required this.nx,
    required this.ny,
    required this.phase,
    required this.burstAngle,
    required this.burstDist,
  });

  final double nx;
  final double ny;
  final double phase;
  final double burstAngle;
  final double burstDist;
}

class ParticlePortraitHero extends StatefulWidget {
  const ParticlePortraitHero({super.key});

  @override
  State<ParticlePortraitHero> createState() => _ParticlePortraitHeroState();
}

class _ParticlePortraitHeroState extends State<ParticlePortraitHero>
    with TickerProviderStateMixin {
  static const String _assetPath = 'assets/images/ameen_portrait.png';

  late final AnimationController _introController;
  late final AnimationController _revealController;
  late final AnimationController _ambientController;

  List<_ParticleBucket> _buckets = const [];
  ui.Image? _decodedImage;
  Offset? _pointerNormalized;
  bool _isRevealed = false;
  bool _isReady = false;

  @override
  void initState() {
    super.initState();
    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
    _revealController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    );
    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    unawaited(_loadAndSamplePortrait());
  }

  @override
  void dispose() {
    _introController.dispose();
    _revealController.dispose();
    _ambientController.dispose();
    _decodedImage?.dispose();
    super.dispose();
  }

  Future<void> _loadAndSamplePortrait() async {
    try {
      final data = await rootBundle.load(_assetPath);
      final bytes = data.buffer.asUint8List();
      final completer = Completer<ui.Image>();
      ui.decodeImageFromList(bytes, completer.complete);
      final image = await completer.future;
      final byteData = await image.toByteData(format: ui.ImageByteFormat.rawRgba);

      if (!mounted || byteData == null) {
        image.dispose();
        return;
      }

      final sampled = _samplePortraitParticles(
        rgba: byteData.buffer.asUint8List(),
        width: image.width,
        height: image.height,
      );

      setState(() {
        _decodedImage = image;
        _buckets = sampled;
        _isReady = true;
      });
      unawaited(_introController.forward());
    } catch (_) {
      if (mounted) {
        setState(() {
          _isReady = true;
        });
        unawaited(_introController.forward());
      }
    }
  }

  List<_ParticleBucket> _samplePortraitParticles({
    required Uint8List rgba,
    required int width,
    required int height,
  }) {
    final rng = math.Random(42);

    // Rich crimson-to-fiery-orange particle palette matching the video
    final deepCrimson = _ParticleBucket(
      color: const Color(0xFF9E190E),
      strokeWidth: 1.05,
    );
    final midCrimson = _ParticleBucket(
      color: const Color(0xFFD92B14),
      strokeWidth: 1.15,
    );
    final fieryOrange = _ParticleBucket(
      color: const Color(0xFFFF4B08),
      strokeWidth: 1.30,
    );
    final rimNeon = _ParticleBucket(
      color: const Color(0xFFFF7216),
      strokeWidth: 1.65,
    );

    const step = 3;
    const step2 = step * 2;

    for (var y = step2; y < height - step2; y += step) {
      final ny = y / height;
      final bottomTaper = ny > 0.76
          ? (1.0 - ((ny - 0.76) / 0.24)).clamp(0.0, 1.0)
          : 1.0;

      for (var x = step2; x < width - step2; x += step) {
        final offset = (y * width + x) * 4;
        final r = rgba[offset];
        final g = rgba[offset + 1];
        final b = rgba[offset + 2];
        final a = rgba[offset + 3];
        if (a < 80) continue;

        final lum = (0.299 * r + 0.587 * g + 0.114 * b) / 255.0;

        final aL2 = rgba[(y * width + (x - step2)) * 4 + 3];
        final aR2 = rgba[(y * width + (x + step2)) * 4 + 3];
        final aU2 = rgba[((y - step2) * width + x) * 4 + 3];
        final aD2 = rgba[((y + step2) * width + x) * 4 + 3];
        final isRim = a > 150 &&
            ny < 0.77 &&
            (aL2 < 70 || aR2 < 70 || aU2 < 70 || aD2 < 70);

        final rOff = (y * width + (x + step)) * 4;
        final dOff = ((y + step) * width + x) * 4;
        final lumR =
            (0.299 * rgba[rOff] + 0.587 * rgba[rOff + 1] + 0.114 * rgba[rOff + 2]) /
                255.0;
        final lumD =
            (0.299 * rgba[dOff] + 0.587 * rgba[dOff + 1] + 0.114 * rgba[dOff + 2]) /
                255.0;
        final edgeStrength = ((lum - lumR).abs() + (lum - lumD).abs()) * 1.9;

        final alphaRatio = (a / 255.0) * bottomTaper;
        final density = isRim
            ? 0.96 * bottomTaper
            : ((0.56 + lum * 0.34 + edgeStrength * 0.36) * alphaRatio)
                .clamp(0.0, 0.94);

        if (rng.nextDouble() > density) continue;

        final jitterX = (rng.nextDouble() - 0.5) * (step / width) * 1.15;
        final jitterY = (rng.nextDouble() - 0.5) * (step / height) * 1.15;

        final pt = _DotPoint(
          nx: (x / width) + jitterX,
          ny: ny + jitterY,
          phase: rng.nextDouble() * math.pi * 2,
          burstAngle: rng.nextDouble() * math.pi * 2,
          burstDist: 0.03 + rng.nextDouble() * 0.10,
        );

        if (isRim || edgeStrength > 0.30) {
          rimNeon.points.add(pt);
        } else if (lum > 0.42 || edgeStrength > 0.14) {
          fieryOrange.points.add(pt);
        } else if (lum > 0.16) {
          midCrimson.points.add(pt);
        } else {
          deepCrimson.points.add(pt);
        }
      }
    }

    return [deepCrimson, midCrimson, fieryOrange, rimNeon];
  }

  void _toggleReveal() {
    setState(() {
      _isRevealed = !_isRevealed;
    });
    if (_isRevealed) {
      unawaited(_revealController.forward());
    } else {
      unawaited(_revealController.reverse());
    }
  }

  Size _computePortraitDrawSize(double stageW, double stageH, double aspect) {
    final isMobile = stageW < 600;
    final isTablet = stageW >= 600 && stageW < 1024;

    final maxH = isMobile
        ? stageH * 0.78
        : (isTablet ? stageH * 0.84 : stageH * 0.90);
    final maxW = isMobile
        ? stageW * 1.28
        : (isTablet ? stageW * 0.86 : stageW * 0.74);

    var drawH = maxH;
    var drawW = drawH * aspect;
    if (drawW > maxW) {
      drawW = maxW;
      drawH = drawW / aspect;
    }
    return Size(drawW, drawH);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final stageWidth = constraints.maxWidth;
        final stageHeight = constraints.maxHeight;
        final safeTop = MediaQuery.paddingOf(context).top;
        final isMobile = stageWidth < 600;
        final isTablet = stageWidth >= 600 && stageWidth < 1024;
        final aspect = _decodedImage == null
            ? (760.0 / 763.0)
            : _decodedImage!.width / _decodedImage!.height;
        final portraitSize = _computePortraitDrawSize(
          stageWidth,
          stageHeight,
          aspect,
        );

        return Container(
          width: stageWidth,
          height: stageHeight,
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(-0.08, isMobile ? 0.30 : 0.58),
              radius: isMobile ? 0.96 : 1.02,
              colors: const [
                Color(0xFF565960),
                Color(0xFF1B1D24),
                Color(0xFF07080C),
              ],
            ),
          ),
          child: MouseRegion(
            onHover: (event) {
              final box = context.findRenderObject() as RenderBox?;
              if (box == null) return;
              final local = box.globalToLocal(event.position);
              setState(() {
                _pointerNormalized = Offset(
                  (local.dx / box.size.width).clamp(0.0, 1.0),
                  (local.dy / box.size.height).clamp(0.0, 1.0),
                );
              });
            },
            onExit: (_) => setState(() => _pointerNormalized = null),
            child: AnimatedBuilder(
              animation: Listenable.merge([
                _introController,
                _revealController,
                _ambientController,
              ]),
              builder: (context, _) {
                final intro = _introController.value;
                final reveal = Curves.easeInOutCubic.transform(
                  _revealController.value,
                );

                // Phase 1 (0.00 - 0.32): 000 -> 100 loader
                // Phase 2 (0.32 - 0.56): Orange throat orb collapses -> particles expand into head/shoulders
                // Phase 3 (0.56 - 1.00): DEVELOPER text fades in behind portrait
                final loaderProgress = (intro / 0.30).clamp(0.0, 1.0);
                final loaderFade = (1.0 - ((intro - 0.30) / 0.12)).clamp(0.0, 1.0);
                final loaderDigits = (loaderProgress * 100).round().toString().padLeft(3, '0');

                final formProgress = ((intro - 0.32) / 0.50).clamp(0.0, 1.0);
                final formedEased = Curves.easeOutCubic.transform(formProgress);
                final orbGlow = intro >= 0.28 && intro <= 0.62
                    ? math.sin(((intro - 0.28) / 0.34) * math.pi).clamp(0.0, 1.0)
                    : 0.0;
                final textOpacity =
                    Curves.easeOut.transform(((intro - 0.52) / 0.40).clamp(0.0, 1.0));

                final portraitBottomGap = isMobile
                    ? (stageHeight * 0.03).clamp(12.0, 26.0)
                    : 0.0;
                final portraitTop =
                    stageHeight - portraitBottomGap - portraitSize.height;

                final textScaleX = isMobile ? 1.0 : 0.88;
                final textScaleY = isMobile ? 2.35 : (isTablet ? 1.48 : 1.38);
                final devHeight =
                    isMobile ? portraitSize.height * 0.46 : stageHeight * 0.46;
                final devTop = isMobile
                    ? (portraitTop + portraitSize.height * 0.33)
                    : ((stageHeight - devHeight) *
                        (1.0 + (isTablet ? 0.14 : 0.16)) *
                        0.5);
                final flareTop = devTop + devHeight * 0.54;
                final buttonBottom = isMobile
                    ? (portraitBottomGap + 18.0).clamp(24.0, 52.0)
                    : stageHeight * 0.08;

                // Synchronize DEVELOPER top-to-bottom red wipe with portrait scanY
                final globalScanY = portraitTop + portraitSize.height * reveal;

                return Stack(
                  fit: StackFit.expand,
                  children: [
                    // Glowing horizontal light flare across middle of DEVELOPER
                    Positioned(
                      top: flareTop,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 2.0,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.white.withValues(alpha: 0.24),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),

                    // DEVELOPER typography with silver -> red top-to-bottom wipe synced to reveal!
                    Positioned(
                      top: devTop,
                      left: isMobile ? stageWidth * 0.01 : stageWidth * 0.025,
                      right: isMobile ? stageWidth * 0.01 : stageWidth * 0.025,
                      height: devHeight,
                      child: Opacity(
                        opacity: textOpacity,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            // Base silver-gray metallic DEVELOPER
                            _buildDeveloperText(
                              textScaleX: textScaleX,
                              textScaleY: textScaleY,
                              isMobile: isMobile,
                              topColor: const Color(0xFFE6DFD3),
                              midColor: const Color(0xFF6B6760),
                            ),
                            // Red DEVELOPER wiping top-to-bottom above globalScanY
                            if (reveal > 0.005)
                              ClipRect(
                                clipper: _SyncedTextWipeClipper(
                                  wipeFraction: ((globalScanY - devTop) /
                                          devHeight)
                                      .clamp(0.0, 1.0),
                                ),
                                child: _buildDeveloperText(
                                  textScaleX: textScaleX,
                                  textScaleY: textScaleY,
                                  isMobile: isMobile,
                                  topColor: const Color(0xFFFF3800),
                                  midColor: const Color(0xFF9F110B),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),

                    // Revealed real photo ONLY visible above top-to-bottom scanner edge
                    if (_decodedImage != null && reveal > 0.005)
                      Positioned(
                        top: portraitTop,
                        left: (stageWidth - portraitSize.width) * 0.5,
                        width: portraitSize.width,
                        height: portraitSize.height,
                        child: ClipRect(
                          clipper: _TopToBottomRevealClipper(progress: reveal),
                          child: ShaderMask(
                            blendMode: BlendMode.dstIn,
                            shaderCallback: (bounds) {
                              final stop = (reveal - 0.04).clamp(0.0, 1.0);
                              final end = reveal.clamp(0.0, 1.0);
                              if (reveal >= 0.98) {
                                return LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  stops: isMobile
                                      ? const [0.0, 0.78, 1.0]
                                      : const [0.0, 1.0],
                                  colors: isMobile
                                      ? const [
                                          Colors.white,
                                          Colors.white,
                                          Colors.transparent,
                                        ]
                                      : const [Colors.white, Colors.white],
                                ).createShader(bounds);
                              }
                              return LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                stops: [0.0, stop, end, 1.0],
                                colors: const [
                                  Colors.white,
                                  Colors.white,
                                  Colors.transparent,
                                  Colors.transparent,
                                ],
                              ).createShader(bounds);
                            },
                            child: Image.asset(
                              _assetPath,
                              fit: BoxFit.contain,
                              alignment: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                      ),

                    // Pure glowing particle cloud + throat orb burst + white/amber scanner dissolve band
                    CustomPaint(
                      painter: _VideoMatchParticlePainter(
                        buckets: _buckets,
                        formProgress: formedEased,
                        revealProgress: reveal,
                        orbGlow: orbGlow,
                        ambientPhase: _ambientController.value * math.pi * 2,
                        pointerNormalized: _pointerNormalized,
                        portraitSize: portraitSize,
                        portraitTop: portraitTop,
                      ),
                    ),

                    // Top-left hero name header matching DEVELOPER metallic tone
                    Positioned(
                      top: safeTop + (isMobile ? 24 : 26),
                      left: isMobile ? 18 : 34,
                      right: isMobile ? 18 : null,
                      child: IgnorePointer(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Hello,',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: const Color(0xFFE6DFD3)
                                    .withValues(alpha: 0.85),
                                fontSize: isMobile ? 19 : (isTablet ? 18 : 20),
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withValues(alpha: 0.45),
                                    blurRadius: 10,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: isMobile ? 4 : 2),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "I'm Ameenul Hasan A",
                                maxLines: 1,
                                style: TextStyle(
                                  color: const Color(0xFFE6DFD3),
                                  fontSize:
                                      isMobile ? 30 : (isTablet ? 32 : 38),
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.5,
                                  shadows: [
                                    Shadow(
                                      color:
                                          Colors.black.withValues(alpha: 0.45),
                                      blurRadius: 12,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Intro 000 -> 100 circular progress loader
                    if (!_isReady || loaderFade > 0.02)
                      Center(
                        child: Opacity(
                          opacity: _isReady ? loaderFade : 1.0,
                          child: SizedBox(
                            width: 74,
                            height: 74,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                CircularProgressIndicator(
                                  value: _isReady ? loaderProgress : null,
                                  strokeWidth: 1.2,
                                  color: const Color(0xFFFF4500),
                                  backgroundColor:
                                      Colors.white.withValues(alpha: 0.14),
                                ),
                                Text(
                                  _isReady ? loaderDigits : '000',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                    // Minimal centered REVEAL / BACK TO DOTS pill
                    Positioned(
                      bottom: buttonBottom,
                      left: 0,
                      right: 0,
                      child: Opacity(
                        opacity: ((formedEased - 0.35) / 0.65).clamp(0.0, 1.0),
                        child: Center(
                          child: GestureDetector(
                            onTap: _toggleReveal,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.48),
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.22),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _isRevealed
                                        ? Icons.grain_rounded
                                        : Icons.adjust,
                                    size: 13,
                                    color: Colors.white.withValues(alpha: 0.85),
                                  ),
                                  const SizedBox(width: 7),
                                  Text(
                                    _isRevealed ? 'BACK TO DOTS' : 'REVEAL',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildDeveloperText({
    required double textScaleX,
    required double textScaleY,
    required bool isMobile,
    required Color topColor,
    required Color midColor,
  }) {
    return FittedBox(
      fit: BoxFit.contain,
      child: Transform.scale(
        scaleX: textScaleX,
        scaleY: textScaleY,
        child: ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0.0, 0.56, 0.96],
              colors: [
                topColor,
                midColor,
                Colors.transparent,
              ],
            ).createShader(bounds);
          },
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 4 : 30,
              vertical: 22,
            ),
            child: const Text(
              'DEVELOPER',
              style: TextStyle(
                fontFamily: 'Impact',
                fontFamilyFallback: ['Anton', 'Arial Black', 'sans-serif'],
                fontSize: 320,
                fontWeight: FontWeight.w900,
                letterSpacing: -2,
                color: Colors.white,
                height: 0.92,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TopToBottomRevealClipper extends CustomClipper<Rect> {
  const _TopToBottomRevealClipper({required this.progress});

  final double progress;

  @override
  Rect getClip(Size size) {
    return Rect.fromLTWH(0, 0, size.width, size.height * progress);
  }

  @override
  bool shouldReclip(_TopToBottomRevealClipper oldClipper) {
    return oldClipper.progress != progress;
  }
}

class _SyncedTextWipeClipper extends CustomClipper<Rect> {
  const _SyncedTextWipeClipper({required this.wipeFraction});

  final double wipeFraction;

  @override
  Rect getClip(Size size) {
    return Rect.fromLTWH(0, 0, size.width, size.height * wipeFraction);
  }

  @override
  bool shouldReclip(_SyncedTextWipeClipper oldClipper) {
    return oldClipper.wipeFraction != wipeFraction;
  }
}

class _VideoMatchParticlePainter extends CustomPainter {
  const _VideoMatchParticlePainter({
    required this.buckets,
    required this.formProgress,
    required this.revealProgress,
    required this.orbGlow,
    required this.ambientPhase,
    required this.pointerNormalized,
    required this.portraitSize,
    required this.portraitTop,
  });

  final List<_ParticleBucket> buckets;
  final double formProgress;
  final double revealProgress;
  final double orbGlow;
  final double ambientPhase;
  final Offset? pointerNormalized;
  final Size portraitSize;
  final double portraitTop;

  @override
  void paint(Canvas canvas, Size size) {
    final drawWidth = portraitSize.width;
    final drawHeight = portraitSize.height;
    final left = (size.width - drawWidth) * 0.5;
    final top = portraitTop;
    final throatCenter = Offset(left + drawWidth * 0.48, top + drawHeight * 0.56);

    // Glowing throat orb during intro particle burst (matches 00:01 in video!)
    if (orbGlow > 0.02) {
      final orbRadius = 26.0 + orbGlow * 22.0;
      final orbPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFFFB74D).withValues(alpha: orbGlow * 0.9),
            const Color(0xFFFF4500).withValues(alpha: orbGlow * 0.65),
            Colors.transparent,
          ],
        ).createShader(Rect.fromCircle(center: throatCenter, radius: orbRadius));
      canvas.drawCircle(throatCenter, orbRadius, orbPaint);
    }

    if (buckets.isEmpty || formProgress <= 0.01) return;

    final scanY = top + drawHeight * revealProgress;
    final isScanning = revealProgress > 0.008 && revealProgress < 0.992;
    final hasPointer = pointerNormalized != null;
    final px = hasPointer ? pointerNormalized!.dx * size.width : 0.0;
    final py = hasPointer ? pointerNormalized!.dy * size.height : 0.0;

    final baseAlpha = formProgress * (1.0 - revealProgress * 0.88);
    if (baseAlpha > 0.02) {
      final scanSparkCoords = isScanning ? Float32List(2800) : null;
      var scanSparkCount = 0;

      for (final bucket in buckets) {
        if (bucket.points.isEmpty) continue;
        final coords = Float32List(bucket.points.length * 2);
        var count = 0;

        for (final p in bucket.points) {
          final targetX = left + p.nx * drawWidth;
          final targetY = top + p.ny * drawHeight;

          // Burst outward from throat orb during intro
          final burstX = throatCenter.dx + math.cos(p.burstAngle) * (drawWidth * p.burstDist);
          final burstY = throatCenter.dy + math.sin(p.burstAngle) * (drawHeight * p.burstDist);

          var x = ui.lerpDouble(burstX, targetX, formProgress)!;
          var y = ui.lerpDouble(burstY, targetY, formProgress)!;

          x += math.sin(ambientPhase + p.phase) * 0.55;
          y += math.cos(ambientPhase * 0.9 + p.phase) * 0.55;

          if (hasPointer) {
            final dx = x - px;
            final dy = y - py;
            final distSq = dx * dx + dy * dy;
            const influenceRadius = 72.0;
            if (distSq > 0.1 && distSq < influenceRadius * influenceRadius) {
              final dist = math.sqrt(distSq);
              final push = (1.0 - dist / influenceRadius) * 20.0;
              x += (dx / dist) * push;
              y += (dy / dist) * push;
            }
          }

          if (revealProgress > 0.005) {
            if (y < scanY - 14) {
              continue;
            }
            // Crystalline white-silver dissolve particles along scan front
            if (isScanning &&
                (y - scanY).abs() <= 20 &&
                scanSparkCoords != null &&
                scanSparkCount + 2 <= scanSparkCoords.length) {
              scanSparkCoords[scanSparkCount++] =
                  x + math.cos(ambientPhase * 4 + p.phase) * 2.5;
              scanSparkCoords[scanSparkCount++] =
                  y + math.sin(ambientPhase * 4 + p.phase) * 4.5;
            }
          }

          coords[count++] = x;
          coords[count++] = y;
        }

        if (count > 0) {
          final paint = Paint()
            ..color = bucket.color.withValues(alpha: baseAlpha.clamp(0.0, 1.0))
            ..strokeWidth = bucket.strokeWidth
            ..strokeCap = StrokeCap.round;
          canvas.drawRawPoints(
            ui.PointMode.points,
            Float32List.sublistView(coords, 0, count),
            paint,
          );
        }
      }

      if (isScanning && scanSparkCoords != null && scanSparkCount > 0) {
        final sparkPaint = Paint()
          ..color = Colors.white.withValues(alpha: 0.82)
          ..strokeWidth = 1.9
          ..strokeCap = StrokeCap.round;
        canvas.drawRawPoints(
          ui.PointMode.points,
          Float32List.sublistView(scanSparkCoords, 0, scanSparkCount),
          sparkPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_VideoMatchParticlePainter oldDelegate) {
    return oldDelegate.formProgress != formProgress ||
        oldDelegate.revealProgress != revealProgress ||
        oldDelegate.orbGlow != orbGlow ||
        oldDelegate.ambientPhase != ambientPhase ||
        oldDelegate.pointerNormalized != pointerNormalized ||
        oldDelegate.portraitSize != portraitSize ||
        oldDelegate.portraitTop != portraitTop ||
        oldDelegate.buckets != buckets;
  }
}
