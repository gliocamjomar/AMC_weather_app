import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
  // TODO: Replace 'YOUR_API_KEY_HERE' with your real OpenWeatherMap API Key
  static const String _apiKey = 'a858172cd21aee71c64d063f85748f50';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    // We encode the cityName to handle spaces (e.g., "New York")
    final String url = '$_baseUrl?q=${Uri.encodeComponent(cityName)}&appid=$_apiKey&units=metric';

    try {
      final response = await http.get(Uri.parse(url));

      // DEBUG: Uncomment the lines below to see what the API is actually sending back
      // print('Status: ${response.statusCode}');
      // print('Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API Key. Please check your OpenWeatherMap key.');
      } else if (response.statusCode == 404) {
        throw Exception('City "$cityName" not found. Check the spelling.');
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      // This catches No Internet, Timeout, or DNS issues
      throw Exception('Network error: Please check your internet connection.');
    }
  }
}
