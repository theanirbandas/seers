import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

import '../../../core/extensions/context_ext.dart';
import '../../../core/gen/assets.gen.dart';
import '../../../core/res/app_colors.dart';
import '../../../core/res/app_strings.dart';
import '../../common_widgets/custom_pill.dart';

class CashbackCard extends StatelessWidget {
  const CashbackCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomPill(
                  child: Text(
                    AppStrings.assured,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                GradientText(
                  AppStrings.tenPercentCashback, 
                  colors: [
                    Colors.black,
                    const Color(0xFF15612E),
                  ],
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GradientText(
                  'On every purchase\nwith Tixoo+', 
                  colors: [
                    Colors.black,
                    const Color(0xFF15612E),
                  ],
                  style: context.textTheme.bodyMedium?.copyWith(
                    height: 1.2,
                  ),
                )
              ],
            ),
            const Spacer(),
            SvgPicture.asset(
              Assets.icons.arrowUpRight,
            ),
          ],
        ),
      ),
    );
  }
}