class WeatherInfo {
  final int? cloudPct;
  final int? temp;
  final int? feelsLike;
  final int? humidity;
  final int? minTemp;
  final int? maxTemp;
  final double? windSpeed;
  final int? windDegrees;
  final int? sunrise;
  final int? sunset;
  WeatherInfo(
      {this.cloudPct,
      this.feelsLike,
      this.humidity,
      this.maxTemp,
      this.minTemp,
      this.sunrise,
      this.sunset,
      this.temp,
      this.windDegrees,
      this.windSpeed});

  factory WeatherInfo.fromJson(Map<String, dynamic> json) {
    return WeatherInfo(
      cloudPct: json['cloud_pct'],
      temp: json['temp'],
      feelsLike: json['feels_like'],
      humidity: json['humidity'],
      minTemp: json['min_temp'],
      maxTemp: json['max_temp'],
      windSpeed: json['wind_speed'],
      windDegrees: json['wind_degrees'],
      sunrise: json['sunrise'],
      sunset: json['sunset'],
    );
  }
}
