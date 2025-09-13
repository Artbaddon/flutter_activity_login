import 'package:flutter/material.dart';

/// AppTheme centralizes the salmon-based color palette and typography.
/// Primary (Salmon) palette is complemented with a teal accent providing
/// good contrast. Additional tonal variants are derived from ColorScheme.
class AppTheme {
  // Base brand colors
  static const Color _salmon = Color(0xFFFF7961); // slightly deep salmon
  static const Color _salmonLight = Color(0xFFFFA38F);
  static const Color _salmonDark = Color(0xFFC74D36);
  static const Color _tealAccent = Color(0xFF008e89); // complementary accent

  // Light ColorScheme grounded in salmon
  static final ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: _salmon,
    onPrimary: Colors.white,
    primaryContainer: _salmonLight,
    onPrimaryContainer: Colors.black,
    secondary: _tealAccent,
    onSecondary: Colors.white,
    secondaryContainer: const Color(0xFF4DD6D1),
    onSecondaryContainer: Colors.black,
    tertiary: const Color(0xFFffb74d),
    onTertiary: Colors.black,
    tertiaryContainer: const Color(0xFFFFE3B3),
    onTertiaryContainer: Colors.black,
    error: const Color(0xFFB00020),
    onError: Colors.white,
    errorContainer: const Color(0xFFFCD8DF),
    onErrorContainer: const Color(0xFF3F0012),
    background: const Color(0xFFFDFBFA),
    onBackground: const Color(0xFF1F1F1F),
    surface: Colors.white,
    onSurface: const Color(0xFF202020),
    surfaceVariant: const Color(0xFFF1DDDB),
    onSurfaceVariant: const Color(0xFF524343),
    outline: const Color(0xFF8A6D6A),
    outlineVariant: const Color(0xFFD9C0BD),
    shadow: Colors.black.withOpacity(.25),
    scrim: Colors.black54,
    inverseSurface: const Color(0xFF303030),
    onInverseSurface: Colors.white,
    inversePrimary: _salmonDark,
  );

  // Dark ColorScheme variant.
  static final ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: _salmonLight,
    onPrimary: Colors.black,
    primaryContainer: _salmonDark,
    onPrimaryContainer: Colors.white,
    secondary: _tealAccent,
    onSecondary: Colors.white,
    secondaryContainer: const Color(0xFF005E5A),
    onSecondaryContainer: Colors.white,
    tertiary: const Color(0xFFFFCC80),
    onTertiary: Colors.black,
    tertiaryContainer: const Color(0xFF664400),
    onTertiaryContainer: Colors.white,
    error: const Color(0xFFFFB4AB),
    onError: const Color(0xFF690005),
    errorContainer: const Color(0xFF93000A),
    onErrorContainer: const Color(0xFFFFDAD6),
    background: const Color(0xFF121212),
    onBackground: const Color(0xFFEAE0DF),
    surface: const Color(0xFF1E1E1E),
    onSurface: const Color(0xFFE8E0DF),
    surfaceVariant: const Color(0xFF4C3F3E),
    onSurfaceVariant: const Color(0xFFCFB7B5),
    outline: const Color(0xFFA78E8C),
    outlineVariant: const Color(0xFF6F5A59),
    shadow: Colors.black,
    scrim: Colors.black87,
    inverseSurface: const Color(0xFFE8E0DF),
    onInverseSurface: const Color(0xFF2C2C2C),
    inversePrimary: _salmon,
  );

  static ThemeData get lightTheme => _themeFromScheme(_lightScheme);
  static ThemeData get darkTheme => _themeFromScheme(_darkScheme);

  static ThemeData _themeFromScheme(ColorScheme scheme) {
    final isDark = scheme.brightness == Brightness.dark;
    return ThemeData(
      colorScheme: scheme,
      primaryColor: scheme.primary,
      scaffoldBackgroundColor: scheme.background,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        elevation: 1,
        centerTitle: true,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.secondary,
        foregroundColor: scheme.onSecondary,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: scheme.surface,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        prefixIconColor: scheme.primary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.secondary,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: scheme.primary,
        unselectedItemColor: scheme.onSurface.withOpacity(.6),
        backgroundColor: scheme.surface,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: scheme.surface,
      ),
      iconTheme: IconThemeData(color: scheme.primary),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
      ),
      textTheme: _buildTextTheme(scheme, isDark),
      useMaterial3: true,
    );
  }

  static TextTheme _buildTextTheme(ColorScheme scheme, bool isDark) {
    final base = isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme;
    return base.copyWith(
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: scheme.onSurface,
      ),
      bodyLarge: TextStyle(fontSize: 16, color: scheme.onSurface),
      bodyMedium: TextStyle(fontSize: 14, color: scheme.onSurfaceVariant),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: scheme.primary,
      ),
    );
  }
}