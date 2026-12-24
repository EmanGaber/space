import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:space/dataModel/PlanetDetailsDM.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';

class PlanetDetailsScreen extends StatelessWidget {
  const PlanetDetailsScreen({super.key});
  static const routeName = "planet-details";

  @override
  Widget build(BuildContext context) {
    // Receive the index of planet sent from HomeScreen
    final index = ModalRoute.of(context)!.settings.arguments as int;


    final planet = getListOfPlanets()[index];

    return Scaffold(
      backgroundColor: AppColors.black, // #0E0E0E
      body: SafeArea(
        top: false, // remove black padding in top
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      // 1) Header Stack
                      _buildHeader(context, planet),
                      const SizedBox(height: 24), // space between header and 3D model


                      // 2) 3D Model
                      SizedBox(
                        height: 350,
                        child: Flutter3DViewer(
                          src: planet.model,
                          progressBarColor: AppColors.red,
                          enableTouch: true,
                          onLoad: (String modelAddress) {
                            debugPrint('Loaded: $modelAddress');
                          },
                          onError: (String error) {
                            debugPrint('Error: $error');
                          },
                        ),
                      ),

                      // 3) About + Details
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('About', style: AppTextStyles.whiteBold24),
                            const SizedBox(height: 12),
                            Text(
                              planet.about,
                              style:  AppTextStyles.whiteLight16,
                            ),
                            const SizedBox(height: 24),

                            _infoText('Distance from Sun (km)', planet.distanceFromSun),
                            _infoText('Length of Day (hours)', planet.lengthOfDay),
                            _infoText('Orbital Period (Earth years)', planet.orbitalPeriod),
                            _infoText('Radius (km)', planet.radius),
                            _infoText('Mass (kg)', planet.mass),
                            _infoText('Gravity (m/s²)', planet.gravity),
                            _infoText('Surface Area (km²)', planet.surfaceArea),
                            const SizedBox(height: 32),
                          ],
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
    );
  }

