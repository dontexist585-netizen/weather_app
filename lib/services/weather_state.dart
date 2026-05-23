import 'package:weather_app/models/weather.dart';

class WeatherState {
  final bool isLoading;
  final String errorMessage;
  final Weather? weather;

  const WeatherState({
    this.isLoading = false,
    this.errorMessage = '',
    this.weather,
  });

  WeatherState copyWith({
    bool? isLoading,
    String? errorMessage,
    Weather? weather,
  }) {
    return WeatherState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      weather: weather,
    );
  }
}
