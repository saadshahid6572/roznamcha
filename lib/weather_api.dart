import 'package:dio/dio.dart';

import 'weather.dart';

/// The city whose weather the app shows, and where it is on the map.
const cityName = 'Lahore';
const cityLatitude = 31.558;
const cityLongitude = 74.3507;

/// Makes the Dio that talks to the weather service, Open-Meteo.
Dio createWeatherDio() {
  return Dio(
    BaseOptions(
      baseUrl: 'https://api.open-meteo.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
}

/// Asks the weather service for the current weather in the city.
Future<Weather> fetchCurrentWeather(Dio dio) async {
  try {
    final response = await dio.get<Map<String, dynamic>>(
      '/v1/forecast',
      queryParameters: {
        'latitude': cityLatitude,
        'longitude': cityLongitude,
        'current': 'temperature_2m',
      },
    );

    return Weather.fromJson(response.data!);
  } on DioException catch (error) {
    throw WeatherException(weatherErrorMessage(error));
  }
}

/// Says what went wrong with a request, in words for the user.
String weatherErrorMessage(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionError:
      return 'No internet connection.';

    case DioExceptionType.connectionTimeout:
    case DioExceptionType.receiveTimeout:
      return 'The weather service is too slow.';

    case DioExceptionType.badResponse:
      final statusCode = error.response?.statusCode ?? 500;
      return 'The weather service has a problem ($statusCode).';

    default:
      return 'Could not load the weather.';
  }
}
