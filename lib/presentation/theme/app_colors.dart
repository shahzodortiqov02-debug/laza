import 'package:flutter/material.dart';

/// Style Guide aligned color palette for Light and Dark modes.
abstract final class AppColors {
  // --- Brand Colors ---
  static const Color primary = Color(0xFF9775FA);
  static const Color secondary = Color(0xFFFF7043);
  
  // --- Neutral Colors (Specified in Style Guide) ---
  
  // Dark Mode specific
  static const Color darkBackground = Color(0xFF1D1E20);
  static const Color darkInput = Color(0xFF1B262C);
  static const Color darkCard = Color(0xFF222E34);
  static const Color darkSurface = Color(0xFF29363D);
  
  // Light Mode specific
  static const Color lightBackground = Color(0xFFF5F8FB);
  static const Color lightCard = Color(0xFFF5F6FA);
  
  // Common Neutrals
  static const Color grey = Color(0xFF8F959E);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  
  // Utility
  static const Color transparent = Colors.transparent;
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF10B981);
}
