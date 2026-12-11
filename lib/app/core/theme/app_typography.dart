import 'package:material_ui/material_ui.dart';



class AppTypography {
  // Must match the family name in pubspec.yaml
  static const String _fontFamily = 'PlusJakartaSans';

  // --- Hero Titles ---
  /// Usage: Welcome and onboarding hero titles
  static const TextStyle display = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 32,
    fontWeight: FontWeight.w700, // Bold
  );

  // --- Main Titles ---
  /// Usage: Main screen titles
  static const TextStyle headline = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 26,
    fontWeight: FontWeight.w700, // Bold
  );

  // --- Section Headings ---
  /// Usage: Section headings, settings cards
  static const TextStyle title = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600, // SemiBold
  );

  // --- Important Values ---
  /// Usage: Prayer names, important values
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w500, // Medium
  );

  // --- Descriptions ---
  /// Usage: Descriptions, subtitles
  static const TextStyle body = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400, // Regular
  );

  // --- Buttons & Navigation ---
  /// Usage: Buttons, navigation, selected options
  static const TextStyle label = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600, // SemiBold
  );

  // --- Supporting Details ---
  /// Usage: Dates, hints, supporting details
  static const TextStyle caption = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400, // Regular
  );
}