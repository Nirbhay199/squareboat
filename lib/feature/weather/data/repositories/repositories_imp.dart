import 'package:dartz/dartz.dart';
import 'package:moodtravel/core/network/error/failure.dart';
import 'package:moodtravel/feature/weather/data/data_sources/data_source.dart';
import 'package:moodtravel/feature/weather/data/models/city.dart';
import 'package:moodtravel/feature/weather/data/models/weather_info.dart';
import 'package:moodtravel/feature/weather/domain/entities/city_entity.dart';
import 'package:moodtravel/feature/weather/domain/entities/weather_entity.dart';
import 'package:moodtravel/feature/weather/domain/repositories/repositories.dart';

class RepositoriesImp extends Repositories {
  final DataSource _dataSource;
  RepositoriesImp(this._dataSource);
  @override
  Future<Either<ServerFailure, List<City>>> fetchCities(CityName entity) async {
    // TODO: implement fetchweathers
    print("dfd3443434");
    final result = await _dataSource.fetchCities(entity);
    return result.fold(
      (l) {
        return Left(ServerFailure(
          extra: l.extra,
          statusCode: l.statusCode,
          errorMessage: l.errorMessage ?? '',
        ));
      },
      (r) {
        return Right(r);
      },
    );
  }

  @override
  Future<Either<ServerFailure, WeatherInfo>> fetchWeather(
      WeatherEntity entity) async {
    // TODO: implement fetchWeather
    final result = await _dataSource.fetchWeather(entity);
    return result.fold(
      (l) {
        return Left(ServerFailure(
          extra: l.extra,
          statusCode: l.statusCode,
          errorMessage: l.errorMessage ?? '',
        ));
      },
      (r) {
        return Right(r);
      },
    );
  }
}
