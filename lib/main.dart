import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:moodtravel/di/injections.dart';
import 'package:moodtravel/feature/weather/presentation/pages/weather_dashboard.dart';

import 'app/theme/app_theme.dart';
import 'feature/weather/presentation/bloc/weather_bloc.dart';

void main() async{
  await dotenv.load(fileName: ".env");
  injections();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherBloc(getIt(),getIt()),
      child: MaterialApp(
        theme: theme,
        home: WeatherDashboard(),
      ),
    );
  }
}
