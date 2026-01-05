import 'package:wheather_b/models/weather_model.dart';
import 'package:wheather_b/models/forecast_model.dart';

enum WeatherStatus {
  initial,
  loading,
  success,
  error,
}

class WeatherState {
  final WeatherStatus status;
  final Weather? currentWeather;
  final WeatherForecast? forecast;
  final String? errorMessage;
  final String? currentCity;

  const WeatherState({
    this.status = WeatherStatus.initial,
    this.currentWeather,
    this.forecast,
    this.errorMessage,
    this.currentCity,
  });

  WeatherState copyWith({
    WeatherStatus? status,
    Weather? currentWeather,
    WeatherForecast? forecast,
    String? errorMessage,
    String? currentCity,
  }) {
    return WeatherState(
      status: status ?? this.status,
      currentWeather: currentWeather ?? this.currentWeather,
      forecast: forecast ?? this.forecast,
      errorMessage: errorMessage ?? this.errorMessage,
      currentCity: currentCity ?? this.currentCity,
    );
  }

  bool get isLoading => status == WeatherStatus.loading;
  bool get isSuccess => status == WeatherStatus.success;
  bool get isError => status == WeatherStatus.error;
  bool get hasWeather => currentWeather != null;
  bool get hasForecast => forecast != null;
}
