import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';

// Elevated Button - Title
class CustomElevatedButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;

  const CustomElevatedButton({
    super.key,
    required this.title,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.red,
        foregroundColor: AppColors.white,
        elevation: 0,
        padding: const EdgeInsets.all(16),
        alignment: Alignment.centerLeft, // Title on left like design
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100), // Circular
        ),
      ),
      child:
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppTextStyles.whiteBold20),
      const ImageIcon(
        const AssetImage('assets/images/arrow_right.png'),
        size: 16,
        color: AppColors.white,
      ),
        ],
      ),
    );
  }
}

// Action Button - Circular Arrow
class CustomActionButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final IconData icon;

  const CustomActionButton({
    super.key,
    this.onPressed,
    this.icon = Icons.arrow_forward,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.red,
        foregroundColor: AppColors.white,
        elevation: 0,
        padding: const EdgeInsets.all(16),
        shape: const CircleBorder(), // Circular edges
      ),
      child: Icon(icon, size: 22),
    );
  }
}
