import 'package:ameen_portfolio/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> _pumpShowcaseReady(WidgetTester tester) async {
  await tester.pumpWidget(const AmeenPortfolioApp());
  await tester.runAsync(() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
  });
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 2400));
}

void main() {
  testWidgets('Full-screen hero and scrollable portfolio sections render cleanly', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpShowcaseReady(tester);

    expect(find.text('DEVELOPER'), findsOneWidget);
    expect(find.text('REVEAL'), findsOneWidget);
    expect(find.text('Scroll'), findsNothing);

    await tester.tap(find.text('REVEAL'));
    await tester.pump(const Duration(milliseconds: 700));
    expect(find.text('BACK TO DOTS'), findsOneWidget);

    // Scroll down to verify profile, metrics, and filterable projects exist
    final resumeBtn = find.text('View ATS Resume');
    await tester.ensureVisible(resumeBtn);
    await tester.pump(const Duration(milliseconds: 300));
    expect(resumeBtn, findsOneWidget);
    expect(find.text('Hello,'), findsOneWidget);
    expect(find.text("I'm Ameenul Hasan A"), findsOneWidget);
    expect(find.text('Engineering Core'), findsOneWidget);
    expect(find.text('Impact Overview'), findsOneWidget);
    expect(find.text('85%+'), findsOneWidget);

    final nextSkillArrow = find.byIcon(Icons.arrow_forward_ios_rounded);
    await tester.ensureVisible(nextSkillArrow);
    await tester.pump(const Duration(milliseconds: 250));
    expect(nextSkillArrow, findsOneWidget);
    expect(find.text('Backend & Core Engineering'), findsOneWidget);

    await tester.tap(nextSkillArrow);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Databases & Caching'), findsOneWidget);

    final atsRailTab = find.text('Recruitment ATS + AI');
    await tester.ensureVisible(atsRailTab);
    await tester.tap(atsRailTab);
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Recruitment & Applicant Tracking System (ATS)'), findsOneWidget);

    final flutterFilter = find.text('Flutter (Self-Learned)');
    await tester.ensureVisible(flutterFilter);
    await tester.tap(flutterFilter);
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Student & Notice Management App'), findsOneWidget);
    expect(find.text('SBIOA School & College Management System'), findsNothing);

    await tester.ensureVisible(resumeBtn);
    await tester.runAsync(() async {
      await tester.tap(resumeBtn);
      await Future<void>.delayed(const Duration(milliseconds: 250));
    });
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('ATS Resume Preview'), findsOneWidget);
    expect(find.text('Open PDF'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Tablet viewport renders cleanly without overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(768, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpShowcaseReady(tester);

    expect(find.text('DEVELOPER'), findsOneWidget);
    expect(find.text('REVEAL'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Mobile viewport renders cleanly without overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpShowcaseReady(tester);

    expect(find.text('DEVELOPER'), findsOneWidget);
    expect(find.text('REVEAL'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
