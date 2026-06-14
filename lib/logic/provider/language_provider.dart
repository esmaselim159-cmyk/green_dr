import 'package:flutter/material.dart';

class LanguageProvider with ChangeNotifier {
  // Supported application locales: en, ar, tr
  Locale _currentLocale = const Locale('en');

  Locale get currentLocale => _currentLocale;

  // Returns the readable string representation of the active locale for UI dropdowns
  String get currentLanguage {
    if (_currentLocale.languageCode == 'ar') return 'Arabic';
    if (_currentLocale.languageCode == 'tr') return 'Turkish';
    return 'English';
  }

  // Updates the active application locale and dispatches global state modifications
  void changeLanguage(String languageName) {
    if (languageName == 'Arabic') {
      _currentLocale = const Locale('ar');
    } else if (languageName == 'Turkish') {
      _currentLocale = const Locale('tr');
    } else {
      _currentLocale = const Locale('en');
    }
    notifyListeners();
  }

  // Localized string dictionary matrix segmented by ISO language country codes
  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'profile': 'Profile',
      'darkMode': 'Dark Mode',
      'language': 'Language',
      'name': 'Name',
      'email': 'Email',
      'password': 'Password',
      'logout': 'Log Out',
      'deleteAccount': 'Delete Account',
      'logoutMsg': 'Are you sure you want to log out from GreenDr?',
      'deleteMsg': 'Warning: This action cannot be undone!',
      'cancel': 'Cancel',
      'confirm': 'Confirm'
    },
    'ar': {
      'profile': 'الملف الشخصي',
      'darkMode': 'الوضع الداكن',
      'language': 'اللغة',
      'name': 'الاسم',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'logout': 'تسجيل الخروج',
      'deleteAccount': 'حذف الحساب',
      'logoutMsg': 'هل أنت متأكد أنك تريد تسجيل الخروج من GreenDr؟',
      'deleteMsg': 'تحذير: هذا الإجراء دائم ولا يمكن التراجع عنه!',
      'cancel': 'إلغاء',
      'confirm': 'تأكيد'
    },
    'tr': {
      'profile': 'Profil',
      'darkMode': 'Karanlık Mod',
      'language': 'Dil',
      'name': 'İsim',
      'email': 'E-posta',
      'password': 'Şifre',
      'logout': 'Çıkış Yap',
      'deleteAccount': 'Hesabı Sil',
      'logoutMsg': 'GreenDr\'dan çıkış yapmak istediğinize emin misiniz?',
      'deleteMsg': 'Uyarı: Bu işlem geri alınamaz!',
      'cancel': 'İptal',
      'confirm': 'Onayla'
    }
  };

  // Resolves the translated text mapping from the dictionary via the specified key identifier
  String translate(String key) {
    return _localizedValues[_currentLocale.languageCode]?[key] ?? key;
  }
}