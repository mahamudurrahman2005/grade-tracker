import 'package:flutter/material.dart';

class GradeColors extends ThemeExtension<GradeColors> {
  final Color gradeA;
  final Color gradeB;
  final Color gradeC;
  final Color gradeF;
  final Color onGradeColor;

  const GradeColors({
    required this.gradeA,
    required this.gradeB,
    required this.gradeC,
    required this.gradeF,
    required this.onGradeColor,
  });

  @override
  ThemeExtension<GradeColors> copyWith({
    Color? gradeA,
    Color? gradeB,
    Color? gradeC,
    Color? gradeF,
    Color? onGradeColor,
  }) {
    return GradeColors(
      gradeA: gradeA ?? this.gradeA,
      gradeB: gradeB ?? this.gradeB,
      gradeC: gradeC ?? this.gradeC,
      gradeF: gradeF ?? this.gradeF,
      onGradeColor: onGradeColor ?? this.onGradeColor,
    );
  }

  @override
  ThemeExtension<GradeColors> lerp(ThemeExtension<GradeColors>? other, double t) {
    if (other is! GradeColors) return this;
    return GradeColors(
      gradeA: Color.lerp(gradeA, other.gradeA, t)!,
      gradeB: Color.lerp(gradeB, other.gradeB, t)!,
      gradeC: Color.lerp(gradeC, other.gradeC, t)!,
      gradeF: Color.lerp(gradeF, other.gradeF, t)!,
      onGradeColor: Color.lerp(onGradeColor, other.onGradeColor, t)!,
    );
  }
}

class AppTheme {
  // Light Theme
  static ThemeData get lightTheme {
    final colorScheme = const ColorScheme.light(
      primary: Color(0xFF6366F1), // Indigo
      onPrimary: Colors.white,
      secondary: Color(0xFF10B981), // Emerald
      onSecondary: Colors.white,
      error: Color(0xFFEF4444), // Coral Red
      onError: Colors.white,
      surface: Color(0xFFF8FAFC), // Slate 50 (Scaffold background)
      onSurface: Color(0xFF0F172A), // Slate 900
      surfaceContainer: Colors.white, // Elevated Card background
      surfaceContainerHighest: Color(0xFFF1F5F9), // Slate 100 (Inputs background)
      onSurfaceVariant: Color(0xFF475569), // Slate 600
      outline: Color(0xFFCBD5E1), // Slate 300
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      primaryColor: colorScheme.primary,
      
      // AppBar Theme
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: colorScheme.surfaceContainer,
        foregroundColor: colorScheme.onSurface,
        shadowColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),

      // Card Theme (Fixed compile error: using CardThemeData)
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainer,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colorScheme.surfaceContainerHighest, width: 1.5),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.error, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        labelStyle: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 14),
        hintStyle: TextStyle(color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6), fontSize: 14),
      ),

      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainer,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
        elevation: 8,
        type: BottomNavigationBarType.fixed,
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),

      // Custom Grade Colors Theme Extension
      extensions: const <ThemeExtension<dynamic>>[
        GradeColors(
          gradeA: Color(0xFF10B981), // Emerald
          gradeB: Color(0xFF3B82F6), // Blue
          gradeC: Color(0xFFF59E0B), // Amber
          gradeF: Color(0xFFEF4444), // Coral Red
          onGradeColor: Color(0xFFFFFFFF),
        ),
      ],
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    final colorScheme = const ColorScheme.dark(
      primary: Color(0xFF818CF8), // Indigo Light
      onPrimary: Color(0xFF0F172A), // Slate 900
      secondary: Color(0xFF34D399), // Emerald Light
      onSecondary: Color(0xFF0F172A),
      error: Color(0xFFF87171), // Red Light
      onError: Color(0xFF0F172A),
      surface: Color(0xFF0F172A), // Slate 900 (Scaffold background)
      onSurface: Color(0xFFF8FAFC), // Slate 50
      surfaceContainer: Color(0xFF1E293B), // Slate 800 (Card background)
      surfaceContainerHighest: Color(0xFF334155), // Slate 700 (Input background)
      onSurfaceVariant: Color(0xFF94A3B8), // Slate 400
      outline: Color(0xFF475569), // Slate 600
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      primaryColor: colorScheme.primary,
      
      // AppBar Theme
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: colorScheme.surfaceContainer,
        foregroundColor: colorScheme.onSurface,
        shadowColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),

      // Card Theme (Fixed compile error: using CardThemeData)
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainer,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colorScheme.surfaceContainerHighest, width: 1.5),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.error, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        labelStyle: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 14),
        hintStyle: TextStyle(color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6), fontSize: 14),
      ),

      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainer,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
        elevation: 8,
        type: BottomNavigationBarType.fixed,
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),

      // Custom Grade Colors Theme Extension
      extensions: const <ThemeExtension<dynamic>>[
        GradeColors(
          gradeA: Color(0xFF34D399), // Emerald
          gradeB: Color(0xFF60A5FA), // Blue
          gradeC: Color(0xFFFBBF24), // Amber
          gradeF: Color(0xFFF87171), // Red Light
          onGradeColor: Color(0xFFFFFFFF),
        ),
      ],
    );
  }
}
