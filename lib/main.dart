import 'package:flutter/material.dart';

void main() => runApp(const SpaceExplorerApp());

const navy = Color(0xFF173B87);
const panel = Color(0xFF0B1531);
const accent = Color(0xFFFF3155);

class Planet {
  const Planet(
    this.name,
    this.image,
    this.title,
    this.about,
    this.distance,
    this.day,
    this.year,
    this.radius,
    this.mass,
    this.gravity,
  );
  final String name,
      image,
      title,
      about,
      distance,
      day,
      year,
      radius,
      mass,
      gravity;
}

// Planet facts and descriptions come from the supplied Solar System Data.xlsx.
const planets = <Planet>[
  Planet(
    'Sun',
    'sun.png',
    'Our Solar System’s Star',
    'The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy. Nuclear fusion in its core releases the energy that reaches the planets.',
    'Center of the solar system',
    '0',
    '0',
    '695,700 km',
    '1.989 × 10³⁰ kg',
    '274 m/s²',
  ),
  Planet(
    'Mercury',
    'mercury.png',
    'The Closest Planet',
    'Mercury is the smallest planet and the closest to the Sun. Its surface is covered in craters, and temperatures change dramatically between day and night.',
    '57.9 million km',
    '1,407.6',
    '0.24',
    '2,439.7 km',
    '3.301 × 10²³ kg',
    '3.7 m/s²',
  ),
  Planet(
    'Venus',
    'venus.png',
    "Earth's Toxic Twin",
    'Venus is often called Earth’s twin because of its similar size. Its thick carbon dioxide atmosphere traps heat, making it the hottest planet in our solar system.',
    '108.2 million km',
    '5,832.2',
    '0.62',
    '6,051.8 km',
    '4.867 × 10²⁴ kg',
    '8.87 m/s²',
  ),
  Planet(
    'Earth',
    'earth.png',
    'Our Blue Marble',
    'Earth is the only known planet that supports life. Liquid water, a breathable atmosphere, and a protective magnetic field help make it our home.',
    '149.6 million km',
    '23.93',
    '1.00',
    '6,371 km',
    '5.972 × 10²⁴ kg',
    '9.81 m/s²',
  ),
  Planet(
    'Mars',
    'mars.png',
    'The Red Planet',
    'Mars is a cold, rocky world with a thin atmosphere. Its reddish color comes from iron oxide, and its ancient riverbeds hint at a wetter past.',
    '227.9 million km',
    '24.62',
    '1.88',
    '3,389.5 km',
    '6.39 × 10²³ kg',
    '3.71 m/s²',
  ),
  Planet(
    'Jupiter',
    'jupiter.png',
    'The Gas Giant',
    'Jupiter is the largest planet in our solar system. This gas giant is famous for its Great Red Spot, a huge storm, and its many moons.',
    '778.5 million km',
    '9.92',
    '11.86',
    '69,911 km',
    '1.898 × 10²⁷ kg',
    '24.79 m/s²',
  ),
  Planet(
    'Saturn',
    'saturn.png',
    'The Ringed Planet',
    'Saturn is best known for its spectacular rings, made of countless pieces of ice and rock. It is a gas giant with many fascinating moons.',
    '1.43 billion km',
    '10.66',
    '29.46',
    '58,232 km',
    '5.683 × 10²⁶ kg',
    '10.44 m/s²',
  ),
  Planet(
    'Uranus',
    'uranus.png',
    'The Tilted Planet',
    'Uranus is an ice giant with an unusual axial tilt that gives it extreme seasons. Methane in its atmosphere gives the planet its pale blue color.',
    '2.87 billion km',
    '17.24',
    '84.01',
    '25,362 km',
    '8.681 × 10²⁵ kg',
    '8.69 m/s²',
  ),
  Planet(
    'Neptune',
    'neptune.png',
    'The Distant World',
    'Neptune is the farthest planet from the Sun. It is a deep blue ice giant with powerful winds and a moon called Triton.',
    '4.50 billion km',
    '16.11',
    '164.8',
    '24,622 km',
    '1.024 × 10²⁶ kg',
    '11.15 m/s²',
  ),
];

