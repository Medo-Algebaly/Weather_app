import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

/* ===================== HOME ===================== */

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  List<String> cities = ["Cairo"];
  String selectedCity = "Cairo";

  // Settings
  bool isCelsius = true;
  bool isPressureHPa = true;

  void addCity() {
    setState(() {
      cities.add("City ${cities.length + 1}");
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      WeatherPage(
        city: selectedCity,
        isCelsius: isCelsius,
        isPressureHPa: isPressureHPa,
        onAddCity: addCity,
        cities: cities,
        onSelectCity: (city) {
          setState(() {
            selectedCity = city;
          });
        },
      ),
      SettingsPage(
        isCelsius: isCelsius,
        isPressureHPa: isPressureHPa,
        onTempChange: (val) {
          setState(() {
            isCelsius = val;
          });
        },
        onPressureChange: (val) {
          setState(() {
            isPressureHPa = val;
          });
        },
      ),
      const AboutPage(),
    ];

    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.wb_sunny),
            label: "Weather",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: "About",
          ),
        ],
      ),
    );
  }
}

/* ===================== WEATHER ===================== */

class WeatherPage extends StatelessWidget {
  final String city;
  final bool isCelsius;
  final bool isPressureHPa;
  final VoidCallback onAddCity;
  final List<String> cities;
  final Function(String) onSelectCity;

  const WeatherPage({
    super.key,
    required this.city,
    required this.isCelsius,
    required this.isPressureHPa,
    required this.onAddCity,
    required this.cities,
    required this.onSelectCity,
  });

  @override
  Widget build(BuildContext context) {
    double temp = 32;
    double nightTemp = 25;
    double wind = 12;
    double pressure = 1012;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue, Colors.lightBlueAccent],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            /* ===== Top Bar ===== */
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PopupMenuButton<String>(
                  onSelected: onSelectCity,
                  itemBuilder: (context) {
                    return cities
                        .map((c) => PopupMenuItem(
                              value: c,
                              child: Text(c),
                            ))
                        .toList();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      city,
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                IconButton(
                  onPressed: onAddCity,
                  icon: const Icon(Icons.add, color: Colors.white),
                )
              ],
            ),

            const SizedBox(height: 20),

            const Icon(Icons.wb_sunny,
                size: 100, color: Colors.yellow),

            const SizedBox(height: 20),

            Text(
              "${temp.toStringAsFixed(0)}° ${isCelsius ? "C" : "F"}",
              style: const TextStyle(
                fontSize: 50,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Text(
              "Sunny",
              style: TextStyle(fontSize: 20, color: Colors.white70),
            ),

            const SizedBox(height: 30),

            /* ===== Weather Info ===== */
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _infoBox("Night", "${nightTemp.toStringAsFixed(0)}°"),
                _infoBox("Wind", "$wind km/h"),
                _infoBox(
                  "Pressure",
                  isPressureHPa ? "$pressure hPa" : "${(pressure * 0.75).toStringAsFixed(0)} mmHg",
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  static Widget _infoBox(String title, String value) {
    return Column(
      children: [
        Text(title,
            style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 5),
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
      ],
    );
  }
}

/* ===================== SETTINGS ===================== */

class SettingsPage extends StatelessWidget {
  final bool isCelsius;
  final bool isPressureHPa;
  final Function(bool) onTempChange;
  final Function(bool) onPressureChange;

  const SettingsPage({
    super.key,
    required this.isCelsius,
    required this.isPressureHPa,
    required this.onTempChange,
    required this.onPressureChange,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SwitchListTile(
          title: const Text("Celsius / Fahrenheit"),
          value: isCelsius,
          onChanged: onTempChange,
        ),
        SwitchListTile(
          title: const Text("hPa / mmHg"),
          value: isPressureHPa,
          onChanged: onPressureChange,
        ),
      ],
    );
  }
}

/* ===================== ABOUT ===================== */

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Weather App 🚀\nBuilt with Flutter",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 22),
      ),
    );
  }
}