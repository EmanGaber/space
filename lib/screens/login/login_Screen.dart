import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../home/home_Screen.dart';
import 'custom_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  static const routeName = "login";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Layer One: Image fits width + height
          Image.asset(
            'assets/images/planet.png',
            fit: BoxFit.cover,
          ),

          // Layer Two: Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Explore\nThe\nUniverse',
                style: AppTextStyles.whiteBold48,
              ),
            ),
          ),

          // Layer Three: Button at bottom
          Positioned(
            left: 16,
            right: 16,
            bottom: 24,
            child: CustomElevatedButton(
              title: 'Explore',
              onPressed: () {
                // TODO: Go to Home
                Navigator.pushReplacementNamed(context, HomeScreen.routeName);

              },
            ),
          ),
        ],
      ),
    );
  }
}