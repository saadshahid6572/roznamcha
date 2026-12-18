import 'package:material_ui/material_ui.dart';

import '../weather.dart';
import '../weather_api.dart';

/// The line under the greeting that shows the current temperature.
class WeatherLine extends StatefulWidget {
  const WeatherLine({super.key, required this.loadWeather});

  final WeatherLoader loadWeather;

  @override
  State<WeatherLine> createState() => _WeatherLineState();
}

class _WeatherLineState extends State<WeatherLine> {
  late Future<Weather> _weather;

  @override
  void initState() {
    super.initState();
    _weather = widget.loadWeather();
  }

  /// Loads the weather again.
  void _retry() {
    setState(() {
      _weather = widget.loadWeather();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: FutureBuilder<Weather>(
        future: _weather,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const WeatherLoadingRow();
          }

          if (snapshot.hasError) {
            return WeatherErrorRow(error: snapshot.error, onRetry: _retry);
          }

          return WeatherDataRow(weather: snapshot.data!);
        },
      ),
    );
  }
}

/// State 1: The weather is loading.
class WeatherLoadingRow extends StatelessWidget {
  const WeatherLoadingRow({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Row(
      children: [
        const SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            'Loading the weather...',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}

/// State 2: The weather has arrived.
class WeatherDataRow extends StatelessWidget {
  const WeatherDataRow({super.key, required this.weather});

  final Weather weather;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(Icons.thermostat, size: 20, color: colors.onSurfaceVariant),
        const SizedBox(width: 8),
        Text(
          '${weather.temperature.round()}${weather.unit} in $cityName',
          style: text.bodyLarge,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            'Weather data by Open-Meteo.com',
            textAlign: TextAlign.end,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.labelSmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}

/// State 3: Loading failed.
class WeatherErrorRow extends StatelessWidget {
  const WeatherErrorRow({
    super.key,
    required this.error,
    required this.onRetry,
  });

  final Object? error;
  final VoidCallback onRetry;

  String get _message {
    final error = this.error;

    if (error is WeatherException) {
      return error.message;
    }

    return 'Could not load the weather.';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(Icons.cloud_off, size: 20, color: colors.onSurfaceVariant),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            _message,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
        TextButton(onPressed: onRetry, child: const Text('Try again')),
      ],
    );
  }
}
