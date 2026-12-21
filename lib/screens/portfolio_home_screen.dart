import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/portfolio_data.dart';
import '../models/portfolio_models.dart';
import '../theme/app_theme.dart';
import '../utils/pdf_opener_stub.dart'
    if (dart.library.io) '../utils/pdf_opener_io.dart';
import '../widgets/brand_action_icons.dart';
import '../widgets/impact_bento_dashboard.dart';
import '../widgets/particle_portrait_hero.dart';
import '../widgets/project_card.dart';
import '../widgets/resume_sheet_dialog.dart';
import '../widgets/section_header.dart';
import '../widgets/skills_marquee.dart';

class PortfolioHomeScreen extends StatefulWidget {
  const PortfolioHomeScreen({super.key});

  @override
  State<PortfolioHomeScreen> createState() => _PortfolioHomeScreenState();
}

class _PortfolioHomeScreenState extends State<PortfolioHomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _introKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();

  ProjectCategory _selectedCategory = ProjectCategory.all;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    final targetContext = key.currentContext;
    if (targetContext == null) return;
    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeInOutCubic,
    );
  }

  Future<void> _launchExternal(String url) async {
    final uri = Uri.parse(url);
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open $url')),
      );
    }
  }

  Future<void> _copyEmail() async {
    await Clipboard.setData(const ClipboardData(text: PortfolioData.email));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Email copied: ${PortfolioData.email}')),
    );
  }

  Future<void> _openResumePdf() async {
    final opened = await openBundledResumePdf();
    if (opened || !mounted) return;
    await showDialog<void>(
      context: context,
      builder: (_) => const ResumeSheetDialog(),
    );
  }

  List<ProjectItem> get _filteredProjects {
    if (_selectedCategory == ProjectCategory.all) {
      return PortfolioData.projects;
    }
    return PortfolioData.projects
        .where((project) => project.categories.contains(_selectedCategory))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isWide = size.width >= 880;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppTheme.bgBase,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            // Full-screen video-template hero (100% viewport on web/tablet, compact portrait fit on tall mobile)
            SizedBox(
              width: size.width,
              height: size.width < 600
                  ? (size.height * 0.77).clamp(580.0, 720.0)
                  : size.height,
              child: const ParticlePortraitHero(),
            ),

            // Full-width scrollable portfolio sections below the hero
            SizedBox(
              width: size.width,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isWide ? 48 : 16,
                  vertical: isWide ? 48 : 28,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    KeyedSubtree(
                      key: _introKey,
                      child: _buildHeroSection(isWide, theme),
                    ),
                    const SizedBox(height: 52),
                    _buildAboutSection(isWide, theme),
                    const SizedBox(height: 52),
                    _buildSkillsSection(isWide, theme),
                    const SizedBox(height: 52),
                    _buildExperienceSection(theme),
                    const SizedBox(height: 52),
                    KeyedSubtree(
                      key: _projectsKey,
                      child: _buildProjectsSection(isWide, theme),
                    ),
                      const SizedBox(height: 52),
                      _buildEducationSection(isWide, theme),
                      const SizedBox(height: 36),
                      _buildFooter(theme),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(bool isWide, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 20 : 14,
            vertical: isWide ? 12 : 8,
          ),
          decoration: BoxDecoration(
            color: AppTheme.emerald.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: AppTheme.emerald.withValues(alpha: 0.38),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.circle,
                size: isWide ? 11 : 10,
                color: AppTheme.emerald,
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  PortfolioData.availability,
                  style: TextStyle(
                    color: AppTheme.emerald,
                    fontWeight: FontWeight.w700,
                    fontSize: isWide ? 18 : 13.5,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Java Backend Developer specializing in Spring Boot, Microservices & Flutter.',
          style: (isWide
                  ? theme.textTheme.headlineMedium
                  : theme.textTheme.headlineSmall)
              ?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            height: 1.25,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          PortfolioData.summary,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontSize: isWide ? 16.5 : 14.5,
            height: 1.72,
            color: theme.textTheme.bodyLarge?.color?.withValues(alpha: 0.84),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _heroActionBtn(
                  isWide: isWide,
                  onPressed: _openResumePdf,
                  backgroundColor:
                      const Color(0xFFEF4444).withValues(alpha: 0.14),
                  borderColor:
                      const Color(0xFFEF4444).withValues(alpha: 0.55),
                  icon: PdfBrandIcon(size: isWide ? 20 : 15),
                  label: 'View ATS Resume',
                ),
                SizedBox(width: isWide ? 10 : 6),
                _heroActionBtn(
                  isWide: isWide,
                  onPressed: () => _scrollTo(_projectsKey),
                  backgroundColor: Colors.white.withValues(alpha: 0.04),
                  borderColor: Colors.white.withValues(alpha: 0.18),
                  icon: ProjectsBrandIcon(size: isWide ? 20 : 15),
                  label: 'Explore Projects',
                ),
                SizedBox(width: isWide ? 10 : 6),
                _heroActionBtn(
                  isWide: isWide,
                  onPressed: () => _launchExternal(PortfolioData.githubUrl),
                  backgroundColor: Colors.white.withValues(alpha: 0.04),
                  borderColor: Colors.white.withValues(alpha: 0.18),
                  icon: GitHubBrandIcon(size: isWide ? 20 : 15),
                  label: 'GitHub',
                ),
                SizedBox(width: isWide ? 10 : 6),
                _heroActionBtn(
                  isWide: isWide,
                  onPressed: () => _launchExternal(PortfolioData.linkedInUrl),
                  backgroundColor:
                      const Color(0xFF0A66C2).withValues(alpha: 0.14),
                  borderColor:
                      const Color(0xFF0A66C2).withValues(alpha: 0.55),
                  icon: LinkedInBrandIcon(size: isWide ? 20 : 15),
                  label: 'LinkedIn',
                ),
                SizedBox(width: isWide ? 10 : 6),
                _heroActionBtn(
                  isWide: isWide,
                  onPressed: _copyEmail,
                  backgroundColor: Colors.white.withValues(alpha: 0.04),
                  borderColor: Colors.white.withValues(alpha: 0.18),
                  icon: EmailBrandIcon(size: isWide ? 20 : 15),
                  label: 'Copy Email',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 28),
        ImpactBentoDashboard(isWide: isWide),
      ],
    );
  }

  Widget _heroActionBtn({
    required bool isWide,
    required VoidCallback onPressed,
    required Color backgroundColor,
    required Color borderColor,
    required Widget icon,
    required String label,
  }) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: Colors.white,
        side: BorderSide(color: borderColor),
        padding: EdgeInsets.symmetric(
          horizontal: isWide ? 16 : 10,
          vertical: isWide ? 12 : 8,
        ),
        minimumSize: isWide ? null : Size.zero,
        tapTargetSize: isWide
            ? MaterialTapTargetSize.padded
            : MaterialTapTargetSize.shrinkWrap,
        textStyle: TextStyle(
          fontSize: isWide ? 14 : 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      icon: icon,
      label: Text(label),
    );
  }

  Widget _buildAboutSection(bool isWide, ThemeData theme) {
    final cards = [
      _infoCard(
        theme: theme,
        title: 'What I Bring on Day One (Java Backend)',
        body:
            'In my production role at Coherent Pixels Systems Pvt Ltd, I worked exclusively on '
            'Java Backend engineering — architecting multi-tenant Spring Boot microservices, '
            'JWT/RBAC security flows, GraphQL schemas, AI-assisted workflows (Gemini/LangChain4j), '
            'and GitLab CI/CD pipelines enforced by SonarQube and 85%+ unit test coverage.',
      ),
      _infoCard(
        theme: theme,
        title: 'Why I Learned Flutter (Intermediate Level)',
        body:
            'After building backend services at work, I started learning Flutter & Dart outside work '
            'to understand mobile client architecture end-to-end. I am currently at an intermediate, '
            'hands-on level — building multi-screen UIs, Provider state management, and local storage '
            'services — while keeping Java Backend as my strongest production core.',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          eyebrow: 'About Me',
          title: 'Backend Engineering Rigor Meets Continuous Learning',
        ),
        const SizedBox(height: 18),
        if (isWide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: cards[0]),
              const SizedBox(width: 16),
              Expanded(child: cards[1]),
            ],
          )
        else
          Column(
            children: [
              cards[0],
              const SizedBox(height: 14),
              cards[1],
            ],
          ),
      ],
    );
  }

  Widget _infoCard({
    required ThemeData theme,
    required String title,
    required String body,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Text(
              body,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.55,
                color: theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.78),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsSection(bool isWide, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          eyebrow: 'Technical Stack',
          title: 'Skills Clearly Organized by Proficiency',
          subtitle:
              'Transparent separation between production-tested Java backend expertise and intermediate self-learned Flutter skills.',
        ),
        const SizedBox(height: 18),
        SkillsMarquee(
          groups: PortfolioData.skillGroups,
        ),
      ],
    );
  }

  Widget _buildExperienceSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          eyebrow: 'Work Experience',
          title: 'Professional Journey',
        ),
        const SizedBox(height: 18),
        ...PortfolioData.experiences.map(
          (exp) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isNarrow = constraints.maxWidth < 460;
                        final titleColumn = Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              exp.role,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: isNarrow ? 15 : null,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${exp.company} • ${exp.location}',
                              style: TextStyle(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: isNarrow ? 12.5 : null,
                              ),
                            ),
                          ],
                        );

                        final dateColumn = Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: isNarrow ? 8 : 10,
                                vertical: isNarrow ? 3 : 4,
                              ),
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(36, 224, 152, 93),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                exp.period,
                                style: TextStyle(
                                  fontSize: isNarrow ? 11 : 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.accentSecondary,
                                ),
                              ),
                            ),
                            if (exp.subPeriod != null) ...[
                              const SizedBox(height: 4),
                              Text(
                                exp.subPeriod!,
                                textAlign: TextAlign.right,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontSize: isNarrow ? 11 : null,
                                ),
                              ),
                            ],
                          ],
                        );

                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: titleColumn),
                            SizedBox(width: isNarrow ? 8 : 12),
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: constraints.maxWidth * 0.44,
                              ),
                              child: dateColumn,
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 14),
                    ...exp.highlights.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '• ',
                              style: TextStyle(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                item,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  height: 1.5,
                                  color: theme.textTheme.bodyMedium?.color
                                      ?.withValues(alpha: 0.8),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProjectsSection(bool isWide, ThemeData theme) {
    final visible = _filteredProjects;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          eyebrow: 'Featured Work',
          title: 'Projects & Hands-On Builds',
          subtitle:
              'Filter between production Java backend systems, AI/POC repositories, and personal Flutter practice apps.',
        ),
        const SizedBox(height: 18),
        ProjectSignalLedger(
          projects: visible,
          selectedCategory: _selectedCategory,
          onCategorySelected: (category) {
            setState(() {
              _selectedCategory = category;
            });
          },
        ),
      ],
    );
  }

  Widget _buildEducationSection(bool isWide, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          eyebrow: 'Education',
          title: 'Academic Background',
        ),
        const SizedBox(height: 18),
        _responsiveTwoColumn(
          isWide: isWide,
          children: PortfolioData.education
              .map(
                (edu) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.accentSecondary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            edu.period,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color.fromARGB(255, 70, 226, 65),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          edu.degree,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          edu.institution,
                          style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildFooter(ThemeData theme) {
    final accent = theme.colorScheme.primary;
    return Column(
      children: [
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => LinearGradient(
            colors: [Colors.white, accent, AppTheme.emerald],
          ).createShader(bounds),
          child: Text(
            'Thank You for Visiting',
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Thanks for your time — immediately available for Java Backend & Flutter roles.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: Colors.white.withValues(alpha: 0.76),
          ),
        ),
        const SizedBox(height: 20),
        const Divider(),
        const SizedBox(height: 14),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          alignment: WrapAlignment.spaceBetween,
          children: [
            Text(
              '© ${DateTime.now().year} ${PortfolioData.fullName} • Built with Flutter',
              style: theme.textTheme.bodySmall,
            ),
            Text(
              '${PortfolioData.phone} • ${PortfolioData.email}',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ],
    );
  }

  Widget _responsiveTwoColumn({
    required bool isWide,
    required List<Widget> children,
  }) {
    if (!isWide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children
            .map(
              (child) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: SizedBox(
                  width: double.infinity,
                  child: child,
                ),
              ),
            )
            .toList(),
      );
    }

    final rows = <Widget>[];
    for (var i = 0; i < children.length; i += 2) {
      final left = children[i];
      final right = i + 1 < children.length ? children[i + 1] : null;
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: left),
                const SizedBox(width: 14),
                Expanded(child: right ?? const SizedBox.shrink()),
              ],
            ),
          ),
        ),
      );
    }
    return Column(children: rows);
  }
}
