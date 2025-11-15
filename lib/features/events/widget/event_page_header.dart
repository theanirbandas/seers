import 'package:flutter/material.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

import '../../../core/extensions/context_ext.dart';
import '../../../core/res/app_strings.dart';
import '../../common_widgets/top_section.dart';

class EventPageHeader extends StatelessWidget {
  const EventPageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 16,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white, 
            Color(0xFFFFC0C2),
          ],
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TopSection(),
          const SizedBox(height: 40),
          GradientText(
            AppStrings.centralSquare.toUpperCase(), 
            colors: [
              Colors.black,
              const Color(0xFF91282B)
            ],
            style: context.textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          GradientText(
            AppStrings.yourNewAddress.toUpperCase(), 
            colors: [
              Colors.black,
              const Color(0xFF91282B)
            ],
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              height: 1,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}