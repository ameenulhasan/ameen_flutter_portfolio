import '../models/portfolio_models.dart';

class PortfolioData {
  const PortfolioData._();

  static const String fullName = 'Ameenul Hasan A';
  static const String initials = 'AH';
  static const String headline =
      'Java Backend Developer (Spring Boot • Microservices • GraphQL) | Flutter (Intermediate)';
  static const String availability =
      'Immediate Joiner • Open to Java Backend & Junior Full-Stack / Mobile Roles';
  static const String email = 'ameenulhasan201@gmail.com';
  static const String phone = '+91 9345362783';
  static const String linkedInUrl =
      'https://linkedin.com/in/ameenul-hasan-jannath-272625aj';
  static const String githubUrl = 'https://github.com/ameenulhasan';

  static const String summary =
      'Java Backend Developer with industry experience at Coherent Pixels Systems Pvt Ltd from 2024 to 2026, '
      'starting as an intern and progressing into a full-time Software Developer role delivering enterprise platforms '
      'such as SBIOA School & College ERP, an AI-powered Recruitment & Applicant Tracking System (ATS), and the '
      'Ozono Carbon Credit Lifecycle Management System. Specializing in Java 8+/17, Spring Boot microservices, '
      'Spring Security, RESTful and schema-driven GraphQL APIs, and secure JWT/RBAC multi-tenant authentication '
      'across MySQL (250+ relational tables) and MongoDB. Designed layered microservice architectures improving '
      'modularity by 35%, enhanced API response times by 30% through SQL query tuning and Redis caching, and '
      'maintained 85%+ unit test coverage using JUnit, Mockito, SonarQube quality gates, Docker, and GitLab CI/CD '
      'in fast-paced Agile sprints. Alongside production backend engineering, actively building intermediate '
      'cross-platform mobile applications with Flutter and Dart—implementing ChangeNotifier/Provider state '
      'management, form validation, local persistence, and REST API integration with JSON models—and ready to '
      'contribute clean, tested, maintainable software across backend and mobile teams.';

  static const List<ImpactMetric> metrics = [
    ImpactMetric(
      value: '35%',
      label: 'Maintainability gain via layered microservices',
    ),
    ImpactMetric(
      value: '30%',
      label: 'Faster APIs via SQL tuning & Redis caching',
    ),
    ImpactMetric(
      value: '85%+',
      label: 'Unit test coverage with JUnit, Mockito & SonarQube',
    ),
    ImpactMetric(
      value: '250+',
      label: 'Relational tables modeled in multi-tenant DBs',
    ),
  ];

  static const List<SkillGroup> skillGroups = [
    SkillGroup(
      title: 'Backend & Core Engineering',
      proficiencyLabel: 'Production Core',
      isIntermediate: false,
      skills: [
        'Java 8+ / Java 17',
        'Spring Boot',
        'Spring Security',
        'Microservices',
        'RESTful APIs',
        'GraphQL',
        'JWT & RBAC',
        'JPA / Hibernate',
        'LangChain4j',
        'Apache POI',
      ],
    ),
    SkillGroup(
      title: 'Databases & Caching',
      proficiencyLabel: 'Production Core',
      isIntermediate: false,
      skills: [
        'MySQL',
        'MongoDB',
        'Redis Caching',
        'Schema Design (250+ tables)',
        'Query Optimization',
      ],
    ),
    SkillGroup(
      title: 'Testing, DevOps & Tools',
      proficiencyLabel: 'Production Core',
      isIntermediate: false,
      skills: [
        'JUnit & Mockito',
        'SonarQube',
        'GitLab CI/CD',
        'Docker',
        'Jenkins',
        'Git',
        'Postman & Altair GraphQL',
        'Grafana',
        'Basic Azure',
      ],
    ),
    SkillGroup(
      title: 'Mobile & Frontend',
      proficiencyLabel: 'Intermediate / Learning',
      isIntermediate: true,
      skills: [
        'Flutter (Intermediate)',
        'Dart',
        'ChangeNotifier / Provider',
        'Form Validation & JSON Models',
        'Local Storage Services',
        'React.js',
        'HTML5 & CSS3',
        'JavaScript',
        'Python (NLP / Scripting)',
      ],
    ),
  ];

  static const List<ExperienceItem> experiences = [
    ExperienceItem(
      role: 'Software Developer (Java Backend)',
      company: 'Coherent Pixels Systems Pvt Ltd',
      location: 'Coimbatore',
      period: 'Sep 2025 – Dec 2026',
      subPeriod: 'Intern: Aug 2024 – Aug 2025',
      highlights: [
        'Developed and maintained scalable backend microservices using Spring Boot, MySQL, and MongoDB in Agile sprints; improved modularity and code maintainability by 35%.',
        'Built RESTful and schema-driven GraphQL APIs with optimized resolvers, reducing data over-fetching by 30%.',
        'Engineered secure authentication and authorization workflows using JWT and Spring Security for multi-tenant RBAC.',
        'Integrated SonarQube, JUnit, and Mockito to enforce clean code standards, achieving 85%+ test coverage across services.',
        'Enhanced API response times by 30% through query optimization and Redis caching, deployed via GitLab CI/CD.',
      ],
    ),
    ExperienceItem(
      role: 'Web Development Intern',
      company: 'NSIC Technical Services Centre',
      location: 'Chennai',
      period: 'July 2023 (1 Month)',
      highlights: [
        'Completed hands-on internship training in web development, coding practices, and real-time project workflows.',
      ],
    ),
  ];

