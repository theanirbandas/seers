import 'package:auto_route/auto_route.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import '../../../core/gen/assets.gen.dart';
import '../../../core/res/app_strings.dart';
import '../../../core/router/app_router.dart';
import '../../../models/artist/artist.dart';
import '../../../models/event/event.dart';
import '../cubit/artist_cubit/artist_cubit.dart';
import '../cubit/event_cubit/event_cubit.dart';
import '../widget/artist_item.dart';
import '../widget/cat_section_divider.dart';
import '../widget/event_cat_item.dart';
import '../widget/event_item.dart';
import '../widget/event_page_header.dart';
import '../widget/event_section_title.dart';
import '../widget/filter_item.dart';
import '../widget/trending_event_item.dart';

@RoutePage()
class EventsPage extends StatefulWidget {
  const EventsPage({super.key});

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {

  final ArtistCubit _artistCubit = ArtistCubit();
  final EventCubit _eventCubit = EventCubit();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _artistCubit.loadArtists();
      _eventCubit.loadEvents();
    });
  }

  @override
  void dispose() {
    _artistCubit.close();
    _eventCubit.close();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const EventPageHeader(),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 14,
                ),
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFF202020),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      Expanded(
                        child: EventCatItem(
                          icon: Assets.icons.music, 
                          title: AppStrings.music,
                          isSelected: true,
                        ),
                      ),
                      const CatSectionDivider(),
                      Expanded(
                        child: EventCatItem(
                          icon: Assets.icons.mic, 
                          title: AppStrings.standup,
                        ),
                      ),
                      const CatSectionDivider(),
                      Expanded(
                        child: EventCatItem(
                          icon: Assets.icons.favBook, 
                          title: AppStrings.poetry,
                        ),
                      ),
                      const CatSectionDivider(),
                      Expanded(
                        child: EventCatItem(
                          icon: Assets.icons.mask, 
                          title: AppStrings.theatre,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          
              const SizedBox(height: 30),
              const EventSectionTitle(title: AppStrings.trendingThisWeek),
              BlocBuilder<EventCubit, EventState>(
                bloc: _eventCubit,
                builder: (context, state) => CarouselSlider.builder(
                  options: CarouselOptions(
                    height: 500,
                    viewportFraction: 0.8,
                    enlargeCenterPage: true,
                    enlargeFactor: 0.1
                  ),
                  itemCount: 5, 
                  itemBuilder: (context, i, _) => state is EventLoaded ? InkWell(
                    onTap: () => context.router.push(EventDetailRoute(event: state.events[i])),
                    child: TrendingEventItem(
                      event: state.events[i]
                    ),
                  ) : const TrendingEventItem(
                    event: Event(),
                    isLoading: true,
                  ),
                ),
              ),

              const SizedBox(height: 10),
              const EventSectionTitle(title: AppStrings.artistsOnTixoo),
              const SizedBox(height: 16),
              Container(
                height: 120,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: BlocBuilder<ArtistCubit, ArtistState>(
                  bloc: _artistCubit,
                  builder: (context, state) => ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 10,
                    itemBuilder: (context, index) => state is ArtistLoaded ? ArtistItem(
                      artist: state.artists[index],
                    ) : const ArtistItem(
                      artist: Artist(),
                      isLoading: true,
                    ),
                  ),
                ),
              ),
          
              const SizedBox(height: 30),
              const EventSectionTitle(title: AppStrings.allEvents),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterItem(
                        title: AppStrings.filters,
                        prefix: Icons.filter_list,
                        suffix: Icons.arrow_drop_down,
                      ),
                      SizedBox(width: 8),
                      FilterItem(
                        title: AppStrings.today,
                      ),
                      SizedBox(width: 8),
                      FilterItem(
                        title: AppStrings.tomorrow,
                      ),
                      SizedBox(width: 8),
                      FilterItem(
                        title: '10 km Far Away',
                      ),
                      SizedBox(width: 8),
                      FilterItem(
                        title: AppStrings.music,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              BlocBuilder<EventCubit, EventState>(
                bloc: _eventCubit,
                builder: (context, state) => ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 5,
                  itemBuilder: (context, i) => state is EventLoaded ? InkWell(
                    onTap: () => context.router.push(EventDetailRoute(event: state.events[i])),
                    child: EventItem(
                      event: state.events[i],
                    ),
                  ) : const EventItem(
                    event: Event(),
                    isLoading: true,
                  ),
                )
              )
            ],
          ),
        ),
      ),
    );
  }
}