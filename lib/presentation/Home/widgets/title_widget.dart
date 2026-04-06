import 'package:flutter/material.dart';
import '../../../core/app_assets.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_styles.dart';

class TitleWidget extends StatelessWidget {
  const TitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Layer 1: Background image - fit screen width
        Image.asset(
          AppAssets().earthTopCorner,
          width: double.infinity,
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

        // Layer 3: Text content
        Positioned.fill(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Top center: "Explore"
                  Text(
                    "Explore",
                    style: AppStyles().Bold24white,
                    textAlign: TextAlign.center,
                  ),

                  // Bottom left: subtitle
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Which planet \nyou want to explore?",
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
}