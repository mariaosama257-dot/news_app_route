import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppProvider extends ChangeNotifier {
  String currentLanguage = "en";
  ThemeMode currentTheme = ThemeMode.light;
  bool isSearching = false;

  AppProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    currentLanguage = prefs.getString('language') ?? "en";

    final themeString = prefs.getString('theme') ?? "light";
    currentTheme = themeString == "light" ? ThemeMode.light : ThemeMode.dark;

    notifyListeners();
  }

  Future<void> changeLanguage(String language) async {
    if (currentLanguage == language) return;

    currentLanguage = language;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', language);

    notifyListeners();
  }

  Future<void> changeTheme(ThemeMode theme) async {
    if (currentTheme == theme) return;

    currentTheme = theme;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme', theme == ThemeMode.dark ? "dark" : "light");

    notifyListeners();
  }

  void startSearch() {
    isSearching = true;
    notifyListeners();
  }

  void stopSearch() {
    isSearching = false;
    notifyListeners();
  }

  bool isSearch() => isSearching == true;

  bool isEnglish() => currentLanguage == "en";

  bool isDark() => currentTheme == ThemeMode.dark;
}