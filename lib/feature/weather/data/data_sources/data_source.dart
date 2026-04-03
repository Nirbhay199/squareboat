import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:moodtravel/core/network/api_end_points.dart';
import 'package:moodtravel/core/network/error/error_handler.dart';
import 'package:moodtravel/core/network/error/exception.dart';
import 'package:moodtravel/feature/weather/data/models/city.dart';
import 'package:moodtravel/feature/weather/data/models/weather_info.dart';
import 'package:moodtravel/feature/weather/domain/entities/city_entity.dart';
import 'package:moodtravel/feature/weather/domain/entities/weather_entity.dart';

abstract class DataSource {
  FutureOr<Either<ServerException, List<City>>> fetchCities(CityName entity);
  FutureOr<Either<ServerException, WeatherInfo>> fetchWeather(
      WeatherEntity entity);
}

class DataSourceImp extends DataSource {
  late final Dio _dio;
  DataSourceImp(this._dio);

  @override
  FutureOr<Either<ServerException, List<City>>> fetchCities(
      CityName entity) async {
    // TODO: implement fetchweathers
    try {
      final result =
          await _dio.get(geoCodingUrl, queryParameters: entity.toJson());
      final List<City> _r = (result.data as List)
          .map(
            (e) => City.fromJson(e),
          )
          .toList();

      return Right(_r);
    } on DioException catch (e) {
      return Left(errorHandler(e));
    }
  }

  @override
  FutureOr<Either<ServerException, WeatherInfo>> fetchWeather(
      WeatherEntity entity) async {
    // TODO: implement fetchWeather
    try {
      final result =
          await _dio.get(weatherUrl, queryParameters: entity.toJson());
      final WeatherInfo _r = WeatherInfo.fromJson(result.data);
      return Right(_r);
    } on DioException catch (e) {
      return Left(errorHandler(e));
    }
  }
}