class SpaceExplorerApp extends StatelessWidget {
  const SpaceExplorerApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Explore the Universe',
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: navy,
          colorScheme: const ColorScheme.dark(primary: accent, surface: panel),
        ),
        home: const HomePage(),
      );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  final Set<String> savedPlanets = {};

  @override
  Widget build(BuildContext context) {
    final shown = tab == 1
        ? planets.where((p) => savedPlanets.contains(p.name)).toList()
        : planets;
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 26),
              sliver: SliverList.list(children: [
                _buildHero(context),
                const SizedBox(height: 28),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        tab == 1 ? 'Saved worlds' : 'Solar system',
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w700),
                      ),
                    ),
                    Text('${shown.length} planets',
                        style: const TextStyle(
                            color: Colors.white60, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 14),
                if (shown.isEmpty && tab == 1)
                  Container(
                    height: 120,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: panel, borderRadius: BorderRadius.circular(18)),
                    child: const Text('Tap the heart on a planet to save it.',
                        style: TextStyle(color: Colors.white60)),
                  ),
                if (shown.isNotEmpty)
                  SizedBox(
                    height: 232,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: shown.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) => _PlanetCard(
                        planet: shown[index],
                        number: index + 1,
                        isSaved: savedPlanets.contains(shown[index].name),
                        onTap: () => _openPlanet(context, shown[index],
                            savedPlanets, () => setState(() {})),
                      ),
                    ),
                  ),
                const SizedBox(height: 24),
                _buildFactCard(),
              ]),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        height: 68,
        backgroundColor: const Color(0xFF102D70),
        indicatorColor: Colors.white.withValues(alpha: .12),
        selectedIndex: tab,
        onDestinationSelected: (value) => setState(() => tab = value),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.explore_outlined), label: 'Explore'),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            label: 'Bookmarks',
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() => Padding(
        padding: const EdgeInsets.fromLTRB(20, 13, 18, 12),
        child: Row(children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
                color: const Color(0xFF24509A),
                borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.public, size: 21, color: Colors.white),
          ),
          const SizedBox(width: 10),
          const Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text('Explore the Universe',
                    style:
                        TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                SizedBox(height: 2),
                Text('OUR SOLAR SYSTEM',
                    style: TextStyle(
                        color: Colors.white60,
                        fontSize: 9,
                        letterSpacing: 1.5)),
              ])),
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: () => setState(() => tab = 1 - tab),
            icon: Icon(tab == 1 ? Icons.bookmark : Icons.bookmark_border,
                color: accent),
          ),
        ]),
      );

  Widget _buildHero(BuildContext context) => Container(
        height: 350,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
            color: const Color(0xFF091329),
            borderRadius: BorderRadius.circular(24)),
        child: Stack(children: [
          const Positioned.fill(child: CustomPaint(painter: _StarPainter())),
          Positioned(
              right: -72,
              top: 50,
              child: Image.asset('assets/images/earth.png',
                  width: 320, height: 320, fit: BoxFit.contain)),
          Positioned.fill(
              child: DecoratedBox(
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                const Color(0xFF091329),
                const Color(0xFF091329).withValues(alpha: .92),
                const Color(0xFF091329).withValues(alpha: .08)
              ])))),
          Positioned(
              left: 20,
              top: 20,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .08),
                    borderRadius: BorderRadius.circular(20)),
                child: const Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.circle, color: accent, size: 7),
                  SizedBox(width: 6),
                  Text('SPACE • 01',
                      style: TextStyle(
                          fontSize: 9,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w600))
                ]),
              )),
          Positioned(
              left: 22,
              right: 110,
              bottom: 22,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('A JOURNEY\nBEYOND THE STARS',
                        style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 2,
                            color: Colors.white70,
                            height: 1.7)),
                    const SizedBox(height: 8),
                    const Text('Explore the\nUniverse',
                        style: TextStyle(
                            fontSize: 31,
                            height: 1.03,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -.6)),
                    const SizedBox(height: 9),
                    const Text('Discover the worlds of our solar system.',
                        style: TextStyle(
                            color: Colors.white70, fontSize: 11, height: 1.35)),
                    const SizedBox(height: 15),
                    FilledButton.icon(
                      onPressed: () => _openPlanet(
                          context,
                          planets
                              .firstWhere((planet) => planet.name == 'Earth'),
                          savedPlanets,
                          () => setState(() {})),
                      style: FilledButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 10),
                          shape: const StadiumBorder()),
                      icon: const Icon(Icons.arrow_forward, size: 15),
                      label: const Text('Start exploring',
                          style: TextStyle(
                              fontSize: 11, fontWeight: FontWeight.w700)),
                    ),
                  ])),
          Positioned(
              right: 16,
              top: 19,
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: .28),
                    shape: BoxShape.circle),
                child: const Icon(Icons.more_horiz,
                    size: 19, color: Colors.white70),
              )),
        ]),
      );

  Widget _buildFactCard() => Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
            color: panel,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white.withValues(alpha: .06))),
        child: const Row(children: [
          Icon(Icons.auto_awesome, color: accent, size: 20),
          SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text('DID YOU KNOW?',
                    style: TextStyle(
                        color: Colors.white54,
                        fontSize: 9,
                        letterSpacing: 1.3,
                        fontWeight: FontWeight.w700)),
                SizedBox(height: 5),
                Text('A year on Neptune lasts about 165 Earth years.',
                    style: TextStyle(
                        fontSize: 12, height: 1.35, color: Colors.white)),
              ])),
        ]),
      );
}

