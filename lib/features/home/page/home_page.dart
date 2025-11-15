import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

import '../../../core/extensions/context_ext.dart';
import '../../../core/res/app_strings.dart';
import '../../../core/router/app_router.dart';
import '../../common_widgets/top_section.dart';
import '../widgets/cashback_card.dart';
import '../widgets/menu_card.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
            child: Column(
              children: [
                const TopSection(),
                const SizedBox(height: 20),
                const CashbackCard(),
                const SizedBox(height: 6),
                SizedBox(
                  height: 150,
                  child: Row(
                    children: [
                      Expanded(
                        child: MenuCard(
                          title: AppStrings.events, 
                          subTitle: AppStrings.browseallevents,
                          onTap: () => context.router.push(const EventsRoute()),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: MenuCard(
                          title: AppStrings.sports, 
                          subTitle: AppStrings.browseallSportsevents,
                          onTap: () => context.router.push(const EventsRoute()),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 120,
                  child: MenuCard(
                    title: AppStrings.clubEvents, 
                    subTitle: AppStrings.browseallClubsevents,
                    onTap: () => context.router.push(const EventsRoute()),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF245126),
                        Color(0xFF246E27),
                      ],
                    ),
                    boxShadow: [
                      const BoxShadow(
                        offset: Offset(2, 2),
                        blurRadius: 5,
                        spreadRadius: 2,
                        color: Color(0x2222220D),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 80),
                      GradientText(
                        '${AppStrings.liveEveryday}!', 
                        colors: [
                          Colors.white,
                          const Color(0xFFCDFFCF),
                        ],
                        style: context.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          style: context.textTheme.labelSmall?.copyWith(
                            color: const Color(0xFF7AFB7E),
                          ),
                          children: [
                            const TextSpan(
                              text: 'Created with ',
                            ),
                            const WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: Icon(
                                Icons.favorite,
                                size: 10,
                                color: Color(0xFF7AFB7E),
                              ),
                            ),
                            const TextSpan(
                              text: ' in Lucknow, India',
                            ),
                          ]
                        )
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}