import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_iti/cubit/weather_cubit.dart.dart';
import 'package:project_iti/cubit/weather_state.dart.dart';
import 'package:project_iti/screens/AboutUs.dart';
import 'package:project_iti/screens/details_page.dart';
import 'package:project_iti/screens/settings_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final TextEditingController cityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Weather App",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingsPage()),
              );
            },
          ),
          IconButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => AboutUs()));
              },
              icon: Icon(
                Icons.help_outline,
              )),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: cityController,
              decoration: InputDecoration(
                hintText: "Enter city name",
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () {
                    context.read<WeatherCubit>().fetchWeather(
                          cityController.text,
                        );
                  },
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<WeatherCubit, WeatherState>(
                builder: (context, state) {
                  if (state is WeatherLoading) {
                    return Center(child: CircularProgressIndicator());
                  } else if (state is WeatherLoaded) {
                    final data = state.weatherData;
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "${data['name']}",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "${data['main']['temp']} °C",
                          style: TextStyle(fontSize: 24),
                        ),
                        Text("${data['weather'][0]['description']}"),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailsPage(data: data),
                              ),
                            );
                          },
                          child: Text("See Details"),
                        ),
                      ],
                    );
                  } else if (state is WeatherError) {
                    return Center(child: Text(state.message));
                  }
                  return Center(child: Text("Search for a city"));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
