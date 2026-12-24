
import 'package:flutter/material.dart';
import 'package:space/dataModel/PlanetDM.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../login/custom_button.dart';
import '../planet_details/planet_details_screen.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const routeName = "home";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<PlanetDM> planets = const [
    PlanetDM(0, 'Sun', 'assets/images/sun.png'),
    PlanetDM(1, 'Mercury', 'assets/images/mercury.png'),
    PlanetDM(2, 'Venus', 'assets/images/venus.png'),
    PlanetDM(3, 'Earth', 'assets/images/earth.png'),
    PlanetDM(4, 'Mars', 'assets/images/mars.png'),
    PlanetDM(5, 'Jupiter', 'assets/images/jupiter.png'),
    PlanetDM(6, 'Saturn', 'assets/images/saturn.png'),
    PlanetDM(7, 'Uranus', 'assets/images/uranus.png'),
    PlanetDM(8, 'Neptune', 'assets/images/neptune.png'),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final planet = planets[_currentIndex];

    return Scaffold(
      backgroundColor: AppColors.black, // #0E0E0E
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            // 1) Stacked AppBar
            _buildHeader(),

            // 2) PageView - swipe page by page
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: planets.length,
                onPageChanged: (index) {
                  setState(() => _currentIndex = index);
                },
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Image.asset(planets[index].image, fit: BoxFit.contain),
                  );
                },
              ),
            ),

            // 3) Arrows + Planet Name
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _arrowButton(Icons.arrow_back, () {
                  _controller.previousPage(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                }),
                Text(planet.name, style: AppTextStyles.whiteBold24.copyWith(
                  letterSpacing: 48 * -0.03, // -1.44
                ),),
                _arrowButton(Icons.arrow_forward, () {
                  _controller.nextPage(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                }),
              ],
            ),
            const SizedBox(height: 49),

            // 4) Explore Button
            SizedBox(
              width: double.infinity,
              child: CustomElevatedButton(
                title: 'Explore ${planet.name}',
                onPressed: () {
                  // TODO: Navigate with arguments
                  Navigator.pushNamed(
                    context,
                    PlanetDetailsScreen.routeName,
                    arguments: _currentIndex,
                  );
                },
              ),
            ),
            const SizedBox(height: 22),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 220,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Layer 1: Image Background
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset('assets/images/header.png', fit: BoxFit.cover),
          ),

          // Layer 2: Gradient as Image
          Image.asset(
            'assets/images/gradient.png',
            fit: BoxFit.fill,
          ),
          // Layer 3: Top Title - Top Center
          const Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: Text(
              'Explore',
              textAlign: TextAlign.center,
              style: AppTextStyles.whiteBold24,
            ),
          ),

          // Layer 4: Bottom Title - Bottom Left
          const Positioned(

            left: 4,
            bottom: 24,
            child: Text(
              'Which planet\nwould you like to explore?',
              style: AppTextStyles.whiteBold24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _arrowButton(IconData icon, VoidCallback onPressed) {
    return SizedBox(
      width: 43,
      height: 43,
      child: CircleAvatar(
        backgroundColor: AppColors.red ,
        child: IconButton(
          padding: EdgeInsets.zero,
          onPressed: onPressed,
          icon: Icon(icon, color: AppColors.white, size: 20),
        ),
      ),
    );
  }
}