import 'package:flutter/material.dart';
import 'screens/weather_screen.dart'; // Import your screen file

void main() {
  runApp(const MyApp()); // This is the entrypoint function that runs the app
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      theme: ThemeData(
        primarySwatch: Colors.blue, // Optional: Define a default theme
      ),
      debugShowCheckedModeBanner: false, // Optional: Removes the "Debug" banner
      home: const WeatherScreen(), // Set your WeatherScreen as the home page
    );
  }
}