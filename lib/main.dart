import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'localization/app_localizations.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/splash/splash_screen_wrapper.dart';

void main() {
  runApp(const DostimSmartMenuApp());
}

class DostimSmartMenuApp extends StatefulWidget {
  const DostimSmartMenuApp({super.key});

  @override
  State<DostimSmartMenuApp> createState() => _DostimSmartMenuAppState();
}

class _DostimSmartMenuAppState extends State<DostimSmartMenuApp> {
  Locale _locale = const Locale('en', '');

  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Menu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
      ),
      locale: _locale,
      supportedLocales: const [
        Locale('en', ''),
        Locale('uz', ''),
        Locale('ru', ''),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      localeResolutionCallback: (locale, supportedLocales) {
        if (locale != null) {
          for (var supportedLocale in supportedLocales) {
            if (supportedLocale.languageCode == locale.languageCode) {
              return supportedLocale;
            }
          }
        }
        return const Locale('en', '');
      },
      home: SplashScreenWrapper(
        onLocaleChanged: setLocale,
      ),
    );
  }
}
