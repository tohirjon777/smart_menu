import 'package:flutter/material.dart';
import '../../config/app_constants.dart';
import '../../config/app_colors.dart';
import '../home/home_screen.dart';
import '../../localization/app_localizations.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: AppConstants.splashDelay), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // App nameni ko‘p tillilikka moslash
    final appName = AppLocalizations.of(context).translate("app_name");

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Text(
          appName,
          style: const TextStyle(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
