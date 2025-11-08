import 'package:flutter/material.dart';
import 'package:news_app/core/routes/page_routes_name.dart';
import 'package:news_app/feature/splash_view/splash_view.dart';

import '../../feature/home_view/home_view.dart';
import '../../feature/search_view/search_view.dart';

abstract class AppRoutes {
  static Route onGeneratesRoute(RouteSettings settings) {
    switch (settings.name) {
      case PageRouteName.initial:
        return MaterialPageRoute(
            builder: (context) => const SplashView(), settings: settings);

      case PageRouteName.home:
        return MaterialPageRoute(
            builder: (context) => const HomeView(), settings: settings);case

    PageRouteName.search:
        return MaterialPageRoute(
            builder: (context) => const SearchView(), settings: settings);

      default:
        return MaterialPageRoute(
            builder: (context) => const SplashView(), settings: settings);
    }
  }
}
