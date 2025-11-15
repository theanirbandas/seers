import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

import '../../../core/extensions/context_ext.dart';
import '../../../core/gen/assets.gen.dart';
import '../../../models/event/event.dart';

class TrendingEventItem extends StatelessWidget {

  final Event event;
  final bool isLoading;

  const TrendingEventItem({
    super.key, 
    required this.event, 
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Card(
        elevation: 24,
        shadowColor: const Color(0x38000012),
        color: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: CachedNetworkImage(
                  imageUrl: event.image,
                  fit: BoxFit.cover,
                  height: 310,
                  placeholder: (context, url) => Assets.images.placeholder.image(),
                  errorWidget: (context, url, _) => Assets.images.placeholder.image(),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${DateFormat('EEEE, d MMMM, h:mm a').format(
                        DateTime.tryParse(event.date) ?? DateTime.now()
                      )} onwards',
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    const SizedBox(height: 4),
                    GradientText(
                      event.title, 
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      colors: [
                        Colors.black,
                        const Color(0xFF848484),
                      ],
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      height: 1,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Color(0xFF535353),
                            Colors.white,
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            event.place,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                        ),
                        SvgPicture.asset(
                          Assets.icons.arrowUpRight,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '₹ ${event.price * 100} Onwards',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                      )
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}