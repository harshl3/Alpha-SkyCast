import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SearchService {
  static const String _recentSearchesKey = 'recent_searches';
  static const int _maxRecentSearches = 10;

  // Popular cities for suggestions
  static const List<String> popularCities = [
    'London',
    'New York',
    'Tokyo',
    'Paris',
    'Sydney',
    'Mumbai',
    'Dubai',
    'Singapore',
    'Bangkok',
    'Los Angeles',
    'Chicago',
    'Toronto',
    'Berlin',
    'Madrid',
    'Rome',
    'Amsterdam',
    'Barcelona',
    'Vienna',
    'Prague',
    'Istanbul',
    'Moscow',
    'Beijing',
    'Shanghai',
    'Hong Kong',
    'Seoul',
    'Melbourne',
    'Cairo',
    'Cape Town',
    'São Paulo',
    'Mexico City',
    'Buenos Aires',
    'Lima',
    'Bogotá',
    'Santiago',
    'Caracas',
    'Lagos',
    'Nairobi',
    'Casablanca',
    'Tunis',
    'Algiers',
  ];

  // Get recent searches
  static Future<List<String>> getRecentSearches() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? searchesJson = prefs.getString(_recentSearchesKey);
      
      if (searchesJson != null) {
        final List<dynamic> searches = json.decode(searchesJson);
        return searches.cast<String>();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  // Add a search to recent searches
  static Future<void> addRecentSearch(String cityName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> recentSearches = await getRecentSearches();
      
      // Remove if already exists
      recentSearches.remove(cityName);
      
      // Add to beginning
      recentSearches.insert(0, cityName);
      
      // Keep only max number of searches
      if (recentSearches.length > _maxRecentSearches) {
        recentSearches = recentSearches.take(_maxRecentSearches).toList();
      }
      
      await prefs.setString(_recentSearchesKey, json.encode(recentSearches));
    } catch (e) {
      // Silently fail
    }
  }

  // Clear recent searches
  static Future<void> clearRecentSearches() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_recentSearchesKey);
    } catch (e) {
      // Silently fail
    }
  }

  // Get search suggestions based on query
  static List<String> getSearchSuggestions(String query) {
    if (query.isEmpty) return [];
    
    final lowerQuery = query.toLowerCase();
    
    // Filter popular cities that match the query
    final matchingCities = popularCities
        .where((city) => city.toLowerCase().contains(lowerQuery))
        .take(5)
        .toList();
    
    return matchingCities;
  }

  // Get combined suggestions (recent + popular)
  static Future<List<String>> getCombinedSuggestions(String query) async {
    final recentSearches = await getRecentSearches();
    final searchSuggestions = getSearchSuggestions(query);
    
    // Combine and remove duplicates
    final combined = <String>[];
    
    // Add recent searches first
    for (final search in recentSearches) {
      if (query.isEmpty || search.toLowerCase().contains(query.toLowerCase())) {
        combined.add(search);
      }
    }
    
    // Add popular cities that aren't already in recent
    for (final suggestion in searchSuggestions) {
      if (!combined.contains(suggestion)) {
        combined.add(suggestion);
      }
    }
    
    return combined.take(8).toList(); // Limit to 8 suggestions
  }
}


