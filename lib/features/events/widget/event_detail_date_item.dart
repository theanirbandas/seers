import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import '../../../core/extensions/context_ext.dart';
import '../../../core/gen/assets.gen.dart';

class EventDetailDateItem extends StatelessWidget {

  final DateTime dateTime;

  const EventDetailDateItem({super.key, required this.dateTime});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.calendar_month,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Date and Time',
                style: context.textTheme.labelSmall?.copyWith(  
                  color: Colors.grey,
                ),
              ),
              Text(
                DateFormat('EEE, d MMM, h:mm a').format(dateTime),
                style: context.textTheme.labelLarge,
              ),
            ],
          ),
        ),
        SvgPicture.asset(
          Assets.icons.arrowUpRight,
        ),
      ],
    );
  }
}