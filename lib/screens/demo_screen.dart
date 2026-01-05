import 'package:flutter/material.dart';
import 'package:wheather_b/services/color_scheme_service.dart';

class DemoScreen extends StatelessWidget {
  const DemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF87CEEB), Color(0xFF4682B4)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header with back button
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Alpha SkyCast Guide 🌈',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black26,
                              offset: Offset(0, 2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 48), // Balance the back button
                  ],
                ),
              ),
              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Here\'s when and where you\'ll see each color scheme:',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 30),
                      
                      // Weather Color Schemes
                      _buildWeatherDemo('☀️ Sunny/Clear Weather', 'clear sky', 'Beautiful Golden Gradient'),
                      _buildWeatherDemo('🌧️ Rain/Drizzle Weather', 'rain', 'Steel Blue to Dark Slate Gray'),
                      _buildWeatherDemo('☁️ Cloudy/Overcast Weather', 'clouds', 'Slate Gray to Dark Slate Gray'),
                      _buildWeatherDemo('❄️ Snow Weather', 'snow', 'Alice Blue to Light Steel Blue'),
                      _buildWeatherDemo('⛈️ Thunderstorm Weather', 'thunderstorm', 'Dark Slate Gray to Black'),
                      _buildWeatherDemo('🌫️ Mist/Fog Weather', 'mist', 'Beautiful Blue Mist Gradient'),
                      _buildWeatherDemo('🌫️ Haze Weather', 'haze', 'Beige to Tan'),
                      _buildWeatherDemo('🌤️ Default/No Weather', 'default', 'Sky Blue to Steel Blue'),
                      
                      const SizedBox(height: 30),
                      
                      // Features Demo
                      _buildFeatureDemo(
                        '🔍 Search Suggestions',
                        'Type in the search box to see:\n• Recent searches (your last 10 cities)\n• Popular cities (40+ major cities)\n• Real-time filtering as you type',
                      ),
                      _buildFeatureDemo(
                        '📍 Current Location',
                        'Tap the location icon to:\n• Get your current city automatically\n• Save to recent searches\n• No need to type city name',
                      ),
                      _buildFeatureDemo(
                        '🌤️ Today\'s Detailed Forecast',
                        'After searching, you\'ll see:\n• Today\'s 8 hourly forecasts (horizontal scroll)\n• Weather icons, temperatures, humidity, wind\n• Detailed weather conditions for each hour',
                      ),
                      _buildFeatureDemo(
                        '🎨 Dynamic Colors',
                        'The entire app adapts:\n• Background gradient changes with weather\n• Card colors match weather conditions\n• Text colors adjust for readability\n• Icons and shadows adapt to theme',
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // How to Test
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.white.withOpacity(0.3)),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '🧪 How to Test All Features:',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              '1. Search for different cities:\n   • "London" (often cloudy)\n   • "Dubai" (often sunny)\n   • "Moscow" (often snowy)\n   • "Tokyo" (various weather)',
                              style: TextStyle(color: Colors.white70, height: 1.5),
                            ),
                            SizedBox(height: 10),
                            Text(
                              '2. Use current location:\n   • Tap location icon\n   • Grant permissions\n   • See your local weather',
                              style: TextStyle(color: Colors.white70, height: 1.5),
                            ),
                            SizedBox(height: 10),
                            Text(
                              '3. Try search suggestions:\n   • Start typing any city name\n   • See recent + popular suggestions\n   • Tap to select instantly',
                              style: TextStyle(color: Colors.white70, height: 1.5),
                            ),
                            SizedBox(height: 10),
                            Text(
                              '4. Explore 5-day forecast:\n   • Scroll horizontally for daily cards\n   • See detailed forecast (2-3 items)\n   • View all weather data',
                              style: TextStyle(color: Colors.white70, height: 1.5),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherDemo(String title, String weatherType, String colors) {
    final gradient = ColorSchemeService.getWeatherGradient(weatherType);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: ColorSchemeService.getWeatherCardColor(weatherType),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: ColorSchemeService.getShadowColor(weatherType),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: ColorSchemeService.getWeatherTextColor(weatherType),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Colors: $colors',
            style: TextStyle(
              fontSize: 14,
              color: ColorSchemeService.getWeatherTextColor(weatherType).withOpacity(0.8),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            height: 40,
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                'This gradient appears when weather contains "$weatherType"',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureDemo(String title, String description) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white70,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}