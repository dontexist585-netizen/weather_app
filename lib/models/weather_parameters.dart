class WeatherParameters {
  final String tempMax;
  final String tempActual;
  final String tempFeel;
  final String tempMin;
  final String pressure;
  final String humidity;

  const WeatherParameters({
    required this.tempMax,
    required this.tempActual,
    required this.tempFeel,
    required this.tempMin,
    required this.pressure,
    required this.humidity,
  });

  factory WeatherParameters.fromJson(Map<String, dynamic> json) {
    print(json);
    try {
      WeatherParameters weatherParameters = WeatherParameters(
        tempMax: (json['temp_max'] -273.15).toStringAsFixed(2),
        tempActual: (json['temp']-273.15).toStringAsFixed(2),
        tempFeel: (json['feels_like']-273.15).toStringAsFixed(2),
        tempMin: (json['temp_min']-273.15).toStringAsFixed(2),
        pressure: json['pressure'].toString(),
        humidity: json['humidity'].toString(),
      );
      return weatherParameters;
    } catch (e) {
      throw Exception("Error Parsing Weather Parameters");
    }
  }
}
