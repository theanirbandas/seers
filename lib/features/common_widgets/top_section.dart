import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

import '../../core/extensions/context_ext.dart';
import '../../core/gen/assets.gen.dart';
import '../../core/res/app_colors.dart';
import '../../core/res/app_strings.dart';
import 'custom_pill.dart';

class TopSection extends StatelessWidget {
  const TopSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(
              Assets.icons.mapPin,
              width: 20,
              height: 20,
            ),
            const SizedBox(width: 4),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GradientText(
                  AppStrings.haldwani,
                  colors: [Colors.black, const Color(0xFF949494)],
                  style: context.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                  ),
                ),
                GradientText(
                  AppStrings.uttrakhandIndia,
                  colors: [Colors.black, const Color(0xFF949494)],
                  style: context.textTheme.labelSmall?.copyWith(
                    fontSize: 10,
                    height: 1.3,
                  ),
                ),
              ],
            ),
            const Spacer(),
            CustomPill(
              child: Row(
                children: [
                  SvgPicture.asset(
                    Assets.icons.lightning,
                    width: 14,
                    height: 14,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    AppStrings.getPlus,
                    style: context.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(width: 6),
            CachedNetworkImage(
              imageUrl: 'https://randomuser.me/api/portraits/men/16.jpg',
              imageBuilder: (context, imageProvider) => CircleAvatar(
                radius: 14,
                backgroundImage: imageProvider,
              ),
              placeholder: (context, url) => CircleAvatar(
                radius: 14,
                backgroundImage: Assets.images.userPlaceholder.provider()
              ),
              errorWidget: (context, url, _) => CircleAvatar(
                radius: 14,
                backgroundImage: Assets.images.userPlaceholder.provider()
              ),
            )
          ],
        ),
        const SizedBox(height: 20),
        TextFormField(
          decoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            contentPadding: EdgeInsets.zero,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.searchBoxBorder,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.searchBoxBorder,
              ),
            ),
            prefixIcon: const Icon(Icons.search),
            prefixIconColor: AppColors.searchBoxText,
            hintText: AppStrings.searchforevents,
            hintStyle: context.textTheme.labelLarge?.copyWith(
              color: AppColors.searchBoxText,
              fontWeight: FontWeight.w400,
            )
          ),
        ),
      ],
    );
  }
}