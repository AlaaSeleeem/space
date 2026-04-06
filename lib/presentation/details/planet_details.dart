import 'package:flutter/material.dart';
import 'package:space_app/core/app_styles.dart';
import 'package:space_app/model/Planet.dart';
import 'package:space_app/presentation/details/widgets/planet_title_widgtet.dart';

class PlanetDetails extends StatelessWidget {
  const PlanetDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final Planet planet =
    ModalRoute.of(context)!.settings.arguments as Planet;

    return Scaffold(
      appBar: PlanetTitleWidget(
        name: planet.name,
        title: planet.title,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // Planet image
            Center(
              child: SizedBox(
                height: 220,
                child: Image.asset(
                  planet.image,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // About title
            Text("About", style: AppStyles().Bold24white),
            const SizedBox(height: 8),

            // About body
            Text(planet.about, style: AppStyles().light16white),

            const SizedBox(height: 20),

            // Stats as underlined text like the design
            _StatLine(label: "Distance from Sun (km)", value: "${planet.distanceFromSun}"),
            _StatLine(label: "Length of Day (hours)", value: "${planet.lengthOfDay}"),
            _StatLine(label: "Orbital Period (Earth years)", value: "${planet.orbitalPeriod}"),
            _StatLine(label: "Radius (km)", value: "${planet.radius}"),
            _StatLine(label: "Mass (kg)", value: "${planet.mass}"),
            _StatLine(label: "Gravity (m/s²)", value: "${planet.gravity}"),
            _StatLine(label: "Surface Area (km²)", value: "${planet.surfaceArea}"),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _StatLine extends StatelessWidget {
  const _StatLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        "$label : $value",
        style: const TextStyle(
          fontSize: 16,
          color: Colors.white,
          fontWeight: FontWeight.bold,
          decoration: TextDecoration.underline,
          decorationColor: Colors.white,
        ),
      ),
    );
  }
}