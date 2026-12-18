## Week 5

### Entry 1: two solutions, compared

- **The prompt (or a summary of it):** I asked AI to help me complete the Week 5 Roznamcha Flutter assignment and its TODO tasks.

- **What the AI produced:** AI provided code and explanations for displaying diary entries, opening entry details, adding new entries, searching, and sorting entries.

- **What was wrong or missing, and how I found it:** The suggested code needed to be checked against my project's existing files and requirements. I checked it by running the Flutter tests.

- **What I changed:** I added and adjusted the code in my project and completed the required TODO tasks.

- **One thing I learned:** I learned that AI-generated code should be checked and tested. I also learned how to use Flutter widgets, callbacks, search, sorting, and form validation.

## Week 6

### Entry 1: a model class from JSON, checked with a test

- **The prompt (or a summary of it):** I asked AI to help me implement the Weather model's `fromJson` method to read the current temperature and its unit from the Open-Meteo JSON response.

- **What the AI produced:** AI provided Dart code that reads the `current` and `current_units` maps and creates a Weather object using the temperature and unit values.

- **What was wrong or missing, and how I found it:** The starter code returned a temperature of 0 instead of reading the actual value from JSON. I checked the implementation by running `flutter test test/weather_test.dart`.

- **What I changed:** I replaced the placeholder code with the JSON parsing implementation and ran the weather model tests. All 4 tests passed.

- **One thing I learned:** I learned how to read nested JSON maps in Dart, convert a numeric value to a double, and use unit information from a JSON response.