import 'package:dartz/dartz.dart';
import 'package:moodtravel/core/network/error/failure.dart';
import 'package:moodtravel/feature/weather/data/models/city.dart';
import 'package:moodtravel/feature/weather/data/models/weather_info.dart';
import 'package:moodtravel/feature/weather/domain/entities/city_entity.dart';
import 'package:moodtravel/feature/weather/domain/entities/weather_entity.dart';

abstract class Repositories {
  Future<Either<ServerFailure, List<City>>> fetchCities(CityName entity);
  Future<Either<ServerFailure, WeatherInfo>> fetchWeather(WeatherEntity entity);
}