class _PlanetCard extends StatelessWidget {
  const _PlanetCard(
      {required this.planet,
      required this.number,
      required this.isSaved,
      required this.onTap});
  final Planet planet;
  final int number;
  final bool isSaved;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          width: 158,
          padding: const EdgeInsets.fromLTRB(13, 12, 13, 13),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: const Color(0xFF0B1838),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white.withValues(alpha: .07)),
          ),
          child: Stack(children: [
            const Positioned.fill(
                child: CustomPaint(painter: _StarPainter(density: 24))),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(number.toString().padLeft(2, '0'),
                    style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 10,
                        letterSpacing: 1.5)),
                Icon(isSaved ? Icons.bookmark : Icons.arrow_outward,
                    size: 15, color: isSaved ? accent : Colors.white54),
              ]),
              Expanded(
                  child: Center(
                      child: Image.asset('assets/images/${planet.image}',
                          width: 118, height: 118, fit: BoxFit.contain))),
              Text(planet.name,
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 16)),
              const SizedBox(height: 3),
              Text(planet.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white60, fontSize: 10)),
              const SizedBox(height: 9),
              Container(
                  height: 2,
                  width: 28,
                  decoration: BoxDecoration(
                      color: accent, borderRadius: BorderRadius.circular(3))),
            ]),
          ]),
        ),
      );
}

class _StarPainter extends CustomPainter {
  const _StarPainter({this.density = 48});
  final int density;
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withValues(alpha: .48);
    for (var i = 0; i < density; i++) {
      final x = ((i * 73 + 19) % 997) / 997 * size.width;
      final y = ((i * 137 + 41) % 991) / 991 * size.height;
      final radius = i % 9 == 0 ? 1.15 : .55;
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _StarPainter oldDelegate) =>
      oldDelegate.density != density;
}

void _openPlanet(
  BuildContext context,
  Planet planet,
  Set<String> saved,
  VoidCallback onChanged,
) =>
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlanetPage(
          planet: planet,
          isSaved: saved.contains(planet.name),
          onToggleSaved: () {
            if (saved.contains(planet.name)) {
              saved.remove(planet.name);
            } else {
              saved.add(planet.name);
            }
            onChanged();
          },
        ),
      ),
    );

class PlanetPage extends StatefulWidget {
  const PlanetPage({
    super.key,
    required this.planet,
    required this.isSaved,
    required this.onToggleSaved,
  });
  final Planet planet;
  final bool isSaved;
  final VoidCallback onToggleSaved;
  @override
  State<PlanetPage> createState() => _PlanetPageState();
}

class _PlanetPageState extends State<PlanetPage> {
  late bool isSaved = widget.isSaved;
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          backgroundColor: navy,
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          title: Text(widget.planet.name),
          actions: [
            IconButton(
              onPressed: () {
                setState(() => isSaved = !isSaved);
                widget.onToggleSaved();
              },
              icon: Icon(
                isSaved ? Icons.favorite : Icons.favorite_border,
                color: accent,
              ),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(22, 8, 22, 30),
          children: [
            Container(
              height: 270,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                  color: const Color(0xFF091329),
                  borderRadius: BorderRadius.circular(24)),
              child: Stack(children: [
                const Positioned.fill(
                    child: CustomPaint(painter: _StarPainter(density: 56))),
                Center(
                    child: Image.asset('assets/images/${widget.planet.image}',
                        width: 245, height: 245, fit: BoxFit.contain)),
                Positioned(
                    left: 14,
                    top: 14,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 11, vertical: 7),
                      decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: .34),
                          borderRadius: BorderRadius.circular(18)),
                      child: Text(
                          'PLANET PROFILE  /  ${widget.planet.name.toUpperCase()}',
                          style: const TextStyle(
                              fontSize: 9,
                              letterSpacing: 1.1,
                              color: Colors.white70)),
                    )),
              ]),
            ),
            const SizedBox(height: 22),
            Text(
              widget.planet.name.toUpperCase(),
              style: const TextStyle(
                color: accent,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              widget.planet.title,
              style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -.4),
            ),
            const SizedBox(height: 12),
            Text(
              widget.planet.about,
              style: const TextStyle(color: Colors.white70, height: 1.55),
            ),
            const SizedBox(height: 24),
            const Text(
              'Planet facts',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _Fact(
                    label: 'Distance from Sun', value: widget.planet.distance),
                _Fact(
                    label: 'Length of day',
                    value: '${widget.planet.day} hours'),
                _Fact(
                  label: 'Orbital period',
                  value: '${widget.planet.year} Earth years',
                ),
                _Fact(label: 'Radius', value: widget.planet.radius),
                _Fact(label: 'Mass', value: widget.planet.mass),
                _Fact(label: 'Gravity', value: widget.planet.gravity),
              ],
            ),
          ],
        ),
      );
}

class _Fact extends StatelessWidget {
  const _Fact({required this.label, required this.value});
  final String label, value;
  @override
  Widget build(BuildContext context) => SizedBox(
        width: (MediaQuery.sizeOf(context).width - 54) / 2,
        child: Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: const Color(0xFF0B1838),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.white.withValues(alpha: .05)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.white60, fontSize: 11),
              ),
              const SizedBox(height: 7),
              Text(
                value,
                style:
                    const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      );
}
