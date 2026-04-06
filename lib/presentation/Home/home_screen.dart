import 'package:flutter/material.dart';
import 'package:space_app/core/app_colors.dart';
import 'package:space_app/core/app_routes.dart';
import 'package:space_app/core/app_styles.dart';
import 'package:space_app/model/Planet.dart';
import 'package:space_app/presentation/Home/widgets/title_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Total number of planets
  final int _planetCount = PlanetData.planets.length;

  PageController pageController = PageController(initialPage: 0);
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    pageController.addListener(_listenOnPageChange);
  }

  @override
  void dispose() {
    pageController.removeListener(_listenOnPageChange);
    pageController.dispose();
    super.dispose();
  }

  void _listenOnPageChange() {
    // Only update state when page lands exactly on an integer (swipe complete)
    if (pageController.page! % 1 == 0) {
      final newIndex = pageController.page!.toInt() % _planetCount;
      if (newIndex != _currentIndex) {
        setState(() {
          _currentIndex = newIndex;
        });
      }
    }
  }

  void _goToPreviousPlanet() {
    // fixed: circular navigation — wrap to last planet from first
    final currentPage = pageController.page!.toInt();
    if (currentPage == 0) {
      pageController.animateToPage(
        _planetCount - 1,
        duration: const Duration(milliseconds: 500), // fixed: was microseconds
        curve: Curves.easeInOut,
      );
    } else {
      pageController.animateToPage(
        currentPage - 1,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void _goToNextPlanet() {
    final currentPage = pageController.page!.toInt();
    // circular navigation — wrap to first planet after last
    final nextPage = (currentPage + 1) % _planetCount;
    pageController.animateToPage(
      nextPage,
      duration: const Duration(milliseconds: 500), // fixed: was microseconds
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // App bar / title widget
          TitleWidget(),

          // Planet image PageView
          Expanded(
            child: PageView.builder(
              controller: pageController,
              itemCount: _planetCount, // fixed: was missing — caused infinite loop
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Image.asset(
                    PlanetData.planets[index].image,
                    fit: BoxFit.contain,
                  ),
                );
              },
            ),
          ),

          // Navigation row: left arrow — planet name — right arrow
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left arrow button
                ElevatedButton(
                  onPressed: _goToPreviousPlanet,
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    backgroundColor: AppColors.red,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                  child: const Icon(Icons.arrow_back),
                ),

                // Planet name — centered, updates on swipe/tap
                Expanded(
                  child: Text(
                    PlanetData.planets[_currentIndex].name,
                    style: AppStyles().Bold28white, // fixed: spec says 28 bold
                    textAlign: TextAlign.center,
                  ),
                ),

                // Right arrow button
                ElevatedButton(
                  onPressed: _goToNextPlanet,
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    backgroundColor: AppColors.red,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                  child: const Icon(Icons.arrow_forward),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Explore button — full width, red, circular, label updates with planet
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: SizedBox(
              width: double.infinity, // fixed: was not full width
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.planetDetials,
                    arguments: PlanetData.planets[_currentIndex],
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.red,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.all(16),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Explore ${PlanetData.planets[_currentIndex].name}",
                      style: AppStyles().semiBold20white,
                    ),
                    const Icon(Icons.arrow_forward, size: 22),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}