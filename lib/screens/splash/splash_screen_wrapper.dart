import 'package:flutter/material.dart';
import '../splash/splash_screen.dart';
import '../../widgets/language_switcher.dart';

class SplashScreenWrapper extends StatelessWidget {
  final Function(Locale) onLocaleChanged;

  const SplashScreenWrapper({super.key, required this.onLocaleChanged});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const SplashScreen(),
        Positioned(
          top: 40,
          right: 16,
          child: LanguageSwitcher(
            currentLocale: Localizations.localeOf(context),
            onLocaleChanged: onLocaleChanged,
          ),
        ),
      ],
    );
  }
}
