import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_iti/cubit/theme_state.dart';
import 'package:project_iti/cubit/unit_cubit.dart';
import 'package:project_iti/cubit/weather_cubit.dart.dart';
import 'cubit/theme_cubit.dart';
import 'screens/splash_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => WeatherCubit()),
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => UnitCubit()),
      ],
      child: BlocBuilder<ThemeCubit , ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: state.themeData,
            home: const SplashPage(),
          );
        },
      ),
    );
  }
}
