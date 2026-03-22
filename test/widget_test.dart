import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {

  // ── Unit Tests ────────────────────────────────────────────

  group('Planet Model Tests', () {
    test('Planet has correct properties', () {
      const p = Planet(id:1, name:'TRAPPIST-1e', star:'TRAPPIST-1', distance:'39 ly',
        distNum:39, sizeNum:0.92, year:2017, method:'Transit', radios:'0.92 R⊕',
        habitable:true, color:Color(0xFF7ecba1), desc:'Test description.');
      expect(p.name, 'TRAPPIST-1e');
      expect(p.habitable, true);
      expect(p.year, 2017);
      expect(p.sizeNum, 0.92);
    });

    test('Fallback planets list is not empty', () {
      expect(kFallbackPlanets, isNotEmpty);
      expect(kFallbackPlanets.length, greaterThanOrEqualTo(8));
    });

    test('All fallback planets have valid names', () {
      for (final p in kFallbackPlanets) {
        expect(p.name, isNotEmpty);
        expect(p.star, isNotEmpty);
      }
    });

    test('Planet distNum is non-negative', () {
      for (final p in kFallbackPlanets) {
        expect(p.distNum, greaterThanOrEqualTo(0));
      }
    });

    test('Planet sizeNum is positive', () {
      for (final p in kFallbackPlanets) {
        expect(p.sizeNum, greaterThan(0));
      }
    });

    test('Planet year is reasonable range', () {
      for (final p in kFallbackPlanets) {
        expect(p.year, greaterThan(1990));
        expect(p.year, lessThanOrEqualTo(2030));
      }
    });
  });

  group('AppTheme Tests', () {
    test('Light theme has white background', () {
      final th = AppTheme(false);
      expect(th.bg, Colors.white);
      expect(th.dark, false);
    });

    test('Dark theme has dark background', () {
      final th = AppTheme(true);
      expect(th.bg, const Color(0xFF0f0f14));
      expect(th.dark, true);
    });

    test('Accent colors differ between light and dark', () {
      expect(AppTheme(false).accent, isNot(equals(AppTheme(true).accent)));
    });
  });

  group('Sorting Logic Tests', () {
    final planets = [
      const Planet(id:1, name:'Zebra',  star:'A', distance:'100 ly', distNum:100, sizeNum:2.0, year:2010, method:'Transit', radios:'2.0 R⊕', habitable:false, color:Color(0xFF7ecba1), desc:''),
      const Planet(id:2, name:'Alpha',  star:'B', distance:'50 ly',  distNum:50,  sizeNum:1.0, year:2020, method:'Transit', radios:'1.0 R⊕', habitable:true,  color:Color(0xFF5ba4cf), desc:''),
      const Planet(id:3, name:'Middle', star:'C', distance:'200 ly', distNum:200, sizeNum:3.0, year:2015, method:'Transit', radios:'3.0 R⊕', habitable:true,  color:Color(0xFFe8a838), desc:''),
    ];

    test('Sort by name is alphabetical', () {
      final s = [...planets]..sort((a, b) => a.name.compareTo(b.name));
      expect(s[0].name, 'Alpha');
      expect(s[2].name, 'Zebra');
    });

    test('Sort by distance is ascending', () {
      final s = [...planets]..sort((a, b) => a.distNum.compareTo(b.distNum));
      expect(s[0].distNum, 50);
      expect(s[2].distNum, 200);
    });

    test('Sort by year is newest first', () {
      final s = [...planets]..sort((a, b) => b.year.compareTo(a.year));
      expect(s[0].year, 2020);
      expect(s[2].year, 2010);
    });

    test('Sort by size is ascending', () {
      final s = [...planets]..sort((a, b) => a.sizeNum.compareTo(b.sizeNum));
      expect(s[0].sizeNum, 1.0);
      expect(s[2].sizeNum, 3.0);
    });
  });

  group('Favorites Logic Tests', () {
    test('Add planet to favorites', () {
      final favs = <Planet>[];
      const p = Planet(id:1, name:'Test', star:'Star', distance:'10 ly', distNum:10,
        sizeNum:1.0, year:2020, method:'Transit', radios:'1.0 R⊕', habitable:true,
        color:Color(0xFF7ecba1), desc:'');
      favs.add(p);
      expect(favs.any((f) => f.id == p.id), true);
    });

    test('Remove planet from favorites', () {
      const p = Planet(id:1, name:'Test', star:'Star', distance:'10 ly', distNum:10,
        sizeNum:1.0, year:2020, method:'Transit', radios:'1.0 R⊕', habitable:true,
        color:Color(0xFF7ecba1), desc:'');
      final favs = <Planet>[p];
      favs.removeWhere((f) => f.id == p.id);
      expect(favs.isEmpty, true);
    });

    test('No duplicates in favorites', () {
      const p = Planet(id:1, name:'Test', star:'Star', distance:'10 ly', distNum:10,
        sizeNum:1.0, year:2020, method:'Transit', radios:'1.0 R⊕', habitable:true,
        color:Color(0xFF7ecba1), desc:'');
      final favs = <Planet>[p];
      if (!favs.any((f) => f.id == p.id)) favs.add(p);
      expect(favs.length, 1);
    });
  });

  group('Search Filter Tests', () {
    test('Filter by name finds matching planets', () {
      final filtered = kFallbackPlanets.where((p) =>
        p.name.toLowerCase().contains('kepler')).toList();
      expect(filtered.isNotEmpty, true);
    });

    test('Filter by star name works', () {
      final filtered = kFallbackPlanets.where((p) =>
        p.star.toLowerCase().contains('trappist')).toList();
      expect(filtered.isNotEmpty, true);
    });

    test('Nonsense query returns empty results', () {
      final filtered = kFallbackPlanets.where((p) =>
        p.name.toLowerCase().contains('xyznonexistent')).toList();
      expect(filtered.isEmpty, true);
    });
  });

  // ── Widget Tests ──────────────────────────────────────────

  group('Widget Tests', () {
    testWidgets('App launches showing splash', (WidgetTester tester) async {
      await tester.pumpWidget(const GalaxyNavigatorApp());
      await tester.pump();
      expect(find.text('Galaxy'), findsOneWidget);
      expect(find.text('Navigator'), findsOneWidget);
    });

    testWidgets('Splash shows circular progress indicator', (WidgetTester tester) async {
      await tester.pumpWidget(const GalaxyNavigatorApp());
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('Splash shows Loading Page label', (WidgetTester tester) async {
      await tester.pumpWidget(const GalaxyNavigatorApp());
      await tester.pump();
      expect(find.text('Loading Page'), findsOneWidget);
    });

    testWidgets('PlanetCircle renders', (WidgetTester tester) async {
      const p = Planet(id:1, name:'Test', star:'Star', distance:'10 ly', distNum:10,
        sizeNum:1.0, year:2020, method:'Transit', radios:'1.0 R⊕', habitable:true,
        color:Color(0xFF7ecba1), desc:'');
      await tester.pumpWidget(const MaterialApp(home: Scaffold(body: PlanetCircle(planet: p))));
      expect(find.byType(PlanetCircle), findsOneWidget);
    });

    testWidgets('PlanetLogo renders with CustomPaint', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: Scaffold(body: PlanetLogo(size: 60))));
      expect(find.byType(PlanetLogo), findsOneWidget);
      expect(find.byType(CustomPaint), findsOneWidget);
    });

    testWidgets('AppToggle responds to tap', (WidgetTester tester) async {
      bool val = false;
      final th = AppTheme(false);
      await tester.pumpWidget(MaterialApp(home: Scaffold(
        body: StatefulBuilder(builder: (ctx, set) =>
          AppToggle(value: val, onChange: (v) => set(() => val = v), th: th)))));
      await tester.tap(find.byType(AppToggle));
      await tester.pump();
      expect(val, true);
    });

    testWidgets('OfflineBanner shows wifi_off icon and message', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: Scaffold(body: OfflineBanner())));
      expect(find.byIcon(Icons.wifi_off), findsOneWidget);
      expect(find.text('No internet — showing cached data'), findsOneWidget);
    });
  });
}