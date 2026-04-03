import 'package:dartz/dartz.dart';
import 'package:moodtravel/core/network/error/failure.dart';
import 'package:moodtravel/core/usecase/usecase.dart';
import 'package:moodtravel/feature/weather/data/models/weather_info.dart';
import 'package:moodtravel/feature/weather/domain/entities/weather_entity.dart';

import '../repositories/repositories.dart';

class WeatherUseCase extends UseCase<WeatherInfo, WeatherEntity> {
  final Repositories _repositoriesImp;
  WeatherUseCase(this._repositoriesImp);
  @override
  Future<Either<ServerFailure, WeatherInfo>> call(WeatherEntity params) async {
    // TODO: implement call
    print("dfd3443434");

    final result = await _repositoriesImp.fetchWeather(params);
    return result.fold(
          (l) {
        return Left(l);
      },
          (r) {
        return Right(r);
      },
    );
  }
}
