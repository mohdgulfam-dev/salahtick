import 'package:material_ui/material_ui.dart';
import 'package:salahtick/app/core/theme/app_radii.dart';

import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  static const ColorScheme _colorScheme = .light(
    primary: AppColors.primary,
    onPrimary: Colors.white,
    primaryContainer: AppColors.surfaceVariant,
    onPrimaryContainer: AppColors.textPrimary,
    secondary: AppColors.primaryDark,
    onSecondary: Colors.white,
    secondaryContainer: AppColors.surfaceVariant,
    onSecondaryContainer: AppColors.textPrimary,
    surface: AppColors.surface,
    onSurface: AppColors.textPrimary,
    onSurfaceVariant: AppColors.textSecondary,
    surfaceContainerHighest: AppColors.surfaceVariant,
    outline: AppColors.border,
    outlineVariant: AppColors.border,
  );

  static final TextTheme _textTheme = TextTheme(
    displaySmall: AppTypography.display.copyWith(color: AppColors.textPrimary),
    headlineMedium: AppTypography.headline.copyWith(
      color: AppColors.textPrimary,
    ),
    titleLarge: AppTypography.title.copyWith(color: AppColors.textPrimary),
    bodyLarge: AppTypography.bodyLarge.copyWith(color: AppColors.textPrimary),
    bodyMedium: AppTypography.body.copyWith(color: AppColors.textSecondary),
    bodySmall: AppTypography.caption.copyWith(color: AppColors.textSecondary),
    labelLarge: AppTypography.label,
  );

  static final CardThemeData _cardTheme = CardThemeData(
    color: AppColors.surface,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      side: const BorderSide(color: AppColors.border),
    ),
  );

  static final AppBarThemeData _appBarTheme = AppBarThemeData(
    backgroundColor: AppColors.background,
    foregroundColor: AppColors.textPrimary,
    elevation: 0,
    scrolledUnderElevation: 0,
    titleTextStyle: _textTheme.titleLarge,
  );

  static final ThemeData light = ThemeData(
    fontFamily: 'PlusJakartaSans',
    colorScheme: _colorScheme,
    textTheme: _textTheme,
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: _appBarTheme,

    cardTheme: _cardTheme,
  );
}
