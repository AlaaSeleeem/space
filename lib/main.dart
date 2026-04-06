import 'package:flutter/material.dart';
import 'package:space_app/core/app_colors.dart';
import 'package:space_app/core/app_routes.dart';
import 'package:space_app/presentation/Home/home_screen.dart';
import 'package:space_app/presentation/details/planet_details.dart';
import 'package:space_app/presentation/login/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Space App',
      initialRoute: AppRoutes.loginRoute,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.black,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.red,
            iconColor: AppColors.white,
            iconSize: 22,
            foregroundColor: AppColors.white,
            padding: const EdgeInsets.all(16),
          ),
        ),
      ),
      routes: {
        AppRoutes.loginRoute: (context) => const LoginScreen(),
        AppRoutes.homeRoute: (context) => const HomeScreen(),
        AppRoutes.planetDetials: (context) => const PlanetDetails(),
      },
    );
  }
}