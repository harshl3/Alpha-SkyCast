import 'package:flutter/material.dart';
import 'package:wheather_b/models/forecast_model.dart';
import 'package:wheather_b/services/color_scheme_service.dart';
import 'package:wheather_b/widgets/forecast_card.dart';

class ForecastList extends StatelessWidget {
  final WeatherForecast forecast;

  const ForecastList({
    super.key,
    required this.forecast,
  });

  @override
  Widget build(BuildContext context) {
    if (forecast.list.isEmpty) {
      return const SizedBox.shrink();
    }

    // Take today's 8 hourly forecasts
    final dailyForecasts = forecast.list.take(8).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            'Today\'s Detailed Forecast',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white.withOpacity(0.9),
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.3),
                  offset: const Offset(0, 1),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 15),
        Container(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: dailyForecasts.length,
            itemBuilder: (context, index) {
              final forecastItem = dailyForecasts[index];
              return Padding(
                padding: EdgeInsets.only(
                  right: index < dailyForecasts.length - 1 ? 12.0 : 0,
                ),
                child: ForecastCard(forecastItem: forecastItem),
              );
            },
          ),
        ),
      ],
    );
  }
}
