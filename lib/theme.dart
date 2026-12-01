import 'package:flutter/material.dart';

class AppColors {
  final String name;
  final Brightness brightness;
  final Color background;
  final Color surface;
  final Color primaryAccent;
  final Color searchBar;
  final Color textPrimary;
  final Color textSecondary;

  const AppColors({
    required this.name,
    this.brightness = Brightness.dark,
    required this.background,
    required this.surface,
    required this.primaryAccent,
    required this.searchBar,
    required this.textPrimary,
    required this.textSecondary,
  });

  static const deepPurple = AppColors(name: 'Deep Purple', background: Color(0xFF121212), surface: Color(0xFF1E1E1E), primaryAccent: Colors.deepPurpleAccent, searchBar: Color(0xFF2C2C2C), textPrimary: Colors.white, textSecondary: Colors.grey);
  static const ember = AppColors(name: 'Ember', background: Color(0xFF121212), surface: Color(0xFF1E1E1E), primaryAccent: Colors.deepOrangeAccent, searchBar: Color(0xFF2C2C2C), textPrimary: Colors.white, textSecondary: Colors.grey);
  static const rose = AppColors(name: 'Rose', background: Color(0xFF121212), surface: Color(0xFF1E1E1E), primaryAccent: Colors.pinkAccent, searchBar: Color(0xFF2C2C2C), textPrimary: Colors.white, textSecondary: Colors.grey);
  static const gold = AppColors(name: 'Gold', background: Color(0xFF121212), surface: Color(0xFF1E1E1E), primaryAccent: Colors.amberAccent, searchBar: Color(0xFF2C2C2C), textPrimary: Colors.white, textSecondary: Colors.grey);

  static const daylight = AppColors(name: 'Daylight', brightness: Brightness.light, background: Color(0xFFF6F3FB), surface: Color(0xFFFFFFFF), primaryAccent: Color(0xFF7C4DFF), searchBar: Color(0xFFECE6F7), textPrimary: Color(0xFF1B1530), textSecondary: Color(0xFF6E6590));
  static const sky = AppColors(name: 'Sky', brightness: Brightness.light, background: Color(0xFFF1F6FB), surface: Color(0xFFFFFFFF), primaryAccent: Color(0xFF1E88E5), searchBar: Color(0xFFE3EDF8), textPrimary: Color(0xFF0F1B2D), textSecondary: Color(0xFF5B6B80));
  static const sand = AppColors(name: 'Sand', brightness: Brightness.light, background: Color(0xFFFAF5EE), surface: Color(0xFFFFFFFF), primaryAccent: Color(0xFFE8590C), searchBar: Color(0xFFF0E7DA), textPrimary: Color(0xFF2A1E14), textSecondary: Color(0xFF7A6A58));

  static const List<AppColors> all = [deepPurple, ember, rose, gold, daylight, sky, sand];
}
