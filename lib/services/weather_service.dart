import 'dart:convert';
import 'package:weather_app/models/coordinates.dart';
import 'package:weather_app/models/weather.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  WeatherService._();

  static Map<String, Coordinates> cachedCoordinates = {};

  static const String weatherBaseUrl =
      "https://api.openweathermap.org/data/2.5/weather";

  static const String reverseGeocodeBase =
      "http://api.openweathermap.org/geo/1.0/direct";
  static const String apiKey = "bb360842adb3816bf475a6eced10a69b";

  static Future<Coordinates> getCoordinates(String cityName) async {
    if (cachedCoordinates.containsKey(cityName)) {
      return cachedCoordinates[cityName]!;
    }

    final String url = "$reverseGeocodeBase?q=$cityName&appid=$apiKey";
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200) {
        Coordinates coordinates = Coordinates.fromJson(
          jsonDecode(response.body)[0],
        );
        cachedCoordinates[cityName] = coordinates;
        return coordinates;
      }
      throw Exception("Failed to Get Data Status Code ${response.statusCode}");
    } catch (e) {
      throw Exception("Error Fetching Coordinates");
    }
  }

  static Future<Weather> fetchWeather(String cityName) async {
    final cord = await getCoordinates(cityName);
    final lat = cord.latitude;
    final lon = cord.longitude;
    final String url = "$weatherBaseUrl?lat=$lat&lon=$lon&appid=$apiKey";
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200) {
        Weather weather = Weather.fromJson(jsonDecode(response.body));
        return weather;
      }
      throw Exception(
        "Weather Fetching Failed with error ${response.statusCode}",
      );
    } catch (e) {
      rethrow;
    }
  }
}
