import 'package:flutter/material.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

import '../../../core/extensions/context_ext.dart';

class EventSectionTitle extends StatelessWidget {

  final String title;

  const EventSectionTitle({super.key, required this.title});

  Widget _stroke([bool isLeft = true]) => Container(
    height: 1,
    width: 30,
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          isLeft ? Colors.white : const Color(0xFF15612E),
          isLeft ? const Color(0xFF15612E) : Colors.white,
        ],
      )
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _stroke(),
        const SizedBox(width: 6),
        GradientText(
          title, 
          colors: [
            Colors.black,
            const Color(0xFF15612E),
          ],
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 6),
        _stroke(false),
      ],
    );
  }
}