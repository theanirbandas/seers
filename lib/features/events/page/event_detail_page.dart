import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

import '../../../core/extensions/context_ext.dart';
import '../../../core/gen/assets.gen.dart';
import '../../../models/event/event.dart';
import '../../common_widgets/custom_button.dart';
import '../widget/event_detail_date_item.dart';

@RoutePage()
class EventDetailPage extends StatefulWidget {

  final Event event;

  const EventDetailPage({super.key, required this.event});

  @override
  State<EventDetailPage> createState() => _EventDetailPageState();
}

class _EventDetailPageState extends State<EventDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F5),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.favorite_border_outlined,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.upload,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Card(
              elevation: 24,
              shadowColor: const Color(0x34000012),
              color: Colors.white,
              surfaceTintColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: CachedNetworkImage(
                    imageUrl: widget.event.image,
                    fit: BoxFit.cover,
                    height: 400,
                    placeholder: (context, url) => Assets.images.placeholder.image(),
                    errorWidget: (context, url, _) => Assets.images.placeholder.image(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Column(
                children: [
                  GradientText(
                    widget.event.title, 
                    colors: [
                      const Color(0xFF202020),
                      const Color(0xFF15612E),
                    ],
                    style: context.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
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
                  const SizedBox(height: 20),
                  EventDetailDateItem(
                    dateTime: DateTime.tryParse(widget.event.date) ?? DateTime.now(),
                  ),
                  const SizedBox(height: 14),
                  EventDetailDateItem(
                    dateTime: DateTime.tryParse(widget.event.date) ?? DateTime.now(),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 30,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(40),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Base Price',
                          style: context.textTheme.labelSmall?.copyWith(
                            color: Colors.grey,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                    
                        Text(
                          '₹ ${widget.event.price * 100}',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const CustomButton(
                    title: 'Book Now',
                    fontSize: 16,
                  )
                ],
              ),
            )
          ],
        )
      ),
    );
  }
}