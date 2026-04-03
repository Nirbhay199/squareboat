import 'package:get_it/get_it.dart';
import 'package:moodtravel/feature/weather/data/data_sources/data_source.dart';
import 'package:moodtravel/feature/weather/data/repositories/repositories_imp.dart';
import 'package:moodtravel/feature/weather/domain/repositories/repositories.dart';
import 'package:moodtravel/feature/weather/domain/use_cases/cities_usecase.dart';
import 'package:moodtravel/feature/weather/domain/use_cases/weather_usecase.dart';

import '../core/network/dio.dart';

GetIt getIt = GetIt.instance;
void injections() {
  DioNetwork.init();
  getIt.registerSingleton<DataSource>(DataSourceImp(DioNetwork.dio));
  getIt.registerSingleton<Repositories>(RepositoriesImp(getIt<DataSource>()));
  getIt.registerFactory<FetchCitiesUseCase>(
    () => FetchCitiesUseCase(getIt<Repositories>()),
  );
  getIt.registerFactory<WeatherUseCase>(
    () => WeatherUseCase(getIt<Repositories>()),
  );
}
