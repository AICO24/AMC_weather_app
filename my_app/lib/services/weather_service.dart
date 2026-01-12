import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';
import 'package:flutter/foundation.dart';

class_WeatherService {
  static const String apiKey = 'c39ecef778c12cee4dcff1d8f13283a3';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    try {

      String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

      if (kIsWeb) {
        url = 'https://corspoxy.io/?' + Uri.encodeComponent(url);
      }

      final http.Response response = await http.get(Uri.parse(url),
      headers: {'Content-type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data =jsonDecode(reponse.body);
        return Weather.fromJson(data);
      }
      else if (response.statusCode ==404) {
        throw Exception('City not found');
      }
    }
    catch (e){
      throw Exception('Failed to load weather data');
    }
  }
}