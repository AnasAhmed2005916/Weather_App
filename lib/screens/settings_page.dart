import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_iti/cubit/unit_cubit.dart';
import 'package:project_iti/cubit/unit_state.dart';
import '../cubit/theme_cubit.dart';
import '../cubit/theme_state.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      body: Center(
        child: Column(
          children: [
            BlocBuilder<ThemeCubit, ThemeState>(
              builder: (context, state) {
                return SwitchListTile(
                  title: Text("Dark Mode"),
                  value: state.isDark, // نجيب قيمة المود من الـ state
                  onChanged: (value) {
                    context.read<ThemeCubit>().toggleTheme();
                  },
                );
              },
            ),
            BlocBuilder<UnitCubit, UnitState>(
              builder: (context, state) {
                return SwitchListTile(
                  title: Text('Show Celsius'),
                    value: state.degree == 'c' ,
                    onChanged: (value) {
                      context.read<UnitCubit>().toggleState();
                    });
              },
            )
          ],
        ),
      ),
    );
  }
}
