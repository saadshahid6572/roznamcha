import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:roznamcha/weather.dart';

// This test file is yours: TODO 2 asks you to add one test to it. The first
// test is an example of the shape. It passes when TODO 1 is done.

void main() {
  test('Example: a cold morning in Murree', () {
    // 1. The JSON text, as the weather service sends it.
    const text = '''
{
  "current_units": {"temperature_2m": "°C"},
  "current": {"temperature_2m": -2.4}
}
''';
    // 2. From text to nested maps.
    final json = jsonDecode(text) as Map<String, dynamic>;
    // 3. From nested maps to an object.
    final weather = Weather.fromJson(json);
    // 4. Check the object: expect(what you got, what you should get).
    expect(weather.temperature, -2.4);
    expect(weather.unit, '°C');
  });

  // TODO 2: Add one test of your own under this comment, with the same four
  // parts. For its JSON text, get a real response: the handout tells you how
  // to open the weather service's address for your own city in a browser.
  // Copy the whole response into your test, and check that `fromJson` gives
  // the temperature and the unit that you can read in it.
}
