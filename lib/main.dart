import 'package:flutter/material.dart';
import 'package:news_app/core/routes/app_routes.dart';
import 'package:news_app/feature/home_view/view_model/home_view_model.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme_manager.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(ChangeNotifierProvider(
      create: (context) => HomeViewModel(),
      child:const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      onGenerateRoute: AppRoutes.onGeneratesRoute,
      debugShowCheckedModeBanner: false,
      theme: AppThemeManager.lightThem,
    );
  }
}
