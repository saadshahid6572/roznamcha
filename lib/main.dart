import 'package:material_ui/material_ui.dart';

import 'app_flow.dart';
import 'weather.dart';
import 'weather_api.dart';

void main() {
  // One Dio for the whole app. It knows the weather service's address and
  // how long to wait for a response.
  final dio = createWeatherDio();
  // The app gets a function that loads the weather. This one asks the
  // internet; the tests pass one that doesn't.
  runApp(RoznamchaApp(loadWeather: () => fetchCurrentWeather(dio)));
}

/// The root widget. `MaterialApp` gives every screen below it the theme.
class RoznamchaApp extends StatelessWidget {
  const RoznamchaApp({super.key, required this.loadWeather});

  /// The function that loads the weather. It goes down to the home screen
  /// through the constructors: data down, as in week 4.
  final WeatherLoader loadWeather;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Roznamcha',
      // The design's seed colour. Every colour in the app is made from it.
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
      ),
      // AppFlow shows the welcome screen until it knows the user's name, then
      // the home screen.
      home: AppFlow(loadWeather: loadWeather),
    );
  }
}
