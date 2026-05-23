import 'package:flutter_riverpod/legacy.dart'
    show StateNotifier, StateNotifierProvider;
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/services/weather_state.dart';

class WeatherProvider extends StateNotifier<WeatherState> {
  WeatherProvider() : super(WeatherState());

  void getWeather(String cityName) async {
    state = state.copyWith(isLoading: true);
    try {
      final weather = await WeatherService.fetchWeather(cityName);
      state = state.copyWith(isLoading: false, weather: weather);
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }
}

final weatherNotifier = StateNotifierProvider<WeatherProvider, WeatherState>(
  (ref) => WeatherProvider(),
);
