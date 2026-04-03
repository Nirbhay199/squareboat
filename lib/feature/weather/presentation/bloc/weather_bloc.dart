import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:meta/meta.dart';
import 'package:moodtravel/feature/weather/data/models/city.dart';
import 'package:moodtravel/feature/weather/data/models/weather_info.dart';
import 'package:moodtravel/feature/weather/domain/entities/city_entity.dart';
import 'package:moodtravel/feature/weather/domain/entities/weather_entity.dart';
import 'package:moodtravel/feature/weather/domain/use_cases/cities_usecase.dart';
import 'package:moodtravel/feature/weather/domain/use_cases/weather_usecase.dart';
import 'package:rxdart/rxdart.dart';
part 'weather_event.dart';
part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final FetchCitiesUseCase _fetchCitiesUseCase;
  final WeatherUseCase _weatherUseCase;
  WeatherBloc(this._fetchCitiesUseCase, this._weatherUseCase)
      : super(WeatherState(state: WState.initial)) {
    on<FetchCities>(
      _fetchCities,
      transformer: debounceTransformer(const Duration(milliseconds: 500)),
    );
    on<FetchWeathers>(_fetchWeather);
  }

  EventTransformer<Event> debounceTransformer<Event>(Duration duration) {
    return (events, mapper) {
      return events.debounceTime(duration).switchMap(mapper);
    };
  }

  FutureOr _fetchCities(FetchCities event, Emitter<WeatherState> emit) async {
    if(event.cityName.trim()==''){
      emit(state.copyWith(
          citiesList: [],  state: WState.loaded));
      return ;
    }
    emit(state.copyWith(state: WState.loading));
    final result =
        await _fetchCitiesUseCase.call(CityName(city: event.cityName));
    result.fold(
      (l) {
        Fluttertoast.showToast(msg: l.errorMessage);
        emit(state.copyWith(state: WState.error));
      },
      (r) {
        final newList = [...?state.citiesList, ...r];
        emit(state.copyWith(
            citiesList: newList, skip: newList.length, state: WState.loaded));
      },
    );
  }

  FutureOr _fetchWeather(
      FetchWeathers event, Emitter<WeatherState> emit) async {
    emit(state.copyWith(state: WState.loading));
    final result = await _weatherUseCase
        .call(WeatherEntity(long: event.long, lat: event.lat));
    result.fold(
      (l) {
        Fluttertoast.showToast(msg: l.errorMessage);
        emit(state.copyWith(state: WState.error));
      },
      (r) {
        emit(state.copyWith(state: WState.loaded, weatherInfo: r,));
      },
    );
  }
}
