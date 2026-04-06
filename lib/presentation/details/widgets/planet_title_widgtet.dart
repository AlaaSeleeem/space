import 'package:flutter/material.dart';
import '../../../core/app_assets.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_styles.dart';

class PlanetTitleWidget extends StatelessWidget implements PreferredSizeWidget {
  const PlanetTitleWidget({
    super.key,
    required this.name,
    required this.title,
  });

  final String name;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Layer 1: Background image — fit full width
        Image.asset(
          AppAssets().earthTopCorner,
          width: double.infinity,
          height: preferredSize.height,
          fit: BoxFit.cover,
        ),

        // Layer 2: Gradient overlay
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.black,
                  Colors.transparent,
                  AppColors.black.withValues(alpha: 0.6),
                ],
              ),
            ),
          ),
        ),

        // Layer 3: Content
        Positioned.fill(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Top row: back button (left) + planet name (center)
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      // Planet name centered
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            name,
                            style: AppStyles().Bold24white,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),

                      // Back button pinned to left — fixed: Positioned with left: 0
                      Positioned(
                        left: 0,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            shape: const CircleBorder(),
                            backgroundColor: AppColors.red,
                            foregroundColor: AppColors.white,
                            padding: const EdgeInsets.all(12),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Icon(Icons.arrow_back, size: 20),
                        ),
                      ),
                    ],
                  ),

                  // Bottom left: planet title / subtitle
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      title,
                      style: AppStyles().Bold24white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size(double.infinity, 144);
}