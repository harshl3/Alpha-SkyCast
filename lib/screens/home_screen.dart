import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wheather_b/services/weather_service_provider.dart';
import 'package:wheather_b/services/color_scheme_service.dart';
import 'package:wheather_b/services/search_service.dart';
import 'package:wheather_b/widgets/weather_card.dart';
import 'package:wheather_b/widgets/forecast_list.dart';
import 'package:wheather_b/widgets/search_suggestions.dart';
import 'package:wheather_b/screens/demo_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with TickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  bool _showSuggestions = false;
  String _currentQuery = '';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
    
    // Listen to text changes
    _controller.addListener(() {
      setState(() {
        _currentQuery = _controller.text;
        _showSuggestions = _controller.text.isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _getWeather() async {
    if (_controller.text.trim().isEmpty) {
      _showSnackBar('Please enter a city name', isError: true);
      return;
    }

    setState(() {
      _showSuggestions = false;
    });

    await ref.read(weatherProvider.notifier).fetchWeatherByCity(_controller.text.trim());
  }

  void _onSuggestionTap(String cityName) {
    _controller.text = cityName;
    setState(() {
      _showSuggestions = false;
    });
    _getWeather();
  }

  void _onClearRecent() async {
    await SearchService.clearRecentSearches();
    setState(() {});
  }

  void _getCurrentLocationWeather() async {
    await ref.read(weatherProvider.notifier).fetchWeatherByLocation();
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red.withOpacity(0.8) : Colors.green.withOpacity(0.8),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final weatherState = ref.watch(weatherProvider);
    final currentWeather = weatherState.currentWeather;
    final forecast = weatherState.forecast;

    // Listen to error messages
    ref.listen<String?>(errorMessageProvider, (previous, next) {
      if (next != null) {
        _showSnackBar(next, isError: true);
        ref.read(weatherProvider.notifier).clearError();
      }
    });

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: currentWeather != null 
              ? ColorSchemeService.getWeatherGradient(currentWeather.description)
              : ColorSchemeService.defaultGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    
                    // App Title with animation
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            "Alpha SkyCast 🌦️",
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.3),
                                  offset: const Offset(0, 2),
                                  blurRadius: 4,
                                ),
                                Shadow(
                                  color: Colors.blue.withOpacity(0.5),
                                  offset: const Offset(0, 0),
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const DemoScreen(),
                              ),
                            );
                          },
                          icon: Icon(
                            Icons.info_outline,
                            color: Colors.white.withOpacity(0.8),
                            size: 28,
                          ),
                          tooltip: 'View Features Demo',
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),

                    // Search Section
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _controller,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                              decoration: InputDecoration(
                                hintText: "Enter City Name",
                                hintStyle: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                  fontSize: 16,
                                ),
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: Colors.white.withOpacity(0.8),
                                  size: 24,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(vertical: 15),
                              ),
                              onSubmitted: (_) => _getWeather(),
                            ),
                          ),
                          IconButton(
                            onPressed: weatherState.isLoading ? null : _getCurrentLocationWeather,
                            icon: Icon(
                              Icons.my_location,
                              color: Colors.white.withOpacity(0.8),
                              size: 24,
                            ),
                            tooltip: 'Get Current Location',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Get Weather Button
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      child: ElevatedButton(
                        onPressed: weatherState.isLoading ? null : _getWeather,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.blue.shade700,
                          elevation: 8,
                          shadowColor: Colors.black.withOpacity(0.3),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 15,
                          ),
                        ),
                        child: weatherState.isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                                ),
                              )
                            : const Text(
                                'Get Weather',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Search Suggestions
                    if (_showSuggestions)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        child: SearchSuggestions(
                          query: _currentQuery,
                          onSuggestionTap: _onSuggestionTap,
                          onClearRecent: _onClearRecent,
                        ),
                      ),

                    const SizedBox(height: 20),

                    // Current Weather Card
                    if (currentWeather != null)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                        child: WeatherCard(weather: currentWeather),
                      ),

                    // Today's Detailed Forecast Section
                    if (forecast != null)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                        child: ForecastList(forecast: forecast),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

}