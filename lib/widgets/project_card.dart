import 'package:material_ui/material_ui.dart';

import '../models/portfolio_models.dart';
import '../theme/app_theme.dart';
import 'skill_brand_icons.dart';

class _ShowcaseMeta {
  const _ShowcaseMeta({
    required this.shortName,
    required this.signalTag,
    required this.metricBadge,
    required this.accentColor,
    required this.roleScope,
    required this.architectureFocus,
    required this.overview,
  });

  final String shortName;
  final String signalTag;
  final String metricBadge;
  final Color accentColor;
  final String roleScope;
  final String architectureFocus;
  final String overview;
}

/// Full-width Interactive Master-Detail Project Showcase with larger cards & page switching.
class ProjectSignalLedger extends StatefulWidget {
  const ProjectSignalLedger({
    super.key,
    required this.projects,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final List<ProjectItem> projects;
  final ProjectCategory selectedCategory;
  final ValueChanged<ProjectCategory> onCategorySelected;

  @override
  State<ProjectSignalLedger> createState() => _ProjectSignalLedgerState();
}

class _ProjectSignalLedgerState extends State<ProjectSignalLedger> {
  int _activeIndex = 0;

  @override
  void didUpdateWidget(covariant ProjectSignalLedger oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedCategory != widget.selectedCategory ||
        _activeIndex >= widget.projects.length) {
      _activeIndex = 0;
    }
  }

  _ShowcaseMeta _metaFor(ProjectItem project) {
    final lower = project.title.toLowerCase();
    if (lower.contains('sbioa')) {
      return const _ShowcaseMeta(
        shortName: 'SBIOA ERP System',
        signalTag: 'JAVA BACKEND',
        metricBadge: '250+ Tables',
        accentColor: AppTheme.flutterAccent,
        roleScope: 'Java Backend Developer · Multi-Tenant ERP',
        architectureFocus: 'Spring Boot · MySQL + MongoDB · JWT RBAC · FCM',
        overview:
            'Built and maintained the core multi-tenant backend microservices powering academic and administrative workflows across SBIOA schools and colleges with strict JWT authentication and role/tenant isolation. Designed comprehensive JPA entities, MySQL schemas, and foreign-key relationships spanning 250+ relational tables across Degree, Department, Semester, Batch, Subject, Regulation, and Curriculum modules, alongside MongoDB collections for flexible academic records. Delivered production APIs covering exams, attendance, timetables, fee management, circulars, placements, parent portal access, and real-time Firebase push notifications, while enforcing quality via SonarQube gates and JUnit/Mockito tests.',
      );
    }
    if (lower.contains('ats') || lower.contains('recruitment')) {
      return const _ShowcaseMeta(
        shortName: 'Recruitment ATS + AI',
        signalTag: 'AI + SPRING',
        metricBadge: 'AI + RBAC',
        accentColor: AppTheme.flutterAccent,
        roleScope: 'Backend Engineer · Auth, Portal & Admin Services',
        architectureFocus: 'Microservices · Gemini / LangChain4j · Apache POI',
        overview:
            'Architected an end-to-end microservices-based Applicant Tracking System comprising dedicated Auth, Career Portal, and Admin services secured by JWT authentication, role-based access control (RBAC), and OTP email verification. On the candidate side, implemented Google and LinkedIn social sign-in, job browsing with AI-recommended positions, and automated resume upload powered by Gemini and LangChain4j to parse CVs into structured profiles. On the Admin backend, built candidate/position management, an AI interview question generator and answer validator, real-time hiring analytics, audit logs, Excel bulk migration, and Apache POI reports.',
      );
    }
    if (lower.contains('ozono')) {
      return const _ShowcaseMeta(
        shortName: 'Ozono Carbon Core',
        signalTag: 'CARBON CORE',
        metricBadge: 'Auth + Master',
        accentColor: AppTheme.emerald,
        roleScope: 'Backend Engineer · Security & Rule Engine',
        architectureFocus: 'Spring Security · JWT Session · Validation Workflows',
        overview:
            'Engineered the foundational Auth and Master microservices driving enterprise carbon credit lifecycle tracking, emission validation, and automated AI-assisted workflows. Implemented the Auth Service with robust JWT-based authentication, token lifecycle handling, and secure login workflows to safeguard multi-role access across sustainability operations. Designed and built the Master Service to translate complex functional domain requirements into scalable validation rules, carbon emission calculation engines, and dynamic data processing logic.',
      );
    }
    if (project.isFlutterHighlight || lower.contains('student')) {
      return const _ShowcaseMeta(
        shortName: 'Student & Notice App',
        signalTag: 'FLUTTER APP',
        metricBadge: 'Provider UI',
        accentColor: AppTheme.flutterAccent,
        roleScope: 'Mobile Developer (Intermediate · Self-Learned)',
        architectureFocus: 'Flutter · Dart · ChangeNotifier Provider · Local DB',
        overview:
            'Designed and built a cross-platform Flutter mobile application outside work to strengthen reactive UI architecture, clean separation of concerns, and maintainable mobile state patterns. Implemented structured multi-screen navigation across Home, Student Directory, and Notice Board workflows using clean Material UI components and reusable form validation. Managed application state reactively through Provider (NoticeProvider) and persisted records using dedicated local storage services organized cleanly across screens/, providers/, and services/ layers.',
      );
    }
    if (lower.contains('agribot')) {
      return const _ShowcaseMeta(
        shortName: 'AgriBot Tamil NLP',
        signalTag: 'NLP / PYTHON',
        metricBadge: 'Tamil NLP',
        accentColor: Color(0xFFA78BFA),
        roleScope: 'Final Year Team Project · NLP Pipeline',
        architectureFocus: 'Python · Transformer Models · Regional Tamil Corpus',
        overview:
            'Developed an AI-powered conversational assistant in Tamil as a final-year engineering team project to help farmers across Tamil Nadu access timely agricultural guidance. Built the NLP pipeline using Transformer-based language models trained on curated regional Tamil farming query datasets, outperforming rigid rule-based chatbots on natural phrasing variations. Delivered real-time crop advisory, localized weather insights, and market trend updates tailored for regional accessibility.',
      );
    }
    return const _ShowcaseMeta(
      shortName: 'Spring Boot POCs',
      signalTag: 'OPEN SOURCE',
      metricBadge: '5+ POCs',
      accentColor: AppTheme.cyan,
      roleScope: 'Backend Architecture Practice · GitHub',
      architectureFocus: 'Java 17 · Spring Boot · GraphQL · MongoDB · OpenAI',
      overview:
          'Built a focused collection of backend proof-of-concept repositories exploring production architecture patterns, database modeling, and LLM integrations in Java 17 and Spring Boot. Implemented schema-first GraphQL resolvers in graphQL to prevent over-fetching, relational MySQL CRUD workflows in BookingPOCMySQL, and document-oriented order pipelines in OrderMongoDbPOC. Extended the backend stack with practical OpenAI API integrations across Chat-Ai and Orbit-Ai to validate prompt orchestration and conversational service design.',
    );
  }

  void _stepPage(int delta) {
    final count = widget.projects.length;
    if (count <= 1) return;
    setState(() {
      _activeIndex = ((_activeIndex + delta) % count + count) % count;
    });
  }

  @override
  Widget build(BuildContext context) {
    final projects = widget.projects;
    if (projects.isEmpty) return const SizedBox.shrink();

    final count = projects.length;
    final currentIdx = _activeIndex.clamp(0, count - 1);
    final activeProject = projects[currentIdx];
    final activeMeta = _metaFor(activeProject);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, chipConstraints) {
            final isWideChips = chipConstraints.maxWidth >= 600;
            return SizedBox(
              width: double.infinity,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < ProjectCategory.values.length; i++) ...[
                      if (i > 0) SizedBox(width: isWideChips ? 8 : 6),
                      ChoiceChip(
                        label: Text(
                          ProjectCategory.values[i].label,
                          style: TextStyle(fontSize: isWideChips ? 13.5 : 12),
                        ),
                        selected:
                            ProjectCategory.values[i] == widget.selectedCategory,
                        onSelected: (_) =>
                            widget.onCategorySelected(ProjectCategory.values[i]),
                        labelPadding: isWideChips
                            ? const EdgeInsets.symmetric(horizontal: 8)
                            : const EdgeInsets.symmetric(horizontal: 5),
                        padding: isWideChips
                            ? const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              )
                            : const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 2,
                              ),
                        visualDensity: isWideChips
                            ? VisualDensity.standard
                            : VisualDensity.compact,
                        materialTapTargetSize: isWideChips
                            ? MaterialTapTargetSize.padded
                            : MaterialTapTargetSize.shrinkWrap,
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            final isSplitWide = constraints.maxWidth >= 860;
            final isNarrow = constraints.maxWidth < 600;

            if (isSplitWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 330,
                    child: _buildSelectorRail(projects, currentIdx),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: _buildSpotlightStage(
                      context: context,
                      project: activeProject,
                      meta: activeMeta,
                      currentIdx: currentIdx,
                      count: count,
                      isNarrow: false,
                    ),
                  ),
                ],
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: List.generate(count, (i) {
                    final proj = projects[i];
                    final m = _metaFor(proj);
                    final isSelected = i == currentIdx;
                    final idxLabel = (i + 1).toString().padLeft(2, '0');
                    return InkWell(
                      onTap: () => setState(() => _activeIndex = i),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? m.accentColor.withValues(alpha: 0.14)
                              : const Color(0xFF10141D),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isSelected
                                ? m.accentColor.withValues(alpha: 0.65)
                                : Colors.white.withValues(alpha: 0.12),
                          ),
                        ),
                        child: Text(
                          '$idxLabel · ${m.shortName}',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight:
                                isSelected ? FontWeight.w700 : FontWeight.w500,
                            color: isSelected
                                ? Colors.white
                                : Colors.white.withValues(alpha: 0.72),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 16),
                _buildSpotlightStage(
                  context: context,
                  project: activeProject,
                  meta: activeMeta,
                  currentIdx: currentIdx,
                  count: count,
                  isNarrow: isNarrow,
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildSelectorRail(List<ProjectItem> projects, int currentIdx) {
    return Column(
      children: List.generate(projects.length, (i) {
        final project = projects[i];
        final meta = _metaFor(project);
        final isSelected = i == currentIdx;
        final idxLabel = (i + 1).toString().padLeft(2, '0');

        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: InkWell(
            onTap: () => setState(() => _activeIndex = i),
            borderRadius: BorderRadius.circular(14),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              decoration: BoxDecoration(
                color: isSelected
                    ? meta.accentColor.withValues(alpha: 0.11)
                    : const Color(0xFF0E121A),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isSelected
                      ? meta.accentColor.withValues(alpha: 0.62)
                      : Colors.white.withValues(alpha: 0.10),
                  width: isSelected ? 1.4 : 1.0,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: meta.accentColor.withValues(alpha: 0.12),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ]
                    : const [],
              ),
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? meta.accentColor.withValues(alpha: 0.18)
                          : Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Text(
                      idxLabel,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: isSelected
                            ? meta.accentColor
                            : Colors.white.withValues(alpha: 0.55),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          meta.signalTag,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                            color: meta.accentColor,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          meta.shortName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight:
                                isSelected ? FontWeight.w800 : FontWeight.w600,
                            color: isSelected
                                ? Colors.white
                                : Colors.white.withValues(alpha: 0.80),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.12),
                      ),
                    ),
                    child: Text(
                      meta.metricBadge,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: isSelected
                            ? meta.accentColor
                            : Colors.white.withValues(alpha: 0.62),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildSpotlightStage({
    required BuildContext context,
    required ProjectItem project,
    required _ShowcaseMeta meta,
    required int currentIdx,
    required int count,
    required bool isNarrow,
  }) {
    final theme = Theme.of(context);

    return GestureDetector(
      onHorizontalDragEnd: (details) {
        final v = details.primaryVelocity ?? 0;
        if (v < -180) _stepPage(1);
        if (v > 180) _stepPage(-1);
      },
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 240),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, anim) => FadeTransition(
          opacity: anim,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.025, 0),
              end: Offset.zero,
            ).animate(anim),
            child: child,
          ),
        ),
        child: Container(
          key: ValueKey('${project.title}_$currentIdx'),
          width: double.infinity,
          padding: EdgeInsets.all(isNarrow ? 20 : 30),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: meta.accentColor.withValues(alpha: 0.42),
              width: 1.3,
            ),
            gradient: RadialGradient(
              center: const Alignment(0.8, -1.0),
              radius: 1.4,
              colors: [
                meta.accentColor.withValues(alpha: 0.12),
                const Color(0xFF101520),
                const Color(0xFF0A0D14),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: meta.accentColor.withValues(alpha: 0.10),
                blurRadius: 34,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                project.title,
                style: (isNarrow
                        ? theme.textTheme.titleLarge
                        : theme.textTheme.headlineSmall)
                    ?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: isNarrow ? 20 : 25,
                  color: Colors.white,
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                project.summary,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontSize: isNarrow ? 14.5 : 16,
                  height: 1.5,
                  color: Colors.white.withValues(alpha: 0.80),
                ),
              ),
              const SizedBox(height: 18),
              if (isNarrow)
                Column(
                  children: [
                    _specTile('WORK TYPE', project.badge, meta.accentColor),
                    const SizedBox(height: 8),
                    _specTile(
                      'ORGANIZATION',
                      project.organization,
                      meta.accentColor,
                    ),
                    const SizedBox(height: 8),
                    _specTile('ROLE / SCOPE', meta.roleScope, meta.accentColor),
                    const SizedBox(height: 8),
                    _specTile(
                      'CAPABILITY',
                      meta.architectureFocus,
                      meta.accentColor,
                    ),
                  ],
                )
              else
                Column(
                  children: [
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: _specTile(
                              'WORK TYPE',
                              project.badge,
                              meta.accentColor,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _specTile(
                              'ORGANIZATION',
                              project.organization,
                              meta.accentColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: _specTile(
                              'ROLE / SCOPE',
                              meta.roleScope,
                              meta.accentColor,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _specTile(
                              'CAPABILITY',
                              meta.architectureFocus,
                              meta.accentColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 20),
              Text(
                'OVERVIEW',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.3,
                  color: meta.accentColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                meta.overview,
                style: TextStyle(
                  fontSize: isNarrow ? 14 : 15,
                  height: 1.65,
                  color: Colors.white.withValues(alpha: 0.86),
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: project.techStack
                    .map(
                      (tech) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.055),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: meta.accentColor.withValues(alpha: 0.28),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SkillBrandIcon(skill: tech, size: 19),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                tech,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13.2,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _specTile(String label, String value, Color accent) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.035),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.0,
              color: accent.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 13.2,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
        ],
      ),
    );
  }
}
