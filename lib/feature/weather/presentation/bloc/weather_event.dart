part of 'weather_bloc.dart';

@immutable
sealed class WeatherEvent {}

final class FetchCities extends WeatherEvent {
  final String cityName;
  FetchCities(this.cityName);
}

final class FetchWeathers extends WeatherEvent {
  final double lat;
  final double long;
  FetchWeathers({required this.lat, required this.long});
}
