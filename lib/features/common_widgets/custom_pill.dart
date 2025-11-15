import 'package:flutter/material.dart';

import '../../core/res/app_colors.dart';

class CustomPill extends StatelessWidget {

  final Widget child;

  const CustomPill({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: const LinearGradient(
          colors: [
            AppColors.primaryButtonBackground1, 
            AppColors.primaryButtonBackground2,
          ],
        ),
      ),
      child: child,
    );
  }
}