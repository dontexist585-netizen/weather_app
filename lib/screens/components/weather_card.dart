import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:weather_app/providers/weather_provider.dart';
import 'package:weather_app/screens/components/build_weather_row.dart';
import 'package:weather_app/screens/components/error_state.dart';
import 'package:weather_app/screens/components/loading_state.dart';

class WeatherCard extends ConsumerWidget {
  const WeatherCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherState = ref.watch(weatherNotifier);

    if (weatherState.isLoading) {
      return const LoadingState();
    }

    if (weatherState.weather == null) {
      return ErrorState(
        message: weatherState.errorMessage ?? "No weather data found",
      );
    }

    final weather = weatherState.weather!;

    return Card(
      color: Colors.white,
      elevation: 3,
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Center(
              child: Text(
                '${weather.city}, ${weather.country}',
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 24,
                ),
              ),
            ),
            const Divider(),

            const SizedBox(height: 16),

            BuildWeatherRow(
              title: "Weather Type",
              value: weather.weatherData.weatherName,
            ),

            BuildWeatherRow(
              title: "Description",
              value: weather.weatherData.weatherDescription,
            ),

            const SizedBox(height: 16),

            const Center(
              child: Text(
                "Parameters",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const Divider(),
            const SizedBox(height: 8),

            BuildWeatherRow(
              title: "Temperature",
              value: '${weather.weatherParameters.tempActual} °C',
            ),

            BuildWeatherRow(
              title: "Feels Like",
              value: '${weather.weatherParameters.tempFeel} °C',
            ),

            BuildWeatherRow(
              title: "Max Temperature",
              value: '${weather.weatherParameters.tempMax} °C',
            ),

            BuildWeatherRow(
              title: "Min Temperature",
              value: '${weather.weatherParameters.tempMin} °C',
            ),

            BuildWeatherRow(
              title: "Pressure",
              value: '${weather.weatherParameters.pressure} hPa',
            ),

            BuildWeatherRow(
              title: "Humidity",
              value: '${weather.weatherParameters.humidity}%',
            ),

            const SizedBox(height: 16,),
            const Center(
              child: Text(
                "Wind Parameters",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const Divider(),
            const SizedBox(height: 8),
            BuildWeatherRow(
              title: "Wind Speed",
              value: "${weather.windData.speed} Km/hr",
            ),
            BuildWeatherRow(
              title: "Wind Direction",
              value: "${weather.windData.direction} ${weather.windData.deg}",
            ),
            BuildWeatherRow(
              title: "Wind Gust",
              value: "${weather.windData.gust.isNotEmpty? weather.windData.gust: ""} ${weather.windData.deg}",
            ),
          ],
        ),
      ),
    );
  }
}
