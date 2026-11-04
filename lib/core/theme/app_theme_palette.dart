import 'package:flutter/material.dart';

/// Centralized, zero-allocation theme palette for dark and light modes.
class AppThemePalette {
  final bool isDark;
  final Color background;
  final Color card;
  final Color text;
  final Color subText;
  final Color border;

  const AppThemePalette._({
    required this.isDark,
    required this.background,
    required this.card,
    required this.text,
    required this.subText,
    required this.border,
  });

  /// Returns constant dark or light palette based on [isDark].
  factory AppThemePalette.of(bool isDark) {
    return isDark ? dark : light;
  }

  static const AppThemePalette dark = AppThemePalette._(
    isDark: true,
    background: Color(0xFF000000),
    card: Color(0xFF121212),
    text: Colors.white,
    subText: Colors.white70,
    border: Colors.white12,
  );

  static const AppThemePalette light = AppThemePalette._(
    isDark: false,
    background: Color(0xFFFFFFFF),
    card: Color(0xFFF5F5F5),
    text: Colors.black87,
    subText: Colors.black54,
    border: Colors.black12,
  );
}
