import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  static const String _storageKey = 'app-language';

  String? _language;

  // Defaults to english if not yet loaded
  String get language => _language ?? 'english';

  bool get isRTL => language == 'urdu';

  bool get isLoaded => _language != null;

  LanguageProvider() {
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    // Use 'english' as the default if nothing is saved
    _language = prefs.getString(_storageKey) ?? 'english';
    notifyListeners();
  }

  Future<void> setLanguage(String lang) async {
    if (lang == 'english' || lang == 'urdu') {
      _language = lang;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_storageKey, _language!);
      notifyListeners();
    }
  }

  // Translation helper
  String t(String key) {
    // Fallback logic: If key doesn't exist, show the key name
    return _translations[language]?[key] ?? key;
  }

  static const Map<String, Map<String, String>> _translations = {
    'english': {
      // Login Screen
      'login': 'Login',
      'email': 'Email',
      'emailHint': 'Enter your email',
      'password': 'Password',
      'passwordHint': 'Enter your password',
      'loginButton': 'Sign In',
      'selectLanguage': 'Select Your Language',
      'urdu': 'Urdu',
      'english': 'English',
      'logout': 'Logout',
      'fillAllFields': 'Please fill all fields',
      'invalidCredentials': 'Invalid email or password',

      // Dashboard Screen
      'dashboardTitle': 'Consultant Dashboard',
      'welcome': 'Welcome',
      'goToTest': 'Start Training Test',
      'categories': 'Available Categories',

      // Test Screen
      'testCandidate': 'Test Candidate',
      'question': 'Question',
      'remainingTime': 'Remaining Time',
      'completeSection': 'Complete Section',
      'nextQuestion': 'Next Question',
      'previousQuestion': 'Previous Question',
      'testSubmitted': 'Test Submitted',
      'score': 'Score',
      'dashboard': 'Dashboard',
    },
    'urdu': {
      // Login Screen
      'login': 'لاگ ان',
      'email': 'ای میل',
      'emailHint': 'اپنی ای میل درج کریں',
      'password': 'پاس ورڈ',
      'passwordHint': 'اپنا پاس ورڈ درج کریں',
      'loginButton': 'سائن ان کریں',
      'selectLanguage': 'اپنی زبان منتخب کریں',
      'urdu': 'اردو',
      'english': 'انگریزی',
      'logout': 'لاگ آؤٹ',
      'fillAllFields': 'براہ کرم تمام خانے پُر کریں',
      'invalidCredentials': 'ای میل یا پاس ورڈ غلط ہے',

      // Dashboard Screen
      'dashboardTitle': 'کنسلٹنٹ ڈیش بورڈ',
      'welcome': 'خوش آمدید',
      'goToTest': 'تربیتی ٹیسٹ شروع کریں',
      'categories': 'دستیاب زمرے',

      // Test Screen
      'testCandidate': 'ٹیسٹ امیدوار',
      'question': 'سوال',
      'remainingTime': 'بقیہ وقت',
      'completeSection': 'سیکشن مکمل کریں',
      'nextQuestion': 'اگلا سوال',
      'previousQuestion': 'پچھلا سوال',
      'testSubmitted': 'ٹیسٹ جمع کرادیا گیا',
      'score': 'اسکور',
      'dashboard': 'ڈیش بورڈ',
    },
  };
}
