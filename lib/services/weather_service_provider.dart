import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:wheather_b/models/weather_model.dart';
import 'package:wheather_b/models/forecast_model.dart';
import 'package:wheather_b/models/weather_state.dart';
import 'package:wheather_b/services/location_service.dart';
import 'package:wheather_b/services/search_service.dart';

// API Key - TODO: Move to environment variables
const String _apiKey = 'd2dcbf2b6c1692d391b4eea62252b8fe';

class WeatherService {
  static Future<Weather> fetchCurrentWeather(String cityName) async {
    if (cityName.trim().isEmpty) {
      throw Exception('Please enter a valid city name');
    }

    try {
      final url = Uri.parse(
          'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$_apiKey&units=metric');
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
      if (e.toString().contains('SocketException') ||
          e.toString().contains('HandshakeException')) {
        throw Exception('No internet connection. Please check your network and try again.');
      }
      rethrow;
    }
  }

  static Future<Weather> fetchWeatherByCoordinates(
      double latitude, double longitude) async {
    try {
      final url = Uri.parse(
          'https://api.openweathermap.org/data/2.5/weather?lat=$latitude&lon=$longitude&appid=$_apiKey&units=metric');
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
      if (e.toString().contains('SocketException') ||
          e.toString().contains('HandshakeException')) {
        throw Exception('No internet connection. Please check your network and try again.');
      }
      rethrow;
    }
  }

  static Future<WeatherForecast> fetchWeatherForecast(String cityName) async {
    if (cityName.trim().isEmpty) {
      throw Exception('Please enter a valid city name');
    }

    try {
      final url = Uri.parse(
          'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&appid=$_apiKey&units=metric&cnt=40'); // 40 = 5 days * 8 (3-hour intervals)
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherForecast.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('City not found. Please check the spelling and try again.');
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key. Please contact support.');
      } else if (response.statusCode == 429) {
        throw Exception('Too many requests. Please try again later.');
      } else {
        throw Exception('Failed to load forecast data. Status: ${response.statusCode}');
      }
    } catch (e) {
      if (e.toString().contains('SocketException') ||
          e.toString().contains('HandshakeException')) {
        throw Exception('No internet connection. Please check your network and try again.');
      }
      rethrow;
    }
  }

  static Future<WeatherForecast> fetchForecastByCoordinates(
      double latitude, double longitude) async {
    try {
      final url = Uri.parse(
          'https://api.openweathermap.org/data/2.5/forecast?lat=$latitude&lon=$longitude&appid=$_apiKey&units=metric&cnt=40');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherForecast.fromJson(data);
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key. Please contact support.');
      } else if (response.statusCode == 429) {
        throw Exception('Too many requests. Please try again later.');
      } else {
        throw Exception('Failed to load forecast data. Status: ${response.statusCode}');
      }
    } catch (e) {
      if (e.toString().contains('SocketException') ||
          e.toString().contains('HandshakeException')) {
        throw Exception('No internet connection. Please check your network and try again.');
      }
      rethrow;
    }
  }
}

// Weather State Notifier
class WeatherNotifier extends StateNotifier<WeatherState> {
  WeatherNotifier() : super(const WeatherState());

  Future<void> fetchWeatherByCity(String cityName) async {
    state = state.copyWith(status: WeatherStatus.loading, errorMessage: null);
    
    try {
      final weather = await WeatherService.fetchCurrentWeather(cityName);
      final forecast = await WeatherService.fetchWeatherForecast(cityName);
      
      // Add to recent searches
      await SearchService.addRecentSearch(cityName);
      
      state = state.copyWith(
        status: WeatherStatus.success,
        currentWeather: weather,
        forecast: forecast,
        currentCity: cityName,
        errorMessage: null,
      );
    } catch (e) {
      state = state.copyWith(
        status: WeatherStatus.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  Future<void> fetchWeatherByLocation() async {
    state = state.copyWith(status: WeatherStatus.loading, errorMessage: null);
    
    try {
      final cityName = await LocationService.getCurrentCityName();
      final weather = await WeatherService.fetchCurrentWeather(cityName);
      final forecast = await WeatherService.fetchWeatherForecast(cityName);
      
      // Add to recent searches
      await SearchService.addRecentSearch(cityName);
      
      state = state.copyWith(
        status: WeatherStatus.success,
        currentWeather: weather,
        forecast: forecast,
        currentCity: cityName,
        errorMessage: null,
      );
    } catch (e) {
      state = state.copyWith(
        status: WeatherStatus.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  void reset() {
    state = const WeatherState();
  }
}

// Providers
final weatherProvider = StateNotifierProvider<WeatherNotifier, WeatherState>((ref) {
  return WeatherNotifier();
});

final currentWeatherProvider = Provider<Weather?>((ref) {
  return ref.watch(weatherProvider).currentWeather;
});

final forecastProvider = Provider<WeatherForecast?>((ref) {
  return ref.watch(weatherProvider).forecast;
});

final isLoadingProvider = Provider<bool>((ref) {
  return ref.watch(weatherProvider).isLoading;
});

final errorMessageProvider = Provider<String?>((ref) {
  return ref.watch(weatherProvider).errorMessage;
});