  static const List<ProjectItem> projects = [
    ProjectItem(
      title: 'SBIOA School & College Management System',
      badge: 'Production • Java Backend',
      organization: 'SBIOA Educational Trust',
      summary:
          'Multi-tenant backend microservices powering academic operations with strict JWT and tenant/role isolation.',
      highlights: [
        'Designed JPA entities and MySQL schema relationships across 250+ tables alongside MongoDB collections (Degree, Department, Semester, Batch, Subject, Regulation, Curriculum).',
        'Delivered APIs for exams, attendance, timetable, fees, circulars, placement, parent portal, and Firebase push notifications.',
        'Maintained high code quality via SonarQube gates and JUnit/Mockito tests in Agile sprints.',
      ],
      techStack: [
        'Java',
        'Spring Boot',
        'MySQL',
        'MongoDB',
        'JWT',
        'Firebase',
        'SonarQube',
      ],
      categories: [ProjectCategory.backend],
    ),
    ProjectItem(
      title: 'Recruitment & Applicant Tracking System (ATS)',
      badge: 'Production • Microservices + AI',
      organization: 'Enterprise ATS',
      summary:
          'Microservices ATS (Auth, Career Portal, Admin) combining RBAC security with AI-assisted candidate screening.',
      highlights: [
        'Built Career Portal with Google/LinkedIn login, OTP email verification, AI job recommendations, and Gemini/LangChain4j resume parsing.',
        'Built Admin backend with AI interview question generator/validator, hiring analytics, audit logs, Excel bulk migration, and Apache POI reports.',
      ],
      techStack: ['Spring Boot', 'LangChain4j', 'Gemini AI', 'Apache POI', 'RBAC'],
      categories: [ProjectCategory.backend, ProjectCategory.ai],
    ),
    ProjectItem(
      title: 'Ozono – Carbon Credit Lifecycle System',
      badge: 'Production • Java Backend',
      organization: 'Sustainability Domain',
      summary:
          'Auth and Master microservices driving carbon emission calculations, validation engines, and AI workflows.',
      highlights: [
        'Engineered JWT-based Auth Service for secure access control and session management.',
        'Built Master Service transforming functional rules into scalable validation and dynamic data processing logic.',
      ],
      techStack: ['Java', 'Spring Security', 'JWT', 'Microservices'],
      categories: [ProjectCategory.backend],
    ),
    ProjectItem(
      title: 'Student & Notice Management App',
      badge: 'Personal Practice • Flutter',
      organization: 'Self-Learned (Intermediate)',
      summary:
          'Cross-platform Flutter mobile app built outside work to practice clean architecture and reactive state.',
      highlights: [
        'Built multi-screen navigation (Home, Student List, Notice Board) using clean Material UI.',
        'Managed state via Provider (NoticeProvider) and persisted student data via dedicated local storage services.',
        'Organized code cleanly across screens/, providers/, and services/ layers.',
      ],
      techStack: ['Flutter', 'Dart', 'Provider', 'Local Storage', 'Material UI'],
      categories: [ProjectCategory.flutter],
      isFlutterHighlight: true,
    ),
    ProjectItem(
      title: 'AgriBot – Smart Tamil Farmer Chatbot',
      badge: 'Final Year Project • NLP',
      organization: 'Academic Team Project',
      summary:
          'AI-powered chatbot in Tamil providing farmers with real-time crop advisory, weather updates, and market trends.',
      highlights: [
        'Used Transformer-based NLP models trained on regional farmer query datasets for stronger accuracy than rule-based bots.',
      ],
      techStack: ['Python', 'Transformer NLP', 'Chatbot'],
      categories: [ProjectCategory.ai],
    ),
    ProjectItem(
      title: 'Spring Boot Architecture POCs',
      badge: 'GitHub POCs • Spring Boot',
      organization: 'Open Source Practice',
      summary:
          'Reference repositories covering GraphQL schema resolvers, MongoDB orders, MySQL bookings, and OpenAI integrations.',
      highlights: [
        'Includes graphQL, BookingPOCMySQL, OrderMongoDbPOC, Chat-Ai, and Orbit-Ai built with Java 17 & Spring Boot.',
      ],
      techStack: ['Java 17', 'Spring Boot', 'GraphQL', 'MongoDB', 'OpenAI API'],
      categories: [ProjectCategory.backend, ProjectCategory.ai],
    ),
  ];

  static const List<EducationItem> education = [
    EducationItem(
      degree: 'B.E. Computer Science and Engineering',
      institution: 'Government College of Engineering, Dharmapuri',
      period: '2021 – 2024',
    ),
    EducationItem(
      degree: 'Diploma in Computer Engineering',
      institution: 'Mohamed Sathak Polytechnic College, Ramanathapuram',
      period: '2018 – 2021',
    ),
  ];
}
