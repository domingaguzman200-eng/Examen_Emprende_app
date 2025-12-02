import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  static const Color primary400 = Color(0xFF1976D2);
  static const Color secondary300 = Color(0xFF64B5F6);

  static const Color accent300 = Color(0xFFF4A840);

  static const Color grey0 = Color(0xFFFFFFFF);
  static const Color grey100 = Color(0xFFE6E6E6);
  static const Color grey200 = Color(0xFFCCCCCC);
  static const Color grey300 = Color(0xFFB3B3B3);
  static const Color grey400 = Color(0xFF999999);
  static const Color grey500 = Color(0xFF808080);
  static const Color grey600 = Color(0xFF666666);
  static const Color grey700 = Color(0xFF4D4D4D);
  static const Color grey800 = Color(0xFF333333);
  static const Color grey900 = Color(0xFF1A1A1A);

  static ThemeData get light {
    return ThemeData(
      useMaterial3: false,
      fontFamily: GoogleFonts.poppins().fontFamily,
      scaffoldBackgroundColor: grey0,
      primaryColor: primary400,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: primary400,
        onPrimary: Colors.white,
        secondary: secondary300,
        onSecondary: Colors.white,
        error: Color(0xFFE53935),
        onError: Colors.white,
        background: grey0,
        onBackground: grey900,
        surface: grey0,
        onSurface: grey900,
      ),

      textTheme: GoogleFonts.poppinsTextTheme(
        const TextTheme(
          displayLarge: TextStyle(
            fontSize: 42,
            fontWeight: FontWeight.w600,
            color: grey900,
          ),
          displayMedium: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w600,
            color: grey900,
          ),
          displaySmall: TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.w500,
            color: grey900,
          ),
          headlineMedium: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w500,
            color: grey900,
          ),

          titleMedium: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w500,
            color: grey700,
          ),

          bodyMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: grey800,
          ),

          bodySmall: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: grey600,
          ),

          labelSmall: TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.w400,
            color: grey500,
          ),
        ),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: grey0,
        elevation: 0,
        iconTheme: const IconThemeData(color: grey900),
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: grey900,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary400,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          elevation: 0,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary400,
          side: const BorderSide(color: primary400, width: 1.4),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary400,
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),

      cardTheme: CardThemeData(
        color: grey0,
        margin: const EdgeInsets.all(0),
        elevation: 3,
        shadowColor: Colors.black.withOpacity(0.08),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: grey100,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: grey300),
          borderRadius: BorderRadius.circular(16),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: grey300),
          borderRadius: BorderRadius.circular(16),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: primary400, width: 1.5),
          borderRadius: BorderRadius.circular(16),
        ),
        hintStyle: const TextStyle(color: grey400, fontSize: 14),
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: grey0,
        selectedItemColor: primary400,
        unselectedItemColor: grey500,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  static ThemeData get dark {
    return ThemeData.dark().copyWith(
      useMaterial3: false,
      colorScheme: const ColorScheme.dark(
        primary: primary400,
        secondary: secondary300,
      ),
    );
  }
}
