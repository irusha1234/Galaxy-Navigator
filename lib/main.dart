import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;

void main() {
  runApp(const GalaxyNavigatorApp());
}

// ── Planet Data ───────────────────────────────────────────
class Planet {
  final int id;
  final String name, star, distance, method, radios, desc;
  final double distNum, sizeNum;
  final int year;
  final bool habitable;
  final Color color;
  const Planet({required this.id, required this.name, required this.star, required this.distance, required this.method, required this.radios, required this.desc, required this.distNum, required this.sizeNum, required this.year, required this.habitable, required this.color});
}

const List<Planet> kPlanets = [
  Planet(id:1, name:"TRAPPIST-1e",       star:"TRAPPIST-1",      distance:"39 ly",   distNum:39,   sizeNum:0.92, year:2017, method:"Transit",         radios:"0.92 R⊕", habitable:true,  color:Color(0xFF7ecba1), desc:"One of seven Earth-sized planets orbiting the ultracool TRAPPIST-1 star. Considered most likely to support liquid water and life beyond our solar system."),
  Planet(id:2, name:"Kepler-452b",        star:"Kepler-452",       distance:"1402 ly", distNum:1402, sizeNum:1.63, year:2015, method:"Transit",         radios:"1.63 R⊕", habitable:true,  color:Color(0xFF5ba4cf), desc:"Often called Earth's cousin, this planet orbits a Sun-like star in the habitable zone with a 385-day year."),
  Planet(id:3, name:"Kepler-22b",         star:"Kepler-22",        distance:"638 ly",  distNum:638,  sizeNum:2.40, year:2011, method:"Transit",         radios:"2.4 R⊕",  habitable:true,  color:Color(0xFFe8a838), desc:"The first confirmed exoplanet in the habitable zone of a Sun-like star discovered by the Kepler space telescope."),
  Planet(id:4, name:"Proxima Centauri b", star:"Proxima Centauri", distance:"4.2 ly",  distNum:4,    sizeNum:1.27, year:2016, method:"Radial Velocity", radios:"1.27 R⊕", habitable:true,  color:Color(0xFF9b7ed4), desc:"The closest known exoplanet to Earth, orbiting the nearest star to our Sun at just 4.2 light-years away."),
  Planet(id:5, name:"Kepler-186f",        star:"Kepler-186",       distance:"582 ly",  distNum:582,  sizeNum:1.17, year:2014, method:"Transit",         radios:"1.17 R⊕", habitable:true,  color:Color(0xFFcf5b5b), desc:"First Earth-size planet found in the habitable zone of another star. Orbits a red dwarf star."),
  Planet(id:6, name:"HD 189733b",         star:"HD 189733",        distance:"63 ly",   distNum:63,   sizeNum:10.5, year:2005, method:"Transit",         radios:"10.5 R⊕", habitable:false, color:Color(0xFF5bc4cf), desc:"Famous for its intense blue color. Winds reach 8,700 km/h and it rains silicate glass particles sideways."),
  Planet(id:7, name:"55 Cancri e",        star:"55 Cancri A",      distance:"41 ly",   distNum:41,   sizeNum:1.88, year:2004, method:"Radial Velocity", radios:"1.88 R⊕", habitable:false, color:Color(0xFFd4875b), desc:"A super-Earth so close to its star that a year lasts only 18 hours. Surface may be covered in lava oceans."),
  Planet(id:8, name:"TOI-700d",           star:"TOI-700",          distance:"102 ly",  distNum:102,  sizeNum:1.19, year:2020, method:"Transit",         radios:"1.19 R⊕", habitable:true,  color:Color(0xFF7eb8d4), desc:"First Earth-size habitable-zone planet confirmed by NASA's TESS mission. Orbits a small, cool M-dwarf star."),
];

// ── Global recent searches — persists across navigations ──
final List<Planet> gRecentPlanets = [];

// ── Refresh helper — simulate data reload ─────────────────
Future<void> simulateRefresh(BuildContext context, AppTheme th, String screenName) async {
  await Future.delayed(const Duration(milliseconds: 1200));
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(children: [
          Icon(Icons.check_circle, color: th.accent, size: 18),
          const SizedBox(width: 8),
          Text("$screenName refreshed!", style: const TextStyle(fontSize: 13)),
        ]),
        duration: const Duration(seconds: 2),
        backgroundColor: th.dark ? const Color(0xFF1a1a24) : Colors.white,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(12),
      ),
    );
  }
}

// ── App Root ──────────────────────────────────────────────
class GalaxyNavigatorApp extends StatefulWidget {
  const GalaxyNavigatorApp({super.key});
  @override
  State<GalaxyNavigatorApp> createState() => _GalaxyNavigatorAppState();
}

class _GalaxyNavigatorAppState extends State<GalaxyNavigatorApp> {
  bool darkMode = false;
  double fontSize = 14;
  void toggleDark(bool v) => setState(() => darkMode = v);
  void setFontSize(double v) => setState(() => fontSize = v);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Galaxy Navigator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: darkMode
            ? ColorScheme.dark(primary: const Color(0xFF60a5fa), surface: const Color(0xFF1a1a24))
            : ColorScheme.light(primary: const Color(0xFF2563eb), surface: Colors.white),
        scaffoldBackgroundColor: darkMode ? const Color(0xFF0f0f14) : Colors.white,
        useMaterial3: true,
      ),
      home: SplashScreen(darkMode: darkMode, fontSize: fontSize, toggleDark: toggleDark, setFontSize: setFontSize),
    );
  }
}

