import 'package:flutter/material.dart';

class CatSectionDivider extends StatelessWidget {
  const CatSectionDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF202020),
            Color(0xFF848484),
            Color(0xFF202020),
          ]
        )
      ),
    );
  }
}