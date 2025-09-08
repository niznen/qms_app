// ==================== lib/providers/language_provider.dart ====================
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider with ChangeNotifier {
  Locale _currentLocale = const Locale('en', 'US');
  
  Locale get currentLocale => _currentLocale;
  bool get isArabic => _currentLocale.languageCode == 'ar';
  bool get isEnglish => _currentLocale.languageCode == 'en';
  
  LanguageProvider() {
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLanguage = prefs.getString('selected_language') ?? 'en';
    
    if (savedLanguage == 'ar') {
      _currentLocale = const Locale('ar', 'SA');
    } else {
      _currentLocale = const Locale('en', 'US');
    }
    
    notifyListeners();
  }

  Future<void> changeLanguage(String languageCode) async {
    if (languageCode == 'ar') {
      _currentLocale = const Locale('ar', 'SA');
    } else {
      _currentLocale = const Locale('en', 'US');
    }
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_language', languageCode);
    
    notifyListeners();
  }

  Future<void> toggleLanguage() async {
    final newLanguage = isArabic ? 'en' : 'ar';
    await changeLanguage(newLanguage);
  }
}