// ── App Theme Helper ──────────────────────────────────────
class AppTheme {
  final bool dark;
  AppTheme(this.dark);
  Color get bg        => dark ? const Color(0xFF0f0f14) : Colors.white;
  Color get bg2       => dark ? const Color(0xFF1a1a24) : const Color(0xFFf9fafb);
  Color get border    => dark ? const Color(0xFF2a2a3a) : const Color(0xFFe5e7eb);
  Color get textMain  => dark ? const Color(0xFFe8e8f0) : const Color(0xFF1a1a2e);
  Color get textSub   => dark ? const Color(0xFFa0a0b8) : const Color(0xFF555555);
  Color get textHint  => dark ? const Color(0xFF555566) : const Color(0xFF9ca3af);
  Color get accent    => dark ? const Color(0xFF60a5fa) : const Color(0xFF2563eb);
  Color get topbar    => dark ? const Color(0xFF12121a) : Colors.white;
  Color get sortActive => dark ? const Color(0xFF1e3a5f) : const Color(0xFFeff6ff);
}

// ── Planet Logo (CustomPainter) ───────────────────────────
class PlanetLogo extends StatelessWidget {
  final double size;
  const PlanetLogo({super.key, this.size = 40});
  @override
  Widget build(BuildContext context) => SizedBox(width: size, height: size, child: CustomPaint(painter: _PlanetPainter()));
}

class _PlanetPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2, cy = size.height / 2, r = size.width * 0.4;
    canvas.drawOval(Rect.fromCenter(center: Offset(cx, cy), width: size.width * 0.88, height: size.width * 0.26),
      Paint()..color = const Color(0xFF4ecdc4).withAlpha(140)..style = PaintingStyle.stroke..strokeWidth = size.width * 0.015);
    canvas.drawCircle(Offset(cx + size.width * 0.38, cy + size.width * 0.06), size.width * 0.055, Paint()..color = const Color(0xFFa8d8f0));
    canvas.drawCircle(Offset(cx, cy), r,
      Paint()..shader = RadialGradient(center: const Alignment(-0.3, -0.3), colors: const [Color(0xFFa8edcf), Color(0xFF1a6b4a)])
        .createShader(Rect.fromCircle(center: Offset(cx, cy), radius: r)));
    final cont = Paint()..color = const Color(0xFF0d4a30).withAlpha(153);
    canvas.save(); canvas.translate(cx - r*0.15, cy - r*0.2); canvas.rotate(-0.35);
    canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: r*0.6, height: r*0.36), cont); canvas.restore();
    canvas.save(); canvas.translate(cx + r*0.18, cy + r*0.1); canvas.rotate(0.26);
    canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: r*0.44, height: r*0.28), cont); canvas.restore();
    canvas.drawOval(Rect.fromCenter(center: Offset(cx - r*0.28, cy - r*0.28), width: r*0.6, height: r*0.4), Paint()..color = Colors.white.withAlpha(31));
    canvas.drawOval(Rect.fromCenter(center: Offset(cx, cy), width: size.width * 0.84, height: size.width * 0.21),
      Paint()..color = const Color(0xFFe8c96a).withAlpha(191)..style = PaintingStyle.stroke..strokeWidth = size.width * 0.048);
    final path = Path()..moveTo(cx - r, cy)..arcTo(Rect.fromCircle(center: Offset(cx, cy), radius: r), math.pi, math.pi, false);
    canvas.drawPath(path, Paint()..shader = RadialGradient(center: const Alignment(-0.3, -0.3), colors: const [Color(0xFFa8edcf), Color(0xFF1a6b4a)])
        .createShader(Rect.fromCircle(center: Offset(cx, cy), radius: r)));
  }
  @override
  bool shouldRepaint(_) => false;
}

// ── Planet Circle Dot ─────────────────────────────────────
class PlanetCircle extends StatelessWidget {
  final Planet planet; final double size;
  const PlanetCircle({super.key, required this.planet, this.size = 40});
  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size,
    decoration: BoxDecoration(shape: BoxShape.circle,
      gradient: RadialGradient(center: const Alignment(-0.3, -0.3),
        colors: [planet.color.withAlpha(230), planet.color.withAlpha(77)]),
      border: Border.all(color: planet.color.withAlpha(153), width: 1.5)),
  );
}

// ── Top Bar ───────────────────────────────────────────────
class AppTopBar extends StatelessWidget {
  final String title; final AppTheme th; final bool showBack;
  const AppTopBar({super.key, required this.title, required this.th, this.showBack = false});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
    decoration: BoxDecoration(color: th.topbar, border: Border(bottom: BorderSide(color: th.border))),
    child: Row(children: [
      if (showBack) GestureDetector(onTap: () => Navigator.pop(context),
        child: Padding(padding: const EdgeInsets.only(right: 10), child: Icon(Icons.arrow_back, color: th.textMain, size: 22))),
      PlanetLogo(size: 28), const SizedBox(width: 10),
      Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: th.textMain)),
    ]),
  );
}

