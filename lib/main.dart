import 'package:material_ui/material_ui.dart';

import 'screens/welcome_screen.dart';

void main() {
  runApp(const RoznamchaApp());
}

/// The root widget. `MaterialApp` gives every screen below it the theme.
class RoznamchaApp extends StatelessWidget {
  const RoznamchaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Roznamcha',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
      ),
      home: const WelcomeScreen(),
    );
  }
}
