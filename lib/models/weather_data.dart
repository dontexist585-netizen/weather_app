class WeatherData {
  final String weatherName;
  final String weatherDescription;

  const WeatherData({
    required this.weatherName,
    required this.weatherDescription,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    try {
      WeatherData weatherData = WeatherData(
        weatherName: json['main'],
        weatherDescription: json['description'],
      );
      return weatherData;
    } catch (e) {
      throw Exception("Error Parsing Weather Data");
    }
  }
}