// ── SPLASH SCREEN ─────────────────────────────────────────
class SplashScreen extends StatefulWidget {
  final bool darkMode; final double fontSize;
  final Function(bool) toggleDark; final Function(double) setFontSize;
  const SplashScreen({super.key, required this.darkMode, required this.fontSize, required this.toggleDark, required this.setFontSize});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _spin;
  @override
  void initState() {
    super.initState();
    _spin = AnimationController(vsync: this, duration: const Duration(seconds: 1))..repeat();
    Timer(const Duration(milliseconds: 2800), () {
      if (mounted) {
        Navigator.pushReplacement(context, MaterialPageRoute(
          builder: (_) => MainScreen(darkMode: widget.darkMode, fontSize: widget.fontSize, toggleDark: widget.toggleDark, setFontSize: widget.setFontSize)));
      }
    });
  }
  @override
  void dispose() { _spin.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080d1f),
      body: Stack(children: [
        ...[
          [45.0,80.0],[120.0,40.0],[250.0,60.0],[320.0,90.0],[370.0,30.0],
          [80.0,200.0],[340.0,180.0],[60.0,340.0],[350.0,310.0],[150.0,420.0],
          [300.0,400.0],[200.0,550.0],[100.0,620.0],[360.0,580.0],[50.0,720.0],
          [280.0,700.0],[180.0,780.0],[330.0,150.0],[60.0,480.0],[400.0,260.0],
        ].map((p) => Positioned(left: p[0], top: p[1],
          child: Container(width: 1.2, height: 1.2,
            decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withAlpha(128))))),
        SafeArea(child: Column(children: [
          Padding(padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Align(alignment: Alignment.topLeft,
              child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(border: Border.all(color: Colors.white.withAlpha(51)), borderRadius: BorderRadius.circular(4)),
                child: Text("Loading Page", style: TextStyle(fontSize: 10, color: Colors.white.withAlpha(128)))))),
          Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            PlanetLogo(size: 120), const SizedBox(height: 24),
            const Text("Galaxy",    style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Colors.white,          height: 1)),
            const Text("Navigator", style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Color(0xFF4ecdc4), height: 1.1)),
            const SizedBox(height: 12),
            Text("Discover planets beyond our solar\nsystem...", textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.white.withAlpha(140), height: 1.6)),
          ])),
          Padding(padding: const EdgeInsets.only(bottom: 44), child: Column(children: [
            RotationTransition(turns: _spin,
              child: SizedBox(width: 42, height: 42,
                child: CircularProgressIndicator(value: 0.75, strokeWidth: 3,
                  backgroundColor: Colors.white.withAlpha(31),
                  valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4ecdc4)),
                  strokeCap: StrokeCap.round))),
            const SizedBox(height: 14),
            Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(border: Border.all(color: Colors.white.withAlpha(38)), borderRadius: BorderRadius.circular(4)),
              child: Text("iOS Loading", style: TextStyle(fontSize: 11, color: Colors.white.withAlpha(102)))),
          ])),
        ])),
      ]),
    );
  }
}

// ── MAIN SCREEN (bottom nav) ──────────────────────────────
class MainScreen extends StatefulWidget {
  final bool darkMode; final double fontSize;
  final Function(bool) toggleDark; final Function(double) setFontSize;
  const MainScreen({super.key, required this.darkMode, required this.fontSize, required this.toggleDark, required this.setFontSize});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _tab = 1;
  List<Planet> favorites = [];
  late bool darkMode;
  late double fontSize;

  @override
  void initState() { super.initState(); darkMode = widget.darkMode; fontSize = widget.fontSize; }

  void toggleFav(Planet p) => setState(() {
    if (favorites.any((f) => f.id == p.id)) {
      favorites.removeWhere((f) => f.id == p.id);
    } else {
      favorites.add(p);
    }
  });
  bool isFav(Planet p) => favorites.any((f) => f.id == p.id);

  @override
  Widget build(BuildContext context) {
    final th = AppTheme(darkMode);
    final screens = [
      FavoritesScreen(favorites: favorites, toggleFav: toggleFav, isFav: isFav, th: th, fontSize: fontSize),
      HomeScreen(toggleFav: toggleFav, isFav: isFav, th: th, fontSize: fontSize),
      SettingsScreen(darkMode: darkMode, fontSize: fontSize,
        onToggleDark: (v) => setState(() => darkMode = v),
        onFontSize:   (v) => setState(() => fontSize = v),
        th: th),
    ];
    return Scaffold(
      backgroundColor: th.bg,
      body: screens[_tab],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(color: th.topbar, border: Border(top: BorderSide(color: th.border))),
        child: BottomNavigationBar(
          currentIndex: _tab, onTap: (i) => setState(() => _tab = i),
          backgroundColor: Colors.transparent, elevation: 0,
          selectedItemColor: th.accent, unselectedItemColor: th.textHint,
          selectedFontSize: 9, unselectedFontSize: 9,
          items: [
            BottomNavigationBarItem(
              icon: Stack(clipBehavior: Clip.none, children: [
                const Icon(Icons.favorite_border, size: 24),
                if (favorites.isNotEmpty) Positioned(right: -4, top: -4,
                  child: Container(width: 14, height: 14,
                    decoration: const BoxDecoration(color: Color(0xFFef4444), shape: BoxShape.circle),
                    child: Center(child: Text("${favorites.length}", style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold))))),
              ]),
              label: "Favorite",
            ),
            const BottomNavigationBarItem(icon: Icon(Icons.home_outlined,    size: 24), label: "Home"),
            const BottomNavigationBarItem(icon: Icon(Icons.settings_outlined, size: 24), label: "Settings"),
          ],
        ),
      ),
    );
  }
}

// ── HOME SCREEN ───────────────────────────────────────────
class HomeScreen extends StatefulWidget {
  final Function(Planet) toggleFav; final bool Function(Planet) isFav;
  final AppTheme th; final double fontSize;
  const HomeScreen({super.key, required this.toggleFav, required this.isFav, required this.th, required this.fontSize});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String sortBy = "name";
  bool _isRefreshing = false;

  List<Planet> get sorted {
    final list = [...kPlanets];
    list.sort((a, b) {
      if (sortBy == "name")     return a.name.compareTo(b.name);
      if (sortBy == "distance") return a.distNum.compareTo(b.distNum);
      if (sortBy == "year")     return b.year.compareTo(a.year);
      if (sortBy == "size")     return a.sizeNum.compareTo(b.sizeNum);
      return 0;
    });
    return list;
  }

