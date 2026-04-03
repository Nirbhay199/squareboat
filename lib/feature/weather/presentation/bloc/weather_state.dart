part of 'weather_bloc.dart';

enum WState {
  initial,
  loading,
  loaded,
  error,
  failed,
}

final class WeatherState extends Equatable {
  final WState state;
  final List<City>? citiesList;
  final WeatherInfo? weatherInfo;
  @override
  List<Object?> get props => [state, citiesList];

  const WeatherState({this.citiesList, this.weatherInfo, required this.state});

  WeatherState copyWith(
      {WState? state,
      WeatherInfo? weatherInfo,
      List<City>? citiesList,
      int? skip,
      int? maxData}) {
    return WeatherState(
      state: state ?? this.state,
      citiesList: citiesList ?? this.citiesList,
      weatherInfo: weatherInfo ?? this.weatherInfo,
    );
  }
}
