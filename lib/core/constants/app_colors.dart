import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Couleurs principales Côte d'Ivoire
  static const Color orange = Color(0xFFFF6B35);
  static const Color white = Color(0xFFFFFFFF);
  static const Color green = Color(0xFF228B22);
  static const Color gold = Color(0xFFFFD700);
  static const Color brown = Color(0xFFA0522D);
  
  // Dark mode
  static const Color darkOrange = Color(0xFFE55100);
  static const Color darkGreen = Color(0xFF1B5E20);
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  
  // Status colors
  static const Color success = green;
  static const Color warning = gold;
  static const Color error = Color(0xFFD32F2F);
  static const Color info = Color(0xFF1976D2);
  
  // Neutral colors
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey700 = Color(0xFF616161);
  static const Color grey800 = Color(0xFF424242);
  static const Color grey900 = Color(0xFF212121);
  
  // Gradients
  static const LinearGradient orangeGradient = LinearGradient(
    colors: [orange, Color(0xFFFF8A50)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient whiteGradient = LinearGradient(
    colors: [white, grey100],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static const LinearGradient greenGradient = LinearGradient(
    colors: [green, Color(0xFF32CD32)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}