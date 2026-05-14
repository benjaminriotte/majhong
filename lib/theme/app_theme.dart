import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color ink = Color(0xFF0F1912);
  static const Color inkSoft = Color(0xFF182319);
  static const Color panel = Color(0xFF253225);
  static const Color panelStrong = Color(0xFF314130);
  static const Color panelSoft = Color(0xFF415543);
  static const Color accent = Color(0xFF8ED7A5);
  static const Color highlight = Color(0xFF90A8D8);
  static const Color warning = Color(0xFFD08C52);
  static const Color gold = Color(0xFFD8BB78);
  static const Color plum = Color(0xFF9A8BB5);
  static const Color danger = Color(0xFFC85B5A);
  static const Color textPrimary = Color(0xFFF3EBDD);
  static const Color textMuted = Color(0xFFC9BEAA);
  static const Color line = Color(0x1FFFFFFF);

  static TextTheme buildTextTheme(TextTheme base) {
    final text = GoogleFonts.notoSansJpTextTheme(
      base,
    ).apply(bodyColor: textPrimary, displayColor: textPrimary);

    return text.copyWith(
      displayLarge: GoogleFonts.notoSerifJp(
        fontSize: 52,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      ),
      displayMedium: GoogleFonts.notoSerifJp(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      ),
      displaySmall: GoogleFonts.notoSerifJp(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      ),
      headlineLarge: GoogleFonts.notoSerifJp(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      ),
      headlineMedium: GoogleFonts.notoSerifJp(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      ),
      headlineSmall: GoogleFonts.notoSerifJp(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      ),
    );
  }

  static ThemeData get darkArenaTheme {
    final base = ThemeData.dark(useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor: ink,
      textTheme: buildTextTheme(base.textTheme),
      colorScheme: const ColorScheme.dark(
        primary: accent,
        secondary: highlight,
        surface: panel,
        error: danger,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: textPrimary,
      ),
      cardTheme: CardThemeData(
        color: panel.withValues(alpha: 0.78),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF7C2F2E),
          foregroundColor: const Color(0xFFF6EFE1),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: GoogleFonts.notoSerifJp(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: textPrimary,
          side: BorderSide(color: gold.withValues(alpha: 0.34)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.notoSerifJp(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0x332B382C),
        side: BorderSide(color: gold.withValues(alpha: 0.18)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        labelStyle: GoogleFonts.notoSansJp(
          color: textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