  String subtitle(Planet p) {
    if (sortBy == "distance") return "📍 ${p.distance}";
    if (sortBy == "year")     return "📅 ${p.year}";
    if (sortBy == "size")     return "📏 ${p.radios}";
    return p.star;
  }

  Future<void> _onRefresh() async {
    setState(() => _isRefreshing = true);
    await simulateRefresh(context, widget.th, "Home");
    if (mounted) setState(() => _isRefreshing = false);
  }

  @override
  Widget build(BuildContext context) {
    final th = widget.th; final fs = widget.fontSize;
    return SafeArea(child: Column(children: [
      AppTopBar(title: "ExoPlanets", th: th),
      Expanded(child: RefreshIndicator(
        onRefresh: _onRefresh,
        color: th.accent,
        backgroundColor: th.bg2,
        displacement: 40,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(), // needed for refresh to work even when content fits screen
          child: Column(children: [
            // Refresh hint
            if (_isRefreshing)
              Padding(padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: th.accent)),
                  const SizedBox(width: 8),
                  Text("Refreshing data...", style: TextStyle(fontSize: 11, color: th.textHint)),
                ])),

            // Search bar
            Padding(padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
              child: GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => SearchScreen(th: th, fontSize: fs, toggleFav: widget.toggleFav, isFav: widget.isFav))),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(color: th.bg2, border: Border.all(color: th.border), borderRadius: BorderRadius.circular(10)),
                  child: Row(children: [
                    Expanded(child: Text("Search planets...", style: TextStyle(color: th.textHint, fontSize: fs))),
                    Icon(Icons.search, color: th.textHint, size: 18),
                  ]),
                ))),

            // Sort buttons
            Padding(padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
              child: Row(children: [
                Text("Sort", style: TextStyle(fontSize: fs - 1, color: th.textSub)),
                const SizedBox(width: 8),
                ...["name","distance","year","size"].map((s) => Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: GestureDetector(
                    onTap: () => setState(() => sortBy = s),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: sortBy == s ? th.sortActive : th.bg,
                        border: Border.all(color: sortBy == s ? th.accent : th.border),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(s[0].toUpperCase() + s.substring(1),
                        style: TextStyle(fontSize: fs - 2, color: sortBy == s ? th.accent : th.textSub,
                          fontWeight: sortBy == s ? FontWeight.w600 : FontWeight.normal)),
                    ),
                  ))),
              ])),

            // Hero banner
            Padding(padding: const EdgeInsets.fromLTRB(14, 4, 14, 4),
              child: ClipRRect(borderRadius: BorderRadius.circular(12),
                child: Container(height: 155,
                  decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
                    colors: [Color(0xFF080d1f), Color(0xFF0f2855), Color(0xFF0d3b2e)])),
                  child: Stack(children: [
                    Center(child: PlanetLogo(size: 90)),
                    Positioned(bottom: 10, left: 12,
                      child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                        decoration: BoxDecoration(color: Colors.black.withAlpha(128), borderRadius: BorderRadius.circular(4)),
                        child: const Text("NASA Exoplanet Archive", style: TextStyle(color: Color(0xCCC8DEFF), fontSize: 10)))),
                  ])))),

            // Planet list
            Padding(padding: const EdgeInsets.fromLTRB(14, 2, 14, 12),
              child: Column(children: sorted.map((p) => GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => DetailScreen(planet: p, th: th, fontSize: fs, toggleFav: widget.toggleFav, isFav: widget.isFav))),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(border: Border(bottom: BorderSide(color: th.border.withAlpha(128)))),
                  child: Row(children: [
                    PlanetCircle(planet: p, size: 40), const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(p.name, style: TextStyle(fontSize: fs, color: th.textMain, fontWeight: FontWeight.w500)),
                      Text(subtitle(p), style: TextStyle(fontSize: fs - 2, color: th.textHint)),
                    ])),
                    Icon(Icons.chevron_right, color: th.textHint, size: 18),
                  ]),
                ),
              )).toList())),
          ]),
        ),
      )),
    ]));
  }
}

// ── SEARCH SCREEN ─────────────────────────────────────────
class SearchScreen extends StatefulWidget {
  final AppTheme th; final double fontSize;
  final Function(Planet) toggleFav; final bool Function(Planet) isFav;
  const SearchScreen({super.key, required this.th, required this.fontSize, required this.toggleFav, required this.isFav});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _ctrl = TextEditingController();
  String query = "";
  String sortBy = "name";
  // Uses global list so recent searches persist across navigations

  List<Planet> get results {
    final list = kPlanets.where((p) =>
      p.name.toLowerCase().contains(query.toLowerCase()) ||
      p.star.toLowerCase().contains(query.toLowerCase())).toList();
    list.sort((a, b) {
      if (sortBy == "name")     return a.name.compareTo(b.name);
      if (sortBy == "distance") return a.distNum.compareTo(b.distNum);
      if (sortBy == "size")     return a.sizeNum.compareTo(b.sizeNum);
      if (sortBy == "year")     return b.year.compareTo(a.year);
      return 0;
    });
    return list;
  }

