import 'package:space_app/core/app_assets.dart';

class Planet {
  final String name;
  final String about;
  final num distanceFromSun;
  final num gravity;
  final String image;
  final num lengthOfDay;
  final num mass;
  final num orbitalPeriod;
  final num radius;
  final num surfaceArea;
  final String title;

  Planet(
      this.name,
      this.about,
      this.distanceFromSun,
      this.gravity,
      this.image,
      this.lengthOfDay,
      this.mass,
      this.orbitalPeriod,
      this.radius,
      this.surfaceArea,
      this.title,
      );
}

class PlanetData {
  static final List<Planet> planets = [
    Planet(
      'Sun',
      'The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun\'s magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.',
      0,
      274,
      AppAssets().main,
      0,
      0,
      695700,
      1.989e30,
      6.09e12,
      'The Sun: Our Solar System\'s Star',
    ),
    Planet(
      'Mercury',
      'Mercury is the smallest planet in our solar system and closest to the Sun. Despite being so close to the Sun, it is not the hottest planet. Mercury has a very thin atmosphere, which means it cannot retain heat effectively. Its surface is heavily cratered, similar to our Moon, and temperatures vary wildly between extreme heat during the day and extreme cold at night.',
      57909227,
      3.7,
      AppAssets().mercury,
      1407.60,
      3.301e23,
      0.24,
      2439.70,
      7.48e7,
      'Mercury: The Closest Planet',
    ),
    Planet(
      'Venus',
      'Venus is often referred to as Earth\'s twin due to its similar size and composition. However, its thick atmosphere, composed primarily of carbon dioxide, traps heat, making it the hottest planet in our solar system. This greenhouse effect has created a hostile environment with temperatures hot enough to melt lead. Venus is also shrouded in a thick layer of sulfuric acid clouds, which reflect sunlight and give it a yellowish appearance.',
      108209072,
      8.87,
      AppAssets().venus,
      5832.20,
      4.867e24,
      0.62,
      6051.80,
      4.60e8,
      'Venus: Earth\'s Toxic Twin',
    ),
    Planet(
      'Earth',
      'Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth\'s magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.',
      149598026,
      9.81,
      AppAssets().earth,
      23.93,
      5.972e24,
      1,
      6371,
      5.10e8,
      'Earth: Our Blue Marble',
    ),
    Planet(
      'Mars',
      'Mars, often called the Red Planet due to its reddish hue caused by iron oxide, is a cold, rocky world with a thin atmosphere. It has polar ice caps, ancient riverbeds, and evidence of past volcanic activity, suggesting that it once had a warmer, wetter climate. Mars is a prime target for exploration due to its potential for past or present life, and NASA\'s Perseverance rover is currently searching for signs of ancient microbial life on the planet\'s surface.',
      227943824,
      3.71,
      AppAssets().mars,
      24.62,
      6.39e23,
      1.88,
      3389.50,
      1.45e8,
      'Mars: The Red Planet',
    ),
    Planet(
      'Jupiter',
      'Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium. Its Great Red Spot, a massive storm that has been raging for centuries, is a testament to its turbulent atmosphere. Jupiter has a strong magnetic field and numerous moons, including Europa, which is believed to have a subsurface ocean that could potentially harbor life.',
      778547669,
      24.79,
      AppAssets().jupyter,
      9.92,
      1.898e27,
      11.86,
      69911,
      6.21e15,
      'Jupiter: The Gas Giant',
    ),
    Planet(
      'Saturn',
      'Saturn is best known for its spectacular rings, which are composed of countless ice particles and rocks. It is a gas giant with a composition similar to Jupiter, but its rings and moons give it a distinct appearance. Saturn\'s largest moon, Titan, has a thick atmosphere and is the only known celestial body outside of Earth with liquid lakes and rivers.',
      1426666422,
      10.44,
      AppAssets().saturn,
      10.66,
      5.683e26,
      29.46,
      58232,
      4.27e15,
      'Saturn: The Ringed Planet',
    ),
    Planet(
      'Uranus',
      'Uranus is an ice giant with a unique axial tilt, causing its seasons to be extreme. It is surrounded by faint rings and has numerous moons, including Miranda, known for its chaotic terrain. Uranus\'s atmosphere is composed primarily of hydrogen, helium, and methane, giving it a pale blue color.',
      2870990000,
      8.69,
      AppAssets().uranus,
      17.24,
      8.681e25,
      84.01,
      25362,
      8.1e15,
      'Uranus: The Tilted Planet',
    ),
    Planet(
      'Neptune',
      'Neptune is the farthest planet from the Sun and is another ice giant. Its atmosphere is similar to Uranus, but it is a deeper blue color due to the presence of methane. Neptune has several moons, including Triton, which orbits the planet in a retrograde direction and is believed to be a captured Kuiper Belt object.',
      4498252900,
      11.15,
      AppAssets().neptune,
      16.11,
      1.024e26,
      164.8,
      24622,
      7.65e15,
      'Neptune: The Distant World',
    ),
  ];
}