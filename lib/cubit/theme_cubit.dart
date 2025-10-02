import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_iti/cubit/theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeState(isDark: false, themeData: ThemeData.light()));
  void toggleTheme() {
    if (state.isDark) {
      emit(ThemeState(isDark: false, themeData: ThemeData.light()));
    } else {
      emit(ThemeState(isDark: true, themeData: ThemeData.dark()));
    }
  }
}
