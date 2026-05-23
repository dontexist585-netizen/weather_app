import 'package:weather_app/models/weather_data.dart';
import 'package:weather_app/models/weather_parameters.dart';
import 'package:weather_app/models/wind_data.dart';

class Weather {
  final String country;
  final String city;
  final int visibility;
  final WindData windData;
  final WeatherData weatherData;
  final WeatherParameters weatherParameters;

  const Weather({
    required this.country,
    required this.city,
    required this.visibility,
    required this.windData,
    required this.weatherData,
    required this.weatherParameters,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(country: json['sys']['country'],
        city: json['name'],
        visibility: json['visibility'],
        windData: WindData.fromJson(json['wind'] as Map<String,dynamic>),
        weatherData: WeatherData.fromJson(json['weather'][0] as Map<String,dynamic>),
        weatherParameters: WeatherParameters.fromJson(json['main']));
  }
}