  // Add to recent only when user taps a planet
  void openDetail(Planet p) {
    // Add to recent list if not already there (max 5 items)
    setState(() {
      gRecentPlanets.removeWhere((r) => r.id == p.id);
      gRecentPlanets.insert(0, p);
      if (gRecentPlanets.length > 5) gRecentPlanets.removeLast();
    });
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => DetailScreen(planet: p, th: widget.th, fontSize: widget.fontSize, toggleFav: widget.toggleFav, isFav: widget.isFav)));
  }

  Future<void> _onRefresh() async {
    setState(() { query = ""; _ctrl.clear(); });
    await simulateRefresh(context, widget.th, "Search");
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final th = widget.th; final fs = widget.fontSize;
    return Scaffold(backgroundColor: th.bg,
      body: SafeArea(child: Column(children: [
        AppTopBar(title: "ExoPlanets", th: th, showBack: true),

        Padding(padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
          child: TextField(
            controller: _ctrl, autofocus: true,
            onChanged: (v) => setState(() => query = v),
            style: TextStyle(color: th.textMain, fontSize: fs),
            decoration: InputDecoration(
              hintText: "Search planets...", hintStyle: TextStyle(color: th.textHint),
              prefixIcon: Icon(Icons.search, color: query.isEmpty ? th.accent : th.textHint),
              suffixIcon: query.isNotEmpty
                ? GestureDetector(onTap: () { _ctrl.clear(); setState(() => query = ""); },
                    child: Icon(Icons.close, color: th.textHint))
                : null,
              filled: true, fillColor: th.bg2,
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: th.accent, width: 1.5)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: th.accent, width: 1.5)),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
            ),
          )),

        // Sort row — only show when searching
        if (query.isNotEmpty)
          Padding(padding: const EdgeInsets.fromLTRB(14, 8, 14, 4),
            child: Row(children: [
              Text("Sort", style: TextStyle(fontSize: fs - 2, color: th.textSub)),
              const SizedBox(width: 8),
              ...[
                {"key": "name",     "label": "Name"},
                {"key": "distance", "label": "Distance"},
                {"key": "year",     "label": "Year"},
                {"key": "size",     "label": "Size"},
              ].map((s) => Padding(padding: const EdgeInsets.only(right: 6),
                child: GestureDetector(
                  onTap: () => setState(() => sortBy = s["key"]!),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: sortBy == s["key"] ? th.sortActive : th.bg,
                      border: Border.all(color: sortBy == s["key"] ? th.accent : th.border),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(s["label"]!,
                      style: TextStyle(fontSize: fs - 2,
                        color: sortBy == s["key"] ? th.accent : th.textSub,
                        fontWeight: sortBy == s["key"] ? FontWeight.w600 : FontWeight.normal)),
                  ),
                ))),
            ])),

        // List
        Expanded(child: RefreshIndicator(
          onRefresh: _onRefresh,
          color: th.accent,
          backgroundColor: th.bg2,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              // ── Empty query: show recent searches only ──
              if (query.isEmpty) ...[
                if (gRecentPlanets.isEmpty)
                  // No searches yet
                  Padding(padding: const EdgeInsets.only(top: 60),
                    child: Column(children: [
                      Icon(Icons.history, size: 48, color: th.textHint),
                      const SizedBox(height: 12),
                      Text("No recent searches", style: TextStyle(fontSize: fs, color: th.textHint)),
                      const SizedBox(height: 6),
                      Text("Search for a planet to see it here", style: TextStyle(fontSize: fs - 2, color: th.textHint)),
                    ]))
                else ...[
                  // Header with clear button
                  Padding(padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text("Recent Search", style: TextStyle(fontSize: fs, fontWeight: FontWeight.w600, color: th.textMain)),
                      GestureDetector(
                        onTap: () => setState(() => gRecentPlanets.clear()),
                        child: Text("Clear all", style: TextStyle(fontSize: fs - 2, color: th.accent)),
                      ),
                    ])),
                  // Only show recently searched planets
                  ...gRecentPlanets.map((p) => _SearchTile(
                    planet: p, th: th, fontSize: fs,
                    showHistory: true,
                    onTap: () => openDetail(p),
                    onRemove: () => setState(() => gRecentPlanets.removeWhere((r) => r.id == p.id)),
                  )),
                ],
              ]

              // ── Has query: show filtered + sorted results ──
              else ...[
                Padding(padding: const EdgeInsets.fromLTRB(14, 8, 14, 4),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text("${results.length} result${results.length != 1 ? 's' : ''}",
                      style: TextStyle(fontSize: fs, fontWeight: FontWeight.w600, color: th.textMain)),
                    Text("sorted by $sortBy", style: TextStyle(fontSize: fs - 3, color: th.accent)),
                  ])),
                if (results.isEmpty)
                  Padding(padding: const EdgeInsets.all(40),
                    child: Center(child: Text('No planets found for "$query"',
                      style: TextStyle(color: th.textHint, fontSize: fs))))
                else
                  ...results.map((p) => _SearchTile(
                    planet: p, th: th, fontSize: fs,
                    onTap: () => openDetail(p),
                  )),
              ],
            ],
          ),
        )),
      ])),
    );
  }
}

class _SearchTile extends StatelessWidget {
  final Planet planet; final AppTheme th; final double fontSize;
  final VoidCallback onTap;
  final bool showHistory;
  final VoidCallback? onRemove;
  const _SearchTile({required this.planet, required this.th, required this.fontSize, required this.onTap, this.showHistory = false, this.onRemove});

  @override
  Widget build(BuildContext context) => GestureDetector(onTap: onTap,
    child: Container(margin: const EdgeInsets.symmetric(horizontal: 14),
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: th.border.withAlpha(128)))),
      child: Row(children: [
        // History clock icon or planet circle
        if (showHistory)
          Container(width: 40, height: 40, decoration: BoxDecoration(shape: BoxShape.circle, color: th.bg2, border: Border.all(color: th.border)),
            child: Icon(Icons.history, color: th.textHint, size: 18))
        else
          PlanetCircle(planet: planet, size: 40),
        const SizedBox(width: 12),
        Expanded(child: Text(planet.name, style: TextStyle(fontSize: fontSize, color: th.textMain, fontWeight: FontWeight.w500))),
        // Remove from recent button
        if (showHistory && onRemove != null)
          GestureDetector(
            onTap: onRemove,
            child: Padding(padding: const EdgeInsets.only(left: 8),
              child: Icon(Icons.close, color: th.textHint, size: 16))),
      ])));
}

