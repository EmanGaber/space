import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:space/screens/home/home_Screen.dart';
import 'package:space/screens/login/login_Screen.dart';
import 'package:space/screens/planet_details/planet_details_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute:
      LoginScreen.routeName,

      routes: {
        LoginScreen.routeName: (_) => LoginScreen(),
        HomeScreen.routeName: (_) => HomeScreen(),
        PlanetDetailsScreen.routeName: (_) =>  PlanetDetailsScreen(),
      },
    );
  }
}
