class WindData {
  final double speed;
  final double deg;
  final String gust;
  late final String direction;

  String _getDirection(double deg) {
    deg = deg % 360;
    switch (deg) {
      case >= 337.5 || <= 22.5:
        return "North";
      case > 22.5 && <= 67.5:
        return "North-East";
      case > 67.5 && <= 112.5:
        return "East";
      case > 112.5 && <= 157.5:
        return "South-East";
      case > 157.5 && <= 202.5:
        return "South";
      case > 202.5 && <= 237.5:
        return "South-West";
      case > 237.5 && <= 292.5:
        return "West";
      case > 292.5 && < 337.5:
        return "North-West";
      default:
        return "";
    }
  }

  WindData({required this.speed, required this.deg, required this.gust}) {
    direction = _getDirection(deg);
  }

  factory WindData.fromJson(Map<String, dynamic> json) {
    try {
      WindData windData = WindData(
        speed:double.parse(json['speed'].toStringAsFixed(2)),
        deg: double.parse(json['deg'].toStringAsFixed(2)),
        gust: (json['gust'] ?? " ").toString(),
      );
      return windData;
    } catch (e) {

      throw Exception("Error Parsing Wind Data");
    }
  }
}


