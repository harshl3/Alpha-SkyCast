class ForecastWeather {
  final String main;
  final String description;
  final String icon;

  const ForecastWeather({
    required this.main,
    required this.description,
    required this.icon,
  });

  factory ForecastWeather.fromJson(Map<String, dynamic> json) {
    return ForecastWeather(
      main: json['main'] ?? '',
      description: json['description'] ?? '',
      icon: json['icon'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'main': main,
      'description': description,
      'icon': icon,
    };
  }
}

class ForecastMain {
  final double temp;
  final double tempMin;
  final double tempMax;
  final int humidity;
  final double pressure;

  const ForecastMain({
    required this.temp,
    required this.tempMin,
    required this.tempMax,
    required this.humidity,
    required this.pressure,
  });

  factory ForecastMain.fromJson(Map<String, dynamic> json) {
    return ForecastMain(
      temp: (json['temp'] ?? 0.0).toDouble(),
      tempMin: (json['temp_min'] ?? 0.0).toDouble(),
      tempMax: (json['temp_max'] ?? 0.0).toDouble(),
      humidity: json['humidity'] ?? 0,
      pressure: (json['pressure'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'temp': temp,
      'temp_min': tempMin,
      'temp_max': tempMax,
      'humidity': humidity,
      'pressure': pressure,
    };
  }
}

class ForecastWind {
  final double speed;
  final int deg;

  const ForecastWind({
    required this.speed,
    required this.deg,
  });

  factory ForecastWind.fromJson(Map<String, dynamic> json) {
    return ForecastWind(
      speed: (json['speed'] ?? 0.0).toDouble(),
      deg: json['deg'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'speed': speed,
      'deg': deg,
    };
  }
}

class ForecastItem {
  final int dt;
  final ForecastMain main;
  final List<ForecastWeather> weather;
  final ForecastWind wind;
  final int visibility;
  final double pop; // probability of precipitation

  const ForecastItem({
    required this.dt,
    required this.main,
    required this.weather,
    required this.wind,
    required this.visibility,
    required this.pop,
  });

  factory ForecastItem.fromJson(Map<String, dynamic> json) {
    return ForecastItem(
      dt: json['dt'] ?? 0,
      main: ForecastMain.fromJson(json['main'] ?? {}),
      weather: (json['weather'] as List<dynamic>?)
              ?.map((e) => ForecastWeather.fromJson(e))
              .toList() ??
          [],
      wind: ForecastWind.fromJson(json['wind'] ?? {}),
      visibility: json['visibility'] ?? 0,
      pop: (json['pop'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dt': dt,
      'main': main.toJson(),
      'weather': weather.map((e) => e.toJson()).toList(),
      'wind': wind.toJson(),
      'visibility': visibility,
      'pop': pop,
    };
  }
}

class WeatherForecast {
  final String cod;
  final int message;
  final int cnt;
  final List<ForecastItem> list;
  final Map<String, dynamic> city;

  const WeatherForecast({
    required this.cod,
    required this.message,
    required this.cnt,
    required this.list,
    required this.city,
  });

  factory WeatherForecast.fromJson(Map<String, dynamic> json) {
    return WeatherForecast(
      cod: json['cod'] ?? '',
      message: json['message'] ?? 0,
      cnt: json['cnt'] ?? 0,
      list: (json['list'] as List<dynamic>?)
              ?.map((e) => ForecastItem.fromJson(e))
              .toList() ??
          [],
      city: json['city'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cod': cod,
      'message': message,
      'cnt': cnt,
      'list': list.map((e) => e.toJson()).toList(),
      'city': city,
    };
  }
}
