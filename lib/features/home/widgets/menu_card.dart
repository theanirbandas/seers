import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

import '../../../core/extensions/context_ext.dart';
import '../../../core/gen/assets.gen.dart';
import '../../../core/res/app_colors.dart';

class MenuCard extends StatelessWidget {

  final String title;
  final String subTitle;
  final void Function()? onTap;

  const MenuCard({
    super.key, 
    required this.title, 
    required this.subTitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shadowColor: Colors.black26,
        color: AppColors.homeSectionCardBackground,
        surfaceTintColor: AppColors.homeSectionCardBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(
            color: Colors.white,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GradientText(
                      title, 
                      colors: [
                        Colors.black,
                        const Color(0xFF15612E),
                      ],
                      style: context.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      subTitle,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: const Color(0xFF6B6B6B),
                        fontSize: 10,
                        height: 1.2,
                        fontWeight: FontWeight.w400,
                      ),
                    )
                  ],
                ),
              ),
              SvgPicture.asset(
                Assets.icons.arrowUpRight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}