import 'package:flutter/material.dart';

class WeatherAppIcon extends StatelessWidget {
  final double size;
  
  const WeatherAppIcon({
    super.key,
    this.size = 100,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFF87CEEB), Color(0xFF4682B4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Sun icon
          Icon(
            Icons.wb_sunny,
            size: size * 0.6,
            color: Colors.white,
          ),
          // Cloud overlay
          Positioned(
            bottom: size * 0.2,
            right: size * 0.1,
            child: Icon(
              Icons.cloud,
              size: size * 0.3,
              color: Colors.white.withOpacity(0.8),
            ),
          ),
          // Rain drops
          Positioned(
            bottom: size * 0.1,
            right: size * 0.05,
            child: Icon(
              Icons.grain,
              size: size * 0.15,
              color: Colors.blue.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}

