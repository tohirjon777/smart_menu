import 'package:flutter/material.dart';

class LanguageSwitcher extends StatelessWidget {
  final Locale currentLocale;
  final Function(Locale) onLocaleChanged;

  const LanguageSwitcher({
    super.key,
    required this.currentLocale,
    required this.onLocaleChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.deepOrange,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: DropdownButton<Locale>(
        value: currentLocale,
        icon: const Icon(Icons.language, color: Colors.white),
        underline: const SizedBox(),
        dropdownColor: Colors.deepOrange,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        items: const [
          DropdownMenuItem(
            value: Locale('en', ''),
            child: Text('English'),
          ),
          DropdownMenuItem(
            value: Locale('uz', ''),
            child: Text('O‘zbek'),
          ),
          DropdownMenuItem(
            value: Locale('ru', ''),
            child: Text('Русский'),
          ),
        ],
        onChanged: (Locale? locale) {
          if (locale != null) {
            onLocaleChanged(locale);
          }
        },
      ),
    );
  }
}
