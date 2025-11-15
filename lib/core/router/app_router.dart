import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../features/events/page/event_detail_page.dart';
import '../../features/events/page/events_page.dart';
import '../../features/home/page/home_page.dart';
import '../../features/launcher/page/splash_page.dart';
import '../../models/event/event.dart';

part 'app_router.gr.dart';

@singleton
@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      initial: true,
      page: SplashRoute.page,
    ),

    AutoRoute(page: HomeRoute.page),
    AutoRoute(page: EventsRoute.page),
    AutoRoute(page: EventDetailRoute.page),
  ];
}