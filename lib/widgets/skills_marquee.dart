import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../models/portfolio_models.dart';
import 'skill_brand_icons.dart';

class SkillsMarquee extends StatefulWidget {
  const SkillsMarquee({
    super.key,
    required this.groups,
  });

  final List<SkillGroup> groups;

  @override
  State<SkillsMarquee> createState() => _SkillsMarqueeState();
}

class _SkillsMarqueeState extends State<SkillsMarquee>
    with TickerProviderStateMixin {
  late final AnimationController _slideController;
  late final AnimationController _autoAdvanceController;

  int _activeIndex = 0;
  double _fromPosition = 0.0;
  double _targetPosition = 0.0;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    );
    _autoAdvanceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5200),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed &&
            mounted &&
            !_isHovered &&
            widget.groups.length > 1) {
          _stepBy(1, restartAuto: false);
          _autoAdvanceController.forward(from: 0.0);
        }
      });

    if (widget.groups.length > 1) {
      _autoAdvanceController.forward();
    }
  }

  @override
  void dispose() {
    _slideController.dispose();
    _autoAdvanceController.dispose();
    super.dispose();
  }

  double get _currentPosition {
    final t = Curves.easeOutCubic.transform(_slideController.value);
    return _fromPosition + (_targetPosition - _fromPosition) * t;
  }

  void _stepBy(int delta, {bool restartAuto = true}) {
    final n = widget.groups.length;
    if (n <= 1) return;

    final current = _currentPosition;
    setState(() {
      _fromPosition = current;
      _targetPosition = current.roundToDouble() + delta;
      _activeIndex = ((_targetPosition.round() % n) + n) % n;
    });
    _slideController.forward(from: 0.0);

    if (restartAuto && !_isHovered) {
      _autoAdvanceController.forward(from: 0.0);
    }
  }

  void _goToOffset(double signedSteps) {
    if (signedSteps.abs() < 0.1) return;
    _stepBy(signedSteps.round());
  }

  double _wrappedOffset(int index, double pos, int count) {
    var diff = (index - pos) % count;
    if (diff > count / 2) diff -= count;
    if (diff < -count / 2) diff += count;
    return diff;
  }

  @override
  Widget build(BuildContext context) {
    final groups = widget.groups;
    if (groups.isEmpty) return const SizedBox.shrink();

    final count = groups.length;
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxW = constraints.maxWidth;
        final isMobile = maxW < 600;
        final isTablet = maxW >= 600 && maxW < 1024;

        final cardWidth = isMobile
            ? (maxW - 4).clamp(290.0, 440.0)
            : (isTablet
                ? math.min(maxW - 40, 620.0)
                : math.min(maxW * 0.62, 680.0));
        final cardHeight = isMobile ? 320.0 : 330.0;
        final stageHeight = cardHeight + 20.0;
        final sideOffset = isMobile
            ? maxW * 0.36
            : (isTablet
                ? math.min(maxW * 0.34, 290.0)
                : math.min(maxW * 0.33, 455.0));

        return Column(
          children: [
            MouseRegion(
              onEnter: (_) {
                _isHovered = true;
                _autoAdvanceController.stop();
              },
              onExit: (_) {
                _isHovered = false;
                if (count > 1) _autoAdvanceController.forward(from: 0.0);
              },
              child: GestureDetector(
                onHorizontalDragEnd: (details) {
                  final v = details.primaryVelocity ?? 0;
                  if (v < -180) _stepBy(1);
                  if (v > 180) _stepBy(-1);
                },
                child: ClipRect(
                  child: SizedBox(
                    width: maxW,
                    height: stageHeight,
                    child: AnimatedBuilder(
                      animation: _slideController,
                      builder: (context, _) {
                        final pos = _currentPosition;
                        final orderedIndices = List.generate(count, (i) => i)
                          ..sort((a, b) {
                            final da = _wrappedOffset(a, pos, count).abs();
                            final db = _wrappedOffset(b, pos, count).abs();
                            return db.compareTo(da);
                          });

                        return Stack(
                          alignment: Alignment.center,
                          children: orderedIndices.map((index) {
                            final rel = _wrappedOffset(index, pos, count);
                            final absRel = rel.abs();
                            final scale = (1.0 - absRel * 0.24).clamp(0.56, 1.0);
                            final opacity = absRel >= 1.55
                                ? 0.0
                                : (1.0 - absRel * 0.56).clamp(0.0, 1.0);
                            final dx = rel * sideOffset;
                            final dy = absRel * 8.0;
                            final rotY = (-rel * 0.16).clamp(-0.24, 0.24);

                            final matrix = Matrix4.identity()
                              ..setEntry(3, 2, 0.001)
                              ..rotateY(rotY);

                            return Transform.translate(
                              offset: Offset(dx, dy),
                              child: Transform.scale(
                                scale: scale,
                                child: Transform(
                                  alignment: Alignment.center,
                                  transform: matrix,
                                  child: Opacity(
                                    opacity: opacity,
                                    child: IgnorePointer(
                                      ignoring: opacity < 0.05,
                                      child: GestureDetector(
                                        behavior: HitTestBehavior.opaque,
                                        onTap: absRel > 0.25
                                            ? () => _goToOffset(rel)
                                            : null,
                                        child: _buildSkillCard(
                                          theme: theme,
                                          group: groups[index],
                                          width: cardWidth,
                                          height: cardHeight,
                                          isCentered: absRel < 0.35,
                                          isMobile: isMobile,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            // Clean transparent navigation arrows + glowing indicator pills (no background box)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _navButton(
                  icon: Icons.arrow_back_ios_new_rounded,
                  tooltip: 'Previous skill category',
                  onTap: () => _stepBy(-1),
                ),
                const SizedBox(width: 10),
                ...List.generate(count, (i) {
                  final isSelected = i == _activeIndex;
                  final dotColor = theme.colorScheme.primary;
                  return GestureDetector(
                    onTap: () {
                      final rel = _wrappedOffset(
                        i,
                        _currentPosition,
                        count,
                      );
                      _goToOffset(rel);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 6,
                      ),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeOutCubic,
                        width: isSelected ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(999),
                          color: isSelected
                              ? dotColor
                              : Colors.white.withValues(alpha: 0.24),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: dotColor.withValues(alpha: 0.55),
                                    blurRadius: 10,
                                  ),
                                ]
                              : const [],
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(width: 10),
                _navButton(
                  icon: Icons.arrow_forward_ios_rounded,
                  tooltip: 'Next skill category',
                  onTap: () => _stepBy(1),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _navButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, size: 15, color: Colors.white.withValues(alpha: 0.78)),
        ),
      ),
    );
  }

  Widget _buildSkillCard({
    required ThemeData theme,
    required SkillGroup group,
    required double width,
    required double height,
    required bool isCentered,
    required bool isMobile,
  }) {
    final badgeColor = theme.colorScheme.primary;
    final borderColor = isCentered
        ? badgeColor.withValues(alpha: 0.55)
        : Colors.white.withValues(alpha: 0.12);

    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.all(isMobile ? 16 : 22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: borderColor, width: isCentered ? 1.4 : 1.0),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF151C28).withValues(alpha: isCentered ? 0.96 : 0.78),
            const Color(0xFF0C1018).withValues(alpha: isCentered ? 0.98 : 0.82),
          ],
        ),
        boxShadow: isCentered
            ? [
                BoxShadow(
                  color: badgeColor.withValues(alpha: 0.16),
                  blurRadius: 34,
                  offset: const Offset(0, 14),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.55),
                  blurRadius: 28,
                  offset: const Offset(0, 12),
                ),
              ]
            : const [],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(isMobile ? 9 : 11),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
                ),
                child: SkillCategoryBrandIcon(
                  title: group.title,
                  size: isMobile ? 26 : 34,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  group.title,
                  maxLines: isMobile ? 2 : 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: isMobile ? 17.5 : 22,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: isMobile ? 148 : 175),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 10 : 13,
                    vertical: isMobile ? 6 : 7,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: badgeColor.withValues(alpha: 0.42),
                    ),
                  ),
                  child: Text(
                    group.proficiencyLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: isMobile ? 10.5 : 12.5,
                      fontWeight: FontWeight.w700,
                      color: badgeColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Wrap(
                spacing: isMobile ? 7 : 10,
                runSpacing: isMobile ? 8 : 10,
                runAlignment: WrapAlignment.center,
                children: group.skills
                    .map(
                      (skill) => Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 10 : 13,
                          vertical: isMobile ? 6.5 : 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.055),
                          borderRadius: BorderRadius.circular(11),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.14),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SkillBrandIcon(
                              skill: skill,
                              size: isMobile ? 18 : 22,
                            ),
                            const SizedBox(width: 7),
                            Flexible(
                              child: Text(
                                skill,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: isMobile ? 12.5 : 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white.withValues(alpha: 0.94),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
