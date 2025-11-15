import 'package:flutter/material.dart';

import '../../core/extensions/context_ext.dart';

class CustomButton extends StatelessWidget {

  final String title;
  final double? fontSize;
  final VoidCallback? onPressed;

  const CustomButton({
    super.key, 
    required this.title, 
    this.onPressed,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Color(0xFF245126),
              Color(0xFF4EB152),
            ],
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          title,
          style: context.textTheme.labelSmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: fontSize ?? 11,
          ),
        ),
      ),
    );
  }
}