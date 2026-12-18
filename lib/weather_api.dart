import 'package:dio/dio.dart';

import 'weather.dart';

/// The city whose weather the app shows, and where it is on the map.
const cityName = 'Lahore';
const cityLatitude = 31.558;
const cityLongitude = 74.3507;

/// Makes the Dio that talks to the weather service, Open-Meteo.
///
/// A Dio is the object that sends requests. Its options hold what every
/// request shares: the first part of the address, and how long to wait
/// before giving up.
Dio createWeatherDio() {
  return Dio(
    BaseOptions(
      baseUrl: 'https://api.open-meteo.com',
      // At most 10 seconds to reach the server,
      connectTimeout: const Duration(seconds: 10),
      // and at most 10 seconds for its response to arrive.
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
}

/// Asks the weather service for the current weather in the city.
///
/// The function is `async`: it returns a Future at once, and the Future gets
/// its Weather, or an error, later, when the response has arrived.
Future<Weather> fetchCurrentWeather(Dio dio) async {
  // TODO 5: Send the request and wait for the response. Call
  // `dio.get<Map<String, dynamic>>(...)` with the path '/v1/forecast' and
  // `queryParameters`: a map with 'latitude' (cityLatitude), 'longitude'
  // (cityLongitude) and 'current' ('temperature_2m'). Put `await` in front
  // of the call, and keep the result in `response`. Dio has already decoded
  // the JSON: `response.data!` is the map. Return
  // `Weather.fromJson(response.data!)`. Replace the `throw` line below.
  //
  // TODO 7: A request can fail. Put the lines of TODO 5 inside
  // `try { ... }`, and add `on DioException catch (error) { ... }` after it.
  // In the catch block, throw a WeatherException whose message is
  // `weatherErrorMessage(error)`, so the app has words to show.
  throw const WeatherException('The weather is not connected yet.');
}

/// Says what went wrong with a request, in words for the user.
///
/// When a request fails, dio throws a DioException. Its `type` says which
/// kind of failure it was.
String weatherErrorMessage(DioException error) {
  // TODO 6: Return a sentence that fits `error.type`, with a `switch`:
  // `DioExceptionType.connectionError` gives 'No internet connection.';
  // `connectionTimeout` and `receiveTimeout` both give
  // 'The weather service is too slow.'; `badResponse` gives
  // 'The weather service has a problem (500).', with the real status code
  // from `error.response?.statusCode` in place of 500. Any other type gives
  // the sentence below: keep it as the `default`. Replace the `return` line
  // below.
  return 'Could not load the weather.';
}
