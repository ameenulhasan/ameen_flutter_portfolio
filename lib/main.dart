import 'package:material_ui/material_ui.dart';

import 'screens/portfolio_home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const AmeenPortfolioApp());
}

class AmeenPortfolioApp extends StatelessWidget {
  const AmeenPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ameenul Hasan A | Developer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: const PortfolioHomeScreen(),
    );
  }
}
