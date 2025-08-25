import 'package:flutter/material.dart';

class AppTheme {
  // Ana renkler
  static const Color primaryBlue = Color(0xFF1E3A8A); // Koyu mavi
  static const Color secondaryBlue = Color(0xFF3B82F6); // Orta mavi
  static const Color accentBlue = Color(0xFF60A5FA); // Açık mavi
  static const Color darkBlue = Color(0xFF1E40AF); // Çok koyu mavi

  // Nötr renkler
  static const Color pureBlack = Color(0xFF000000);
  static const Color darkGray = Color(0xFF1F2937);
  static const Color mediumGray = Color(0xFF374151);
  static const Color lightGray = Color(0xFF6B7280);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF9FAFB);

  // Arka plan renkleri
  static const Color backgroundPrimary = Color(
    0xFF0F172A,
  ); // Çok koyu mavi-siyah
  static const Color backgroundSecondary = Color(0xFF1E293B); // Koyu mavi
  static const Color backgroundTertiary = Color(0xFF334155); // Orta mavi-gri
  static const Color surfacePrimary = Color(0xFF1E293B); // Koyu mavi
  static const Color surfaceSecondary = Color(0xFF334155); // Orta mavi-gri

  // Metin renkleri
  static const Color textPrimary = Color(0xFFFFFFFF); // Beyaz
  static const Color textSecondary = Color(0xFFE2E8F0); // Açık gri
  static const Color textTertiary = Color(0xFF94A3B8); // Orta gri

  // Vurgu renkleri
  static const Color success = Color(0xFF10B981); // Yeşil
  static const Color warning = Color(0xFFF59E0B); // Turuncu
  static const Color error = Color(0xFFEF4444); // Kırmızı
  static const Color info = Color(0xFF3B82F6); // Mavi

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      // Ana renk şeması
      colorScheme: const ColorScheme.dark(
        primary: primaryBlue,
        secondary: secondaryBlue,
        tertiary: accentBlue,
        surface: surfacePrimary,
        onPrimary: pureWhite,
        onSecondary: pureWhite,
        onTertiary: pureWhite,
        onSurface: textPrimary,
        error: error,
        onError: pureWhite,
      ),

      // Scaffold arka planı
      scaffoldBackgroundColor: backgroundPrimary,

      // AppBar teması
      appBarTheme: const AppBarTheme(
        backgroundColor: backgroundSecondary,
        foregroundColor: textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),

      // Card teması
      cardTheme: CardThemeData(
        color: surfacePrimary,
        elevation: 4,
        shadowColor: pureBlack.withValues(alpha: 0.3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      // Buton temaları
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: pureWhite,
          elevation: 2,
          shadowColor: primaryBlue.withValues(alpha: 0.3),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: pureWhite,
          elevation: 2,
          shadowColor: primaryBlue.withValues(alpha: 0.3),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: secondaryBlue,
          side: const BorderSide(color: secondaryBlue, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: secondaryBlue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),

      // Divider teması
      dividerTheme: const DividerThemeData(
        color: mediumGray,
        thickness: 1,
        space: 1,
      ),

      // Icon teması
      iconTheme: const IconThemeData(color: textSecondary, size: 24),

      // Input dekorasyon teması
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceSecondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: mediumGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: mediumGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: secondaryBlue, width: 2),
        ),
        labelStyle: const TextStyle(color: textSecondary),
        hintStyle: const TextStyle(color: textTertiary),
      ),

      // Progress indicator teması
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: secondaryBlue,
        linearTrackColor: mediumGray,
      ),

      // Chip teması
      chipTheme: ChipThemeData(
        backgroundColor: surfaceSecondary,
        selectedColor: primaryBlue,
        labelStyle: const TextStyle(color: textPrimary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),

      // Dialog teması
      dialogTheme: DialogThemeData(
        backgroundColor: surfacePrimary,
        elevation: 8,
        shadowColor: pureBlack.withValues(alpha: 0.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        titleTextStyle: const TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        contentTextStyle: const TextStyle(color: textSecondary, fontSize: 16),
      ),

      // Bottom sheet teması
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: surfacePrimary,
        modalBackgroundColor: surfacePrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),

      // Snackbar teması
      snackBarTheme: SnackBarThemeData(
        backgroundColor: surfaceSecondary,
        contentTextStyle: const TextStyle(color: textPrimary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
