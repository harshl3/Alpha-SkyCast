import 'package:flutter/material.dart';

class ColorSchemeService {
  // Default skyish color for main page
  static const LinearGradient defaultGradient = LinearGradient(
    colors: [Color(0xFF87CEEB), Color(0xFF4682B4)], // Sky Blue to Steel Blue
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Weather-specific gradients - Original vibrant colors
  static LinearGradient getWeatherGradient(String weatherDescription) {
    final description = weatherDescription.toLowerCase();
    
    if (description.contains('clear') || description.contains('sunny')) {
      return const LinearGradient(
        colors: [Color(0xFFf6d365), Color(0xFFfda085)], // Beautiful sunny gradient
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if (description.contains('rain') || description.contains('drizzle')) {
      return const LinearGradient(
        colors: [Color(0xFF4682B4), Color(0xFF2F4F4F)], // Steel Blue to Dark Slate Gray
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else if (description.contains('cloud') || description.contains('overcast')) {
      return const LinearGradient(
        colors: [Color(0xFF708090), Color(0xFF2F4F4F)], // Slate Gray to Dark Slate Gray
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else if (description.contains('snow')) {
      return const LinearGradient(
        colors: [Color(0xFFF0F8FF), Color(0xFFB0C4DE)], // Alice Blue to Light Steel Blue
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else if (description.contains('thunderstorm')) {
      return const LinearGradient(
        colors: [Color(0xFF2F4F4F), Color(0xFF000000)], // Dark Slate Gray to Black
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else if (description.contains('mist') || description.contains('fog')) {
      return const LinearGradient(
        colors: [Color(0xFF1e90ff), Color(0xFF99badd)], // Beautiful mist gradient - rgb(30,144,255) to rgba(153,186,221,1)
        begin: Alignment(-0.5, -0.8), // 159deg equivalent
        end: Alignment(0.5, 0.8),
      );
    } else if (description.contains('haze')) {
      return const LinearGradient(
        colors: [Color(0xFFF5F5DC), Color(0xFFD2B48C)], // Beige to Tan
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else {
      // Default skyish gradient (kept as requested)
      return defaultGradient;
    }
  }

  // Get weather-specific accent colors
  static Color getWeatherAccentColor(String weatherDescription) {
    final description = weatherDescription.toLowerCase();
    
    if (description.contains('clear') || description.contains('sunny')) {
      return const Color(0xFFFF8C00); // Dark Orange
    } else if (description.contains('rain') || description.contains('drizzle')) {
      return const Color(0xFF4682B4); // Steel Blue
    } else if (description.contains('cloud') || description.contains('overcast')) {
      return const Color(0xFF708090); // Slate Gray
    } else if (description.contains('snow')) {
      return const Color(0xFFB0C4DE); // Light Steel Blue
    } else if (description.contains('thunderstorm')) {
      return const Color(0xFF2F4F4F); // Dark Slate Gray
    } else if (description.contains('mist') || description.contains('fog')) {
      return const Color(0xFFA9A9A9); // Dark Gray
    } else if (description.contains('haze')) {
      return const Color(0xFFD2B48C); // Tan
    } else {
      return const Color(0xFF4682B4); // Steel Blue (default)
    }
  }

  // Get weather-specific text colors
  static Color getWeatherTextColor(String weatherDescription) {
    final description = weatherDescription.toLowerCase();
    
    if (description.contains('snow')) {
      return const Color(0xFF2F4F4F); // Dark Slate Gray for contrast
    } else if (description.contains('thunderstorm')) {
      return const Color(0xFFFFFFFF); // White for dark background
    } else {
      return const Color(0xFFFFFFFF); // White for most weather conditions
    }
  }

  // Get weather-specific card colors - Original vibrant colors
  static Color getWeatherCardColor(String weatherDescription) {
    final description = weatherDescription.toLowerCase();
    
    if (description.contains('clear') || description.contains('sunny')) {
      return const Color(0x40f6d365); // Beautiful sunny color with opacity
    } else if (description.contains('rain') || description.contains('drizzle')) {
      return const Color(0x404682B4); // Steel Blue with opacity
    } else if (description.contains('cloud') || description.contains('overcast')) {
      return const Color(0x40708090); // Slate Gray with opacity
    } else if (description.contains('snow')) {
      return const Color(0x40F0F8FF); // Alice Blue with opacity
    } else if (description.contains('thunderstorm')) {
      return const Color(0x402F4F4F); // Dark Slate Gray with opacity
    } else if (description.contains('mist') || description.contains('fog')) {
      return const Color(0x401e90ff); // Beautiful mist color with opacity - rgb(30,144,255)
    } else if (description.contains('haze')) {
      return const Color(0x40F5F5DC); // Beige with opacity
    } else {
      return const Color(0x40FFFFFF); // White with opacity (default)
    }
  }

  // Get weather-specific icon colors
  static Color getWeatherIconColor(String weatherDescription) {
    final description = weatherDescription.toLowerCase();
    
    if (description.contains('clear') || description.contains('sunny')) {
      return const Color(0xFFFF8C00); // Dark Orange
    } else if (description.contains('rain') || description.contains('drizzle')) {
      return const Color(0xFF4682B4); // Steel Blue
    } else if (description.contains('cloud') || description.contains('overcast')) {
      return const Color(0xFF708090); // Slate Gray
    } else if (description.contains('snow')) {
      return const Color(0xFFB0C4DE); // Light Steel Blue
    } else if (description.contains('thunderstorm')) {
      return const Color(0xFFFFD700); // Gold
    } else if (description.contains('mist') || description.contains('fog')) {
      return const Color(0xFFA9A9A9); // Dark Gray
    } else if (description.contains('haze')) {
      return const Color(0xFFD2B48C); // Tan
    } else {
      return const Color(0xFFFFFFFF); // White (default)
    }
  }

  // Get professional shadow color
  static Color getShadowColor(String weatherDescription) {
    final description = weatherDescription.toLowerCase();
    
    if (description.contains('thunderstorm')) {
      return const Color(0x80000000); // Black with opacity
    } else if (description.contains('snow')) {
      return const Color(0x402F4F4F); // Dark Slate Gray with opacity
    } else {
      return const Color(0x40000000); // Black with opacity (default)
    }
  }
}
