import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // للنسخ
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_iti/cubit/unit_cubit.dart';
import 'package:project_iti/cubit/unit_state.dart';
import 'package:share_plus/share_plus.dart'; // للمشاركة

class DetailsPage extends StatelessWidget {
  final Map<String, dynamic> data;

  const DetailsPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    String weatherDetails = """
City: ${data['name']}
Temperature: ${data['main']['temp']} °C
Humidity: ${data['main']['humidity']} %
Wind Speed: ${data['wind']['speed']} m/s
Condition: ${data['weather'][0]['description']}
""";

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Weather Details",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.greenAccent,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "City: ${data['name']}",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              SizedBox(height: 12),

              // عرض الحرارة حسب الـ Cubit
              BlocBuilder<UnitCubit, UnitState>(
                builder: (context, State) {
                  double temp = data['main']['temp'].toDouble();

                  if (State.degree == 'f') {
                    temp = (temp * 9 / 5) + 32;
                  }

                  return Text(
                    "Temperature: ${temp.toStringAsFixed(1)} °${State.degree.toUpperCase()}",
                    style: TextStyle(fontSize: 22, color: Colors.orange),
                  );
                },
              ),

              SizedBox(height: 8),
              Text(
                "Humidity: ${data['main']['humidity']} %",
                style: TextStyle(fontSize: 20, color: Colors.teal),
              ),
              Text(
                "Wind Speed: ${data['wind']['speed']} m/s",
                style: TextStyle(fontSize: 20, color: Colors.purple),
              ),
              Text(
                "Condition: ${data['weather'][0]['description']}",
                style: TextStyle(fontSize: 20, color: Colors.green),
              ),
              SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // زر النسخ
                  Card(
                    color: Colors.lightBlue[50],
                    elevation: 12,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        Clipboard.setData(ClipboardData(text: weatherDetails));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Weather details copied!")),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 20),
                        child: Row(
                          children: [
                            Icon(Icons.copy, color: Colors.blueAccent),
                            SizedBox(width: 8),
                            Text(
                              "Copy",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),

                  // زر المشاركة
                  Card(
                    color: Colors.green[50],
                    elevation: 12,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        Share.share(weatherDetails);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 20),
                        child: Row(
                          children: [
                            Icon(Icons.share, color: Colors.green),
                            SizedBox(width: 8),
                            Text(
                              "Share",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
