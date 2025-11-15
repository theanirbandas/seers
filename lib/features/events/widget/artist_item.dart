import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/extensions/context_ext.dart';
import '../../../core/gen/assets.gen.dart';
import '../../../models/artist/artist.dart';

class ArtistItem extends StatelessWidget {

  final Artist artist;
  final bool isLoading;

  const ArtistItem({
    super.key,
    required this.artist,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: isLoading,
      child: Container(
        width: 90,
        padding: const EdgeInsets.all(6),
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: CachedNetworkImage(
                        imageUrl: artist.imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Assets.images.userPlaceholder.image(),
                        errorWidget: (context, url, _) => Assets.images.userPlaceholder.image(),
                      ),
                    ),
                  ),
                    
                  Positioned(
                    top: 10,
                    right: 10,
                    child: SvgPicture.asset(
                      Assets.icons.favBorder,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              artist.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}