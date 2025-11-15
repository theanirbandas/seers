import 'package:flutter/material.dart';

import '../../../core/extensions/context_ext.dart';

class FilterItem extends StatelessWidget {

  final String title;
  final IconData? prefix;
  final IconData? suffix;

  const FilterItem({
    super.key,
    required this.title,
    this.prefix,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          if (prefix != null) ...[
            Icon(
              prefix,
              size: 12,
            ),
            const SizedBox(width: 4),
          ],
          Text(
            title,
            style: context.textTheme.labelSmall,
          ),

          if (suffix != null) ...[
            const SizedBox(width: 4),
            Icon(
              suffix,
              size: 16,
            ),
          ],
        ],
      ),
    );
  }
}