// ── DETAIL SCREEN ─────────────────────────────────────────
class DetailScreen extends StatefulWidget {
  final Planet planet; final AppTheme th; final double fontSize;
  final Function(Planet) toggleFav; final bool Function(Planet) isFav;
  const DetailScreen({super.key, required this.planet, required this.th, required this.fontSize, required this.toggleFav, required this.isFav});
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  Future<void> _onRefresh() async {
    await simulateRefresh(context, widget.th, "Planet Details");
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final th = widget.th; final fs = widget.fontSize; final p = widget.planet;
    final rows = [["Host Star", p.star], ["Discovery Year", "${p.year}"], ["Discovery Method", p.method], ["Planet Radios", p.radios], ["Distance", p.distance]];
    return Scaffold(backgroundColor: th.bg,
      body: SafeArea(child: Column(children: [
        AppTopBar(title: "Planet Details", th: th, showBack: true),
        Expanded(child: RefreshIndicator(
          onRefresh: _onRefresh,
          color: th.accent,
          backgroundColor: th.bg2,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(p.name, style: TextStyle(fontSize: fs + 14, fontWeight: FontWeight.w700, color: th.textMain)),
              const SizedBox(height: 24),
              ...rows.map((r) => Container(
                padding: const EdgeInsets.symmetric(vertical: 11),
                decoration: BoxDecoration(border: Border(bottom: BorderSide(color: th.border.withAlpha(128)))),
                child: Row(children: [
                  SizedBox(width: 165, child: Text(r[0], style: TextStyle(fontSize: fs, color: th.textSub))),
                  Text("- ", style: TextStyle(color: th.textHint, fontSize: fs - 1)),
                  Expanded(child: Text(r[1], style: TextStyle(fontSize: fs, color: th.textMain))),
                ]),
              )),
              const SizedBox(height: 20),
              Text(p.desc, style: TextStyle(fontSize: fs - 1, color: th.textSub, height: 1.75)),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () { widget.toggleFav(p); setState(() {}); },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
                  decoration: BoxDecoration(border: Border.all(color: th.textSub), borderRadius: BorderRadius.circular(22), color: th.bg),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(widget.isFav(p) ? Icons.favorite : Icons.favorite_border,
                      color: widget.isFav(p) ? const Color(0xFFef4444) : th.textMain, size: 18),
                    const SizedBox(width: 8),
                    Text(widget.isFav(p) ? "Remove from Favorites" : "Add to Favorites",
                      style: TextStyle(fontSize: fs, color: th.textMain, fontWeight: FontWeight.w500)),
                  ]),
                ),
              ),
              // Pull to refresh hint
              const SizedBox(height: 40),
              Center(child: Text("↓ Pull down to refresh", style: TextStyle(fontSize: 11, color: th.textHint))),
            ]),
          ),
        )),
      ])),
    );
  }
}

// ── FAVORITES SCREEN ──────────────────────────────────────
class FavoritesScreen extends StatefulWidget {
  final List<Planet> favorites;
  final Function(Planet) toggleFav; final bool Function(Planet) isFav;
  final AppTheme th; final double fontSize;
  const FavoritesScreen({super.key, required this.favorites, required this.toggleFav, required this.isFav, required this.th, required this.fontSize});
  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  Future<void> _onRefresh() async {
    await simulateRefresh(context, widget.th, "Favorites");
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final th = widget.th; final fs = widget.fontSize;
    return SafeArea(child: Column(children: [
      AppTopBar(title: "Favorites", th: th),
      Expanded(child: RefreshIndicator(
        onRefresh: _onRefresh,
        color: th.accent,
        backgroundColor: th.bg2,
        child: widget.favorites.isEmpty
          ? LayoutBuilder(builder: (ctx, constraints) => ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: constraints.maxHeight,
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.favorite_border, size: 52, color: th.textHint),
                    const SizedBox(height: 14),
                    Text("No saved planets yet", style: TextStyle(fontSize: fs + 2, fontWeight: FontWeight.w500, color: th.textMain)),
                    const SizedBox(height: 8),
                    Text("Open any planet and tap\n\"Add to Favorites\"",
                      textAlign: TextAlign.center, style: TextStyle(fontSize: fs - 1, color: th.textSub, height: 1.6)),
                    const SizedBox(height: 16),
                    Text("↓ Pull down to refresh", style: TextStyle(fontSize: 11, color: th.textHint)),
                  ])),
              ]))
          : ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              children: [
                ...widget.favorites.map((p) => GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(
                    builder: (_) => DetailScreen(planet: p, th: th, fontSize: fs, toggleFav: widget.toggleFav, isFav: widget.isFav))),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    decoration: BoxDecoration(border: Border(bottom: BorderSide(color: th.border.withAlpha(128)))),
                    child: Row(children: [
                      PlanetCircle(planet: p, size: 40), const SizedBox(width: 12),
                      Expanded(child: Text(p.name, style: TextStyle(fontSize: fs, color: th.textMain, fontWeight: FontWeight.w500))),
                      GestureDetector(onTap: () => widget.toggleFav(p),
                        child: const Icon(Icons.favorite, color: Color(0xFFef4444), size: 20)),
                    ]),
                  ),
                )),
                Padding(padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Center(child: Text("↓ Pull down to refresh", style: TextStyle(fontSize: 11, color: th.textHint)))),
              ]),
      )),
    ]));
  }
}

