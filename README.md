# Roznamcha: week 6 starter (step 4)

This is Roznamcha, the course app of Mobile Application Development. You build it one step a week from week 3 to week 15, in this repo. This week is step 4: the home screen shows the current temperature, loaded from a weather service on the internet, with a loading state and an error state.

This project needs Flutter 3.50.0 or newer.

## Get this week's files

Choose one of the two paths. The handout explains both, step by step.

**Continue.** You already have a `roznamcha` repo, and its week 5 tests pass. Commit your work first. Then open a terminal in your repo's folder and run these commands, one at a time:

```bash
git remote add week6 https://github.com/hackingwithflutter/mad-06-roznamcha-weather.git
git fetch week6
git checkout week6/main -- .
git commit -m "Week 6: add the step 4 starter"
```

The template's version of every file replaces yours. Files that only you have, such as `screenshot.png` and your `AI_LOG.md`, stay.

**Restart.** You have no working `roznamcha` repo. Make a new `roznamcha` repo from this template, as the handout says.

## How to run

1. Connect your Android phone to your laptop with a USB cable. USB debugging must be on.
2. Open a terminal in this folder and run these two commands:

   ```bash
   flutter pub get
   flutter run
   ```

`flutter pub get` downloads one new package this week, `dio`, so your laptop needs the internet. The untouched starter goes from the welcome screen to the name form to the home screen. Under the greeting, a line says `No weather yet.`, with a `Try again` button that does nothing yet.

## Your tasks

Read `lib/weather.dart`, `lib/weather_api.dart`, `lib/widgets/weather_line.dart`, `lib/screens/home_screen.dart`, `lib/app_flow.dart` and `lib/main.dart` first, in that order; the comments explain the given code. Then do TODO 1 in `weather.dart`, TODO 2 in `test/my_weather_test.dart`, TODO 3 and 4 in `weather_line.dart`, and TODO 5, 6 and 7 in `weather_api.dart`. The handout explains each, and shows the design.

## Tests

Run the tests with this command:

```bash
flutter test
```

There are 77 tests in thirteen files. On the untouched starter, 58 pass and 19 fail. The 58 that pass check given code, the screens of weeks 3, 4 and 5 among it. The failing tests are expected. No test uses the internet. GitHub Actions runs the same tests on every push, so it shows a red cross until you finish. TODO 2 adds a test of your own, so when all seven TODOs are done, the last line says `+78: All tests passed!`, or a higher number if you wrote more tests.

## My screenshot

![The home screen with the temperature on my phone](screenshot.png)

Replace this picture with your own. Take a screenshot of the home screen on your phone while it shows the temperature, name it `screenshot.png`, and put it in the top folder of this repository, next to this README.

## AI log

You keep a log of how you used AI in the file `AI_LOG.md`, next to this README (AI Level 2). This template has no `AI_LOG.md`, so that it can't replace yours. On the continue path, your log from week 5 stays. The handout gives the heading to add for week 6, and the text of the whole file if you start a new one.

## Thanks

The weather comes from Open-Meteo (https://open-meteo.com/), which is free for apps like this one and needs no key. The app names it next to the temperature, as its licence asks.

## Next weeks

Keep this repo. Each handout tells you how to add that week's starter files to it, the same way.
