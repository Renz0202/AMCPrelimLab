import 'package:flutter/material.dart';

class LanguageProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  List<Locale> get supportedLocales => const [
        Locale('en'),
        Locale('es'),
        Locale('fr'),
        Locale('de'),
        Locale('tl'),
        Locale('zh'),
        Locale('ja'),
        Locale('ko'),
      ];

  void setLocale(Locale locale) {
    _locale = locale;
    notifyListeners();
  }
}
