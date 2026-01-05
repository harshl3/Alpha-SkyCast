import 'package:wheather_b/models/weather_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';


//All impoted API data comes here
//an API call is made from here

class WeatherServices{
  // TODO: Move to environment variables or secure storage
  final String apiKey = 'd2dcbf2b6c1692d391b4eea62252b8fe';

  Future<Weather> fetchWeather(String cityName) async {
    if (cityName.trim().isEmpty) {
      throw Exception('Please enter a valid city name');
    }

    try {
      final url = Uri.parse('https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('City not found. Please check the spelling and try again.');
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key. Please contact support.');
      } else if (response.statusCode == 429) {
        throw Exception('Too many requests. Please try again later.');
      } else {
        throw Exception('Failed to load weather data. Status: ${response.statusCode}');
      }
    } catch (e) {
      if (e.toString().contains('SocketException') || e.toString().contains('HandshakeException')) {
        throw Exception('No internet connection. Please check your network and try again.');
      }
      rethrow;
    }
  }

  Future<Weather> fetchWeatherByCoordinates(double latitude, double longitude) async {
    try {
      final url = Uri.parse('https://api.openweathermap.org/data/2.5/weather?lat=$latitude&lon=$longitude&appid=$apiKey&units=metric');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key. Please contact support.');
      } else if (response.statusCode == 429) {
        throw Exception('Too many requests. Please try again later.');
      } else {
        throw Exception('Failed to load weather data. Status: ${response.statusCode}');
      }
    } catch (e) {
      if (e.toString().contains('SocketException') || e.toString().contains('HandshakeException')) {
        throw Exception('No internet connection. Please check your network and try again.');
      }
      rethrow;
    }
  }
}