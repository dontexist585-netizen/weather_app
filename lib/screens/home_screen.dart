import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/providers/weather_provider.dart';
import 'package:weather_app/screens/components/error_state.dart';
import 'package:weather_app/screens/components/weather_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController controller = TextEditingController();
  bool showWeatherCard = false;

  void onPressed() {
    setState(() {
      showWeatherCard = true;
    });
    ref.read(weatherNotifier.notifier).getWeather(controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Weather App", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsGeometry.all(16),
          child: SingleChildScrollView(
            child: Column(
              spacing: 50,
              children: [
                TextFormField(
                  controller: controller,
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Icons.cloud_rounded,
                      color: Colors.grey.shade700,
                    ),
                    suffixIcon: IconButton(
                      onPressed: onPressed,
                      icon: Icon(Icons.search, color: Colors.grey.shade700),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    label: Text("Enter City Name"),
                  ),
                ),
                ElevatedButton(
                  onPressed: onPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrangeAccent,
                    shape: ContinuousRectangleBorder(
                      borderRadius: BorderRadiusGeometry.all(
                        Radius.circular(16),
                      ),
                    ),
                  ),
                  child: Text("Show Weather",style: TextStyle(color: Colors.white,fontSize: 16),),
                ),
                showWeatherCard
                    ? Center(child: WeatherCard())
                    : Center(
                        child: ErrorState(
                          message: "Search Result Appears here",
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
