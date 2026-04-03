import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moodtravel/core/helper/date_time.dart';
import 'package:moodtravel/feature/weather/presentation/bloc/weather_bloc.dart';

import '../widgets/weather_card.dart';

class WeatherInfoScreen extends StatefulWidget {
  final double lat;
  final double long;

  const WeatherInfoScreen({super.key, required this.lat, required this.long});

  @override
  State<WeatherInfoScreen> createState() => _WeatherInfoScreenState();
}

class _WeatherInfoScreenState extends State<WeatherInfoScreen> {
  @override
  void initState() {
    super.initState();
    context
        .read<WeatherBloc>()
        .add(FetchWeathers(lat: widget.lat, long: widget.long));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
        body: ColoredBox(
      color: Colors.blue,
      child: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          if (state.state == WState.loading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }

          final w = state.weatherInfo;
          return SafeArea(
            minimum: EdgeInsets.symmetric(horizontal: 30, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '${w?.temp ?? '--'}',
                            style: const TextStyle(
                              fontSize: 88,
                              fontWeight: FontWeight.w300,
                              color: Colors.white,
                              letterSpacing: -4,
                              height: 1,
                            ),
                          ),
                          const TextSpan(
                            text: '°C',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.w300,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Icon(
                          Icons.cloud,
                          size: 90,
                          color: Colors.white,
                        )),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Feels like ${w?.feelsLike ?? '--'}°C',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white60,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  'H: ${w?.maxTemp ?? '--'}°  L: ${w?.minTemp ?? '--'}°',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 30.0),
                  child: const Divider(color: Colors.white24),
                ),
                GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.85,
                  children: [
                    StatCard(
                      value: '${w?.humidity ?? '--'}%',
                      label: 'Humidity',
                    ),
                    StatCard(
                      value: '${w?.windSpeed?.toStringAsFixed(0) ?? '--'} km/h',
                      label: 'Wind',
                    ),
                    StatCard(
                      value: "${w?.windDegrees}",
                      label: 'Wind Degrees',
                    ),
                    StatCard(
                      value: '${w?.cloudPct ?? '--'}%',
                      label: 'Cloud',
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: Colors.white.withOpacity(0.15), width: 0.5),
                  ),
                  child: Row(
                    children: [
                      // Sunrise
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              'SUNRISE',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: Colors.white38,
                                    letterSpacing: 0.8,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              formatUnixTime(w?.sunrise),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ],
                        ),
                      ),

                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              'SUNSET',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: Colors.white38,
                                    letterSpacing: 0.8,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              formatUnixTime(w?.sunset),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: Colors.white.withOpacity(0.15), width: 0.5),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Cloud coverage',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: Colors.white60),
                          ),
                          Text(
                            '${w?.cloudPct ?? '--'}%',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: Colors.white60),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: (w?.cloudPct ?? 0) / 100,
                          minHeight: 4,
                          backgroundColor: Colors.white.withOpacity(0.15),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                              Colors.white70),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ));
  }
}
