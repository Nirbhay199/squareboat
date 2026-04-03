class WeatherEntity {
  final double lat;
  final double long;
  WeatherEntity({required this.long, required this.lat});

  Map<String, dynamic> toJson() {
    final map = {"lat": lat, "lon": long};
    return map;
  }
}
