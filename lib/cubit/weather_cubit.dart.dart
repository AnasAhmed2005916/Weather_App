import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:project_iti/cubit/weather_state.dart.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit() : super(WeatherInitial());

  static const String apiKey = "8b0429eefce27c77eb4b515682978e5e"; 
  static const String baseUrl = "https://api.openweathermap.org/data/2.5/weather";

  Future<void> fetchWeather(String city) async {
    try {
      emit(WeatherLoading());
      final response = await http.get(Uri.parse("$baseUrl?q=$city&appid=$apiKey&units=metric"));
      if (response.statusCode == 200) {
        emit(WeatherLoaded(jsonDecode(response.body)));
      } else {
        emit(WeatherError("Failed to load weather"));
      }
    } catch (e) {
      emit(WeatherError(e.toString()));
    }
  }
}
