import 'package:dartz/dartz.dart';
import 'package:moodtravel/core/network/error/failure.dart';
import 'package:moodtravel/core/usecase/usecase.dart';
import 'package:moodtravel/feature/weather/data/models/city.dart';
import 'package:moodtravel/feature/weather/domain/entities/city_entity.dart';

import '../repositories/repositories.dart';

class FetchCitiesUseCase extends UseCase<List<City>, CityName> {
  final Repositories _repositoriesImp;
  FetchCitiesUseCase(this._repositoriesImp);
  @override
  Future<Either<ServerFailure, List<City>>> call(CityName params) async {
    // TODO: implement call
    print("dfd3443434");

    final result = await _repositoriesImp.fetchCities(params);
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