// ── SETTINGS SCREEN ───────────────────────────────────────
class SettingsScreen extends StatefulWidget {
  final bool darkMode; final double fontSize;
  final Function(bool) onToggleDark; final Function(double) onFontSize;
  final AppTheme th;
  const SettingsScreen({super.key, required this.darkMode, required this.fontSize, required this.onToggleDark, required this.onFontSize, required this.th});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notification = true;

  Future<void> _onRefresh() async {
    await simulateRefresh(context, widget.th, "Settings");
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final th = widget.th; final fs = widget.fontSize;
    return SafeArea(child: Column(children: [
      AppTopBar(title: "Settings", th: th),
      Expanded(child: RefreshIndicator(
        onRefresh: _onRefresh,
        color: th.accent,
        backgroundColor: th.bg2,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            // Dark Mode
            _SettingRow(label: "Dark Mode", subtitle: widget.darkMode ? "Dark theme active" : "Light theme active",
              th: th, fontSize: fs,
              trailing: Switch(value: widget.darkMode, onChanged: widget.onToggleDark,
                activeTrackColor: th.accent, thumbColor: const WidgetStatePropertyAll(Colors.white))),

            // Font Size
            Container(padding: const EdgeInsets.symmetric(vertical: 17),
              decoration: BoxDecoration(border: Border(bottom: BorderSide(color: th.border.withAlpha(128)))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text("Font Size", style: TextStyle(fontSize: fs + 1, color: th.textMain)),
                const SizedBox(height: 10),
                Row(children: [
                  ...{"Small": 12.0, "Medium": 14.0, "Large": 16.0}.entries.map((e) => Expanded(child: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () => widget.onFontSize(e.value),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: widget.fontSize == e.value ? th.sortActive : th.bg,
                          border: Border.all(color: widget.fontSize == e.value ? th.accent : th.border),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(child: Text(e.key,
                          style: TextStyle(fontSize: e.value - 2, color: widget.fontSize == e.value ? th.accent : th.textSub,
                            fontWeight: widget.fontSize == e.value ? FontWeight.w700 : FontWeight.normal))),
                      ),
                    )))),
                ]),
                const SizedBox(height: 8),
                Text("Preview: This text shows your chosen size", style: TextStyle(fontSize: fs - 1, color: th.textHint)),
              ])),

            // Notification
            _SettingRow(label: "Notification", subtitle: notification ? "Notifications on" : "Notifications off",
              th: th, fontSize: fs,
              trailing: Switch(value: notification, onChanged: (v) => setState(() => notification = v),
                activeTrackColor: th.accent, thumbColor: const WidgetStatePropertyAll(Colors.white))),

            // Help Me
            GestureDetector(
              onTap: () => showModalBottomSheet(context: context, backgroundColor: th.bg,
                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
                isScrollControlled: true,
                builder: (_) => _HelpModal(th: th, fontSize: fs)),
              child: _SettingRow(label: "Help Me", subtitle: "FAQs & how to use the app", th: th, fontSize: fs,
                trailing: Container(width: 28, height: 28,
                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: th.border)),
                  child: Center(child: Text("?", style: TextStyle(color: th.textSub, fontSize: 15))))),
            ),

            const SizedBox(height: 24),
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AboutScreen(th: th, fontSize: fs))),
              child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 13),
                decoration: BoxDecoration(color: th.bg, border: Border.all(color: th.border), borderRadius: BorderRadius.circular(22)),
                child: Center(child: Text("About Us", style: TextStyle(fontSize: fs, color: th.textMain, fontWeight: FontWeight.w500)))),
            ),

            Padding(padding: const EdgeInsets.symmetric(vertical: 16),
              child: Center(child: Text("↓ Pull down to refresh", style: TextStyle(fontSize: 11, color: th.textHint)))),
          ],
        ),
      )),
    ]));
  }
}

class _SettingRow extends StatelessWidget {
  final String label, subtitle; final AppTheme th; final double fontSize; final Widget trailing;
  const _SettingRow({required this.label, required this.subtitle, required this.th, required this.fontSize, required this.trailing});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 17),
    decoration: BoxDecoration(border: Border(bottom: BorderSide(color: th.border.withAlpha(128)))),
    child: Row(children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: TextStyle(fontSize: fontSize + 1, color: th.textMain)),
        const SizedBox(height: 2),
        Text(subtitle, style: TextStyle(fontSize: fontSize - 2, color: th.textHint)),
      ])),
      trailing,
    ]),
  );
}

