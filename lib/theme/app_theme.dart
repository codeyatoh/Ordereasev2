import 'package:flutter/material.dart' hide BoxShadow, BoxDecoration;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors
  static const Color backgroundLightest = Color(0xFFFAF6F0);
  static const Color backgroundMid = Color(0xFFF4EAE0);
  static const Color backgroundDarker = Color(0xFFF4DFC8);
  static const Color primary = Color(0xFF000000);
  static const Color text = Color(0xFF000000);

  static const Color shadowLight = Color(0xFFFFFFFF);
  static const Color shadowDark = Color(0xFFD4C4B0);

  // Text Styles
  static TextStyle get displayStyle =>
      GoogleFonts.caveat(color: primary, fontWeight: FontWeight.bold);

  static TextStyle get textStyle => GoogleFonts.poppins(color: text);

  // Theme Data
  static ThemeData get themeData => ThemeData(
    primaryColor: primary,
    scaffoldBackgroundColor: backgroundLightest,
    textTheme: GoogleFonts.poppinsTextTheme().apply(
      bodyColor: text,
      displayColor: text,
    ),
    colorScheme: const ColorScheme.light(
      primary: primary,
      surface: backgroundLightest,
    ),
    useMaterial3: true,
  );

  // Neumorphic Decorations
  static BoxDecoration neumorphicDecoration({
    bool isPressed = false,
    double borderRadius = 24.0,
    Color color = backgroundLightest,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: isPressed
          ? [
              const BoxShadow(
                color: shadowDark,
                offset: Offset(6, 6),
                blurRadius: 12,
                inset: true,
              ),
              const BoxShadow(
                color: shadowLight,
                offset: Offset(-6, -6),
                blurRadius: 12,
                inset: true,
              ),
            ]
          : [
              const BoxShadow(
                color: shadowDark,
                offset: Offset(8, 8),
                blurRadius: 16,
              ),
              const BoxShadow(
                color: shadowLight,
                offset: Offset(-8, -8),
                blurRadius: 16,
              ),
            ],
    );
  }

  static BoxDecoration neumorphicInputDecoration({
    double borderRadius = 24.0,
    Color color = backgroundLightest,
    bool isFocused = false,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: isFocused
          ? [
              const BoxShadow(
                color: shadowDark,
                offset: Offset(6, 6),
                blurRadius: 12,
                inset: true,
              ),
              const BoxShadow(
                color: shadowLight,
                offset: Offset(-6, -6),
                blurRadius: 12,
                inset: true,
              ),
            ]
          : [
              const BoxShadow(
                color: shadowDark,
                offset: Offset(4, 4),
                blurRadius: 8,
                inset: true,
              ),
              const BoxShadow(
                color: shadowLight,
                offset: Offset(-4, -4),
                blurRadius: 8,
                inset: true,
              ),
            ],
    );
  }
}
