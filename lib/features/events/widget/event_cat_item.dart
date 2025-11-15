import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

import '../../../core/extensions/context_ext.dart';

class EventCatItem extends StatelessWidget {

  final String icon;
  final String title;
  final bool isSelected;

  const EventCatItem({
    super.key, 
    required this.icon, 
    required this.title,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(
          icon,
          width: 20,
          height: 20,
        ),
        const SizedBox(height: 10),
        GradientText(
          title, 
          colors: isSelected ? [
            const Color(0xFF4EB152),
            const Color(0xFF15612E),
          ] : [
            Colors.white,
            const Color(0xFF6C6C6C),
          ],
          style: context.textTheme.labelSmall?.copyWith(
            height: 1.2,
          ),
        ),
      ],
    );
  }
}