  Widget _buildHeader(BuildContext context, PlanetDetailsDM planet) {
    return SizedBox(
      height: 170,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Layer 1: Planet image
          Positioned(
            top: -130,
            left: 0,
            right: 0,
            height: 300,
            child: Image.asset('assets/images/header.png', fit: BoxFit.contain),
          ),

          // Layer 2: Gradient
          Image.asset('assets/images/gradient.png', fit: BoxFit.fill),

          // Layer 3: Planet name - centered with back button
          Positioned(
            top: 50,
            left: 0,
            right: 0,
            height: 43,
            child: IgnorePointer(
              child: Center(
                child: Text(
                  planet.name,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.whiteBold24,
                ),
              ),
            ),
          ),

          // Layer 4: Title - 36 space below back button
          // 50 (button top) + 43 (button height) + 36 (space) = 129
          Positioned(
            top: 129,
            left: 0,
            right: 20,
            child: IgnorePointer(
              child: Text(planet.title, style: AppTextStyles.whiteBold24),
            ),
          ),

          // Layer 5: Back button - LAST, on top
          Positioned(
            top: 50,
            left: 0,
            child: SizedBox(
              width: 43,
              height: 43,
              child: CircleAvatar(
                backgroundColor: AppColors.red,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back, color: AppColors.white, size: 20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: RichText(
        text: TextSpan(
          style: AppTextStyles.whiteBold16,
          children: [
            TextSpan(
              text: label,
              style:AppTextStyles.whiteUnderline
            ),
            TextSpan(text: ' : ${value.replaceAll(',', '')}'),
          ],
        ),
      ),
    );
  }
}

List<PlanetDetailsDM> getListOfPlanets()
{
   const List<PlanetDetailsDM> planets = [
    PlanetDetailsDM(
      id: 0,
      name: 'Sun',
      image: 'assets/images/sun.png',
      model: 'assets/models/sun.glb',
      title: "The Sun: Our Solar System's Star",
      about: "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.",
      distanceFromSun: '0',
      lengthOfDay: '0',
      orbitalPeriod: '0',
      radius: '695,700',
      mass: '1.989 × 10³⁰',
      gravity: '274',
      surfaceArea: '6.09 × 10¹²',
    ),
    PlanetDetailsDM(
      id: 1,
      name: 'Mercury',
      image: 'assets/images/mercury.png',
      model: 'assets/models/mercury.glb',
      title: 'Mercury: The Closest Planet',
      about: "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.",
      distanceFromSun: '57,909,227',
      lengthOfDay: '1,407.60',
      orbitalPeriod: '0.24',
      radius: '2,439.70',
      mass: '3.301 × 10²³',
      gravity: '3.7',
      surfaceArea: '7.48 × 10⁷',
    ),
    PlanetDetailsDM(
      id: 2,
      name: 'Venus',
      image: 'assets/images/venus.png',
      model: 'assets/models/venus.glb',
      title: "Venus: Earth's Toxic Twin",
      about: "Venus is often referred to as Earth's twin due to its similar size and composition. However, its thick atmosphere, composed primarily of carbon dioxide, traps heat, making it the hottest planet in our solar system. This greenhouse effect has created a hostile environment with temperatures hot enough to melt lead. Venus is also shrouded in a thick layer of sulfuric acid clouds, which reflect sunlight and give it a yellowish appearance.",
      distanceFromSun: '108,209,072',
      lengthOfDay: '5,832.20',
      orbitalPeriod: '0.62',
      radius: '6,051.80',
      mass: '4.867 × 10²⁴',
      gravity: '8.87',
      surfaceArea: '4.60 × 10⁸',
    ),
    PlanetDetailsDM(
      id: 3,
      name: 'Earth',
      image: 'assets/images/earth.png',
      model: 'assets/models/earth.glb',
      title: 'Earth: Our Blue Marble',
      about: "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth's magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.",
      distanceFromSun: '149,598,026',
      lengthOfDay: '23.93',
      orbitalPeriod: '1',
      radius: '6,371',
      mass: '5.972 × 10²⁴',
      gravity: '9.81',
      surfaceArea: '5.10 × 10⁸',
    ),
    PlanetDetailsDM(
      id: 4,
      name: 'Mars',
      image: 'assets/images/mars.png',
      model: 'assets/models/mars.glb',
      title: 'Mars: The Red Planet',
      about: "Mars, often called the Red Planet due to its reddish hue caused by iron oxide, is a cold, rocky world with a thin atmosphere. It has polar ice caps, ancient riverbeds, and evidence of past volcanic activity, suggesting that it once had a warmer, wetter climate. Mars is a prime target for exploration due to its potential for past or present life, and 【entity-NASA¦canonical_name=NASA】's Perseverance rover is currently searching for signs of ancient microbial life on the planet's surface.",
      distanceFromSun: '227,943,824',
      lengthOfDay: '24.62',
      orbitalPeriod: '1.88',
      radius: '3,389.50',
      mass: '6.39 × 10²³',
      gravity: '3.71',
      surfaceArea: '1.45 × 10⁸',
    ),
    PlanetDetailsDM(
      id: 5,
      name: 'Jupiter',
      image: 'assets/images/jupiter.png',
      model: 'assets/models/jupiter.glb',
      title: 'Jupiter: The Gas Giant',
      about: 'Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium. Its Great Red Spot, a massive storm that has been raging for centuries, is a testament to its turbulent atmosphere. Jupiter has a strong magnetic field and numerous moons, including Europa, which is believed to have a subsurface ocean that could potentially harbor life.',
      distanceFromSun: '778,547,669',
      lengthOfDay: '9.92',
      orbitalPeriod: '11.86',
      radius: '69,911',
      mass: '1.898 × 10²⁷',
      gravity: '24.79',
      surfaceArea: '6.21 × 10¹⁵',
    ),
    PlanetDetailsDM(
      id: 6,
      name: 'Saturn',
      image: 'assets/images/saturn.png',
      model: 'assets/models/saturn.glb',
      title: 'Saturn: The Ringed Planet',
      about: "Saturn is best known for its spectacular rings, which are composed of countless ice particles and rocks. It is a gas giant with a composition similar to Jupiter, but its rings and moons give it a distinct appearance. Saturn's largest moon, Titan, has a thick atmosphere and is the only known celestial body outside of Earth with liquid lakes and rivers.",
      distanceFromSun: '1,426,666,422',
      lengthOfDay: '10.66',
      orbitalPeriod: '29.46',
      radius: '58,232',
      mass: '5.683 × 10²⁶',
      gravity: '10.44',
      surfaceArea: '4.27 × 10¹⁵',
    ),
    PlanetDetailsDM(
      id: 7,
      name: 'Uranus',
      image: 'assets/images/uranus.png',
      model: 'assets/models/uranus.glb',
      title: 'Uranus: The Tilted Planet',
      about: "Uranus is an ice giant with a unique axial tilt, causing its seasons to be extreme. It is surrounded by faint rings and has numerous moons, including Miranda, known for its chaotic terrain. Uranus's atmosphere is composed primarily of hydrogen, helium, and methane, giving it a pale blue color.",
      distanceFromSun: '2,870,990,000',
      lengthOfDay: '17.24',
      orbitalPeriod: '84.01',
      radius: '25,362',
      mass: '8.681 × 10²⁵',
      gravity: '8.69',
      surfaceArea: '8.1 × 10¹⁵',
    ),
    PlanetDetailsDM(
      id: 8,
      name: 'Neptune',
      image: 'assets/images/neptune.png',
      model: 'assets/models/neptune.glb',
      title: 'Neptune: The Distant World',
      about: 'Neptune is the farthest planet from the Sun and is another ice giant. Its atmosphere is similar to Uranus, but it is a deeper blue color due to the presence of methane. Neptune has several moons, including Triton, which orbits the planet in a retrograde direction and is believed to be a captured Kuiper Belt object.',
      distanceFromSun: '4,498,252,900',
      lengthOfDay: '16.11',
      orbitalPeriod: '164.8',
      radius: '24,622',
      mass: '1.024 × 10²⁶',
      gravity: '11.15',
      surfaceArea: '7.65 × 10¹⁵',
    ),
  ];
   return planets;
}