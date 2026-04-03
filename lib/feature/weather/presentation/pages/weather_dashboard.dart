import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moodtravel/core/extension/capital.dart';
import 'package:moodtravel/feature/weather/presentation/bloc/weather_bloc.dart';
import 'package:moodtravel/feature/weather/presentation/pages/wether_info_details.dart';

class WeatherDashboard extends StatelessWidget {
  const WeatherDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            "Weather Screen",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(hintText: "Enter City Name"),
                onChanged: (value) {
                  context.read<WeatherBloc>().add(FetchCities(value));
                },
              ),
              Expanded(
                child: BlocBuilder<WeatherBloc, WeatherState>(
                  builder: (context, state) {
                    if (state.state == WState.loading) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    if (state.state == WState.error) {
                      return Center(
                        child: Text("Error"),
                      );
                    }
                    if (state.state == WState.loaded &&
                        state.citiesList?.length == 0) {
                      return Center(
                        child: Text("No Data Present"),
                      );
                    }
                    return ListView.builder(
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(top: 15),
                      itemCount: state.citiesList?.length ?? 0,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      WeatherInfoScreen(lat: state.citiesList?[index].latitude??0, long: state.citiesList?[index].longitude??0),
                                ));
                          },
                          child: SizedBox(
                            key: ValueKey(state.citiesList?[index].name),
                            height: 90,
                            width: 300,
                            child: Card(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 30.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "${state.citiesList?[index].name}"
                                          .toCapitalize(),
                                      style: TextStyle(fontSize: 18),
                                    ),
                                    Text(
                                      "${state.citiesList?[index].country}"
                                          .toCapitalize(),
                                      style: TextStyle(fontSize: 18),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              )
            ],
          ),
        ));
  }
}
