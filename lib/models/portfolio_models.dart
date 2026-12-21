enum ProjectCategory {
  all('All Projects'),
  backend('Java Backend (Work)'),
  flutter('Flutter (Self-Learned)'),
  ai('AI & POCs');

  const ProjectCategory(this.label);
  final String label;
}

class ImpactMetric {
  const ImpactMetric({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;
}

class SkillGroup {
  const SkillGroup({
    required this.title,
    required this.proficiencyLabel,
    required this.isIntermediate,
    required this.skills,
  });

  final String title;
  final String proficiencyLabel;
  final bool isIntermediate;
  final List<String> skills;
}

class ExperienceItem {
  const ExperienceItem({
    required this.role,
    required this.company,
    required this.location,
    required this.period,
    this.subPeriod,
    required this.highlights,
  });

  final String role;
  final String company;
  final String location;
  final String period;
  final String? subPeriod;
  final List<String> highlights;
}

class ProjectItem {
  const ProjectItem({
    required this.title,
    required this.badge,
    required this.organization,
    required this.summary,
    required this.highlights,
    required this.techStack,
    required this.categories,
    this.isFlutterHighlight = false,
  });

  final String title;
  final String badge;
  final String organization;
  final String summary;
  final List<String> highlights;
  final List<String> techStack;
  final List<ProjectCategory> categories;
  final bool isFlutterHighlight;
}

class EducationItem {
  const EducationItem({
    required this.degree,
    required this.institution,
    required this.period,
  });

  final String degree;
  final String institution;
  final String period;
}