// ── HELP MODAL ────────────────────────────────────────────
class _HelpModal extends StatelessWidget {
  final AppTheme th; final double fontSize;
  const _HelpModal({required this.th, required this.fontSize});
  @override
  Widget build(BuildContext context) {
    final items = [
      ["🔍 How do I search?",           "Tap the search bar on Home and type a planet or star name."],
      ["♡ How do I save a planet?",     "Open a planet's detail page and tap 'Add to Favorites'."],
      ["⚙ How do I change font size?",  "Settings → Font Size → choose Small, Medium, or Large."],
      ["🌙 How do I enable Dark Mode?", "Settings → Dark Mode toggle. The whole app switches instantly."],
      ["🔄 How do I refresh?",          "Pull down from the top of any screen to refresh the data."],
      ["📡 Where is the data from?",    "NASA's Exoplanet Archive — exoplanetarchive.ipac.caltech.edu."],
    ];
    return Padding(padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 20, left: 20, right: 20, top: 20),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 36, height: 4, decoration: BoxDecoration(color: th.border, borderRadius: BorderRadius.circular(2))),
        const SizedBox(height: 16),
        Align(alignment: Alignment.centerLeft,
          child: Text("Help & Support", style: TextStyle(fontSize: fontSize + 2, fontWeight: FontWeight.w700, color: th.textMain))),
        const SizedBox(height: 12),
        ...items.map((item) => Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: th.bg2, border: Border.all(color: th.border), borderRadius: BorderRadius.circular(10)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(item[0], style: TextStyle(fontSize: fontSize,     fontWeight: FontWeight.w600, color: th.textMain)),
            const SizedBox(height: 3),
            Text(item[1], style: TextStyle(fontSize: fontSize - 1, color: th.textSub, height: 1.5)),
          ]))),
        const SizedBox(height: 6),
        GestureDetector(onTap: () => Navigator.pop(context),
          child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(color: th.accent, borderRadius: BorderRadius.circular(20)),
            child: const Center(child: Text("Close", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14))))),
        const SizedBox(height: 8),
      ]));
  }
}

// ── ABOUT SCREEN ──────────────────────────────────────────
class AboutScreen extends StatefulWidget {
  final AppTheme th; final double fontSize;
  const AboutScreen({super.key, required this.th, required this.fontSize});
  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  Future<void> _onRefresh() async {
    await simulateRefresh(context, widget.th, "About");
    if (mounted) setState(() {});
  }

  void _launchURL(String url) {
    showDialog(context: context, builder: (_) => AlertDialog(
      backgroundColor: widget.th.bg2,
      title: Text("Open Link", style: TextStyle(color: widget.th.textMain)),
      content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("Copy this link and open it in your browser:", style: TextStyle(color: widget.th.textSub, fontSize: 13)),
        const SizedBox(height: 12),
        SelectableText(url, style: TextStyle(color: widget.th.accent, fontSize: 13)),
      ]),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text("Close", style: TextStyle(color: widget.th.accent)))],
    ));
  }

  @override
  Widget build(BuildContext context) {
    final th = widget.th; final fs = widget.fontSize;
    final infoRows = [
      {"label": "Data Source:",   "value": "NASA Exoplanet Archive",                    "url": "",                                         "isLink": false},
      {"label": "API Reference:", "value": "https://api.nasa.gov",                      "url": "https://api.nasa.gov",                      "isLink": true},
      {"label": "Website:",       "value": "https://exoplanetarchive.ipac.caltech.edu", "url": "https://exoplanetarchive.ipac.caltech.edu", "isLink": true},
    ];
    return Scaffold(backgroundColor: th.bg,
      body: SafeArea(child: Column(children: [
        AppTopBar(title: "About Us", th: th, showBack: true),
        Expanded(child: RefreshIndicator(
          onRefresh: _onRefresh,
          color: th.accent,
          backgroundColor: th.bg2,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              PlanetLogo(size: 88), const SizedBox(height: 12),
              Text("Galaxy Navigator", style: TextStyle(fontSize: fs + 8, fontWeight: FontWeight.w800, color: th.textMain)),
              const SizedBox(height: 4),
              Text("NASA EXOPLANET EXPLORER", style: TextStyle(fontSize: fs - 2, color: th.accent, letterSpacing: 1.5)),
              const SizedBox(height: 16),
              Text('"Galaxy Explorer is an educational mobile app designed to help users learn about planets beyond our solar system."',
                textAlign: TextAlign.center, style: TextStyle(fontSize: fs, color: th.textSub, height: 1.8, fontStyle: FontStyle.italic)),
              const SizedBox(height: 16),
              Container(width: double.infinity, decoration: BoxDecoration(border: Border(top: BorderSide(color: th.border))),
                child: Column(children: infoRows.map((r) {
                  final isLink = r["isLink"] as bool;
                  return GestureDetector(
                    onTap: isLink ? () => _launchURL(r["url"] as String) : null,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: th.border.withAlpha(128)))),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(r["label"] as String, style: TextStyle(fontSize: fs - 2, color: th.textHint)),
                        const SizedBox(height: 2),
                        Row(children: [
                          Expanded(child: Text(r["value"] as String,
                            style: TextStyle(fontSize: fs - 1, color: isLink ? th.accent : th.textMain,
                              decoration: isLink ? TextDecoration.underline : TextDecoration.none,
                              decorationColor: th.accent))),
                          if (isLink) Icon(Icons.open_in_new, size: 14, color: th.accent),
                        ]),
                      ]),
                    ),
                  );
                }).toList())),
              const SizedBox(height: 14),
              Container(width: double.infinity, padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: th.bg2, border: Border.all(color: th.border), borderRadius: BorderRadius.circular(12)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text("Developer",                style: TextStyle(fontSize: fs - 2, color: th.textHint)),
                  const SizedBox(height: 4),
                  Text("L.W. Irusha Dananjaya",   style: TextStyle(fontSize: fs + 1, fontWeight: FontWeight.w600, color: th.textMain)),
                  const SizedBox(height: 2),
                  Text("Student ID: G21337844",   style: TextStyle(fontSize: fs - 1, color: th.textSub)),
                  Text("Module: CO2404 — Cross-Platform Development", style: TextStyle(fontSize: fs - 1, color: th.textSub)),
                ])),
              const SizedBox(height: 16),
              Text("Version 1.0.1", style: TextStyle(fontSize: fs - 1, color: th.textHint)),
              const SizedBox(height: 8),
              Text("↓ Pull down to refresh", style: TextStyle(fontSize: 11, color: th.textHint)),
            ]),
          ),
        )),
      ])),
    );
  }
}