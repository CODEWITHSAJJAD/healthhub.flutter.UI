import 'package:flutter/material.dart';

abstract final class AppColors {
  static const accent = Color(0xFF10B981);
  static const success = Color(0xFF047857);
  static const warning = Color(0xFFB45309);
  static const info = Color(0xFF0284C7);

  static const lightPrimary = Color(0xFF005D42);
  static const lightOnPrimary = Color(0xFFFFFFFF);
  static const lightPrimaryContainer = Color(0xFF047857);
  static const lightOnPrimaryContainer = Color(0xFF9FFDD3);
  static const lightSecondary = Color(0xFF446556);
  static const lightOnSecondary = Color(0xFFFFFFFF);
  static const lightSecondaryContainer = Color(0xFFC3E8D4);
  static const lightOnSecondaryContainer = Color(0xFF486A5A);
  static const lightTertiary = Color(0xFF863933);
  static const lightOnTertiary = Color(0xFFFFFFFF);
  static const lightTertiaryContainer = Color(0xFFA45049);
  static const lightOnTertiaryContainer = Color(0xFFFFE4E0);
  static const lightError = Color(0xFFBA1A1A);
  static const lightOnError = Color(0xFFFFFFFF);
  static const lightErrorContainer = Color(0xFFFFDAD6);
  static const lightOnErrorContainer = Color(0xFF93000A);
  static const lightSurface = Color(0xFFF6FBF5);
  static const lightOnSurface = Color(0xFF181D1A);
  static const lightSurfaceDim = Color(0xFFD7DBD6);
  static const lightSurfaceBright = Color(0xFFF6FBF5);
  static const lightSurfaceContainerLowest = Color(0xFFFFFFFF);
  static const lightSurfaceContainerLow = Color(0xFFF0F5F0);
  static const lightSurfaceContainer = Color(0xFFEBEFEA);
  static const lightSurfaceContainerHigh = Color(0xFFE5E9E4);
  static const lightSurfaceContainerHighest = Color(0xFFDFE4DF);
  static const lightOnSurfaceVariant = Color(0xFF3E4943);
  static const lightOutline = Color(0xFF6E7A73);
  static const lightOutlineVariant = Color(0xFFBDC9C1);
  static const lightInverseSurface = Color(0xFF2C322E);
  static const lightInverseOnSurface = Color(0xFFEDF2ED);
  static const lightInversePrimary = Color(0xFF7BD8B1);

  static const darkPrimary = Color(0xFF7BD8B1);
  static const darkOnPrimary = Color(0xFF003827);
  static const darkPrimaryContainer = Color(0xFF047857);
  static const darkOnPrimaryContainer = Color(0xFF9FFDD3);
  static const darkSecondary = Color(0xFFAACFBC);
  static const darkOnSecondary = Color(0xFF153629);
  static const darkSecondaryContainer = Color(0xFF2F5041);
  static const darkOnSecondaryContainer = Color(0xFF9CC0AE);
  static const darkTertiary = Color(0xFFFFB4AC);
  static const darkOnTertiary = Color(0xFF5B1916);
  static const darkTertiaryContainer = Color(0xFFA45049);
  static const darkOnTertiaryContainer = Color(0xFFFFE4E0);
  static const darkError = Color(0xFFFFB4AB);
  static const darkOnError = Color(0xFF690005);
  static const darkErrorContainer = Color(0xFF93000A);
  static const darkOnErrorContainer = Color(0xFFFFDAD6);
  static const darkSurface = Color(0xFF101412);
  static const darkOnSurface = Color(0xFFDFE4DF);
  static const darkSurfaceDim = Color(0xFF101412);
  static const darkSurfaceBright = Color(0xFF353A37);
  static const darkSurfaceContainerLowest = Color(0xFF0A0F0D);
  static const darkSurfaceContainerLow = Color(0xFF181D1A);
  static const darkSurfaceContainer = Color(0xFF1C211E);
  static const darkSurfaceContainerHigh = Color(0xFF262B28);
  static const darkSurfaceContainerHighest = Color(0xFF313633);
  static const darkOnSurfaceVariant = Color(0xFFBDC9C1);
  static const darkOutline = Color(0xFF88938C);
  static const darkOutlineVariant = Color(0xFF3E4943);
  static const darkInverseSurface = Color(0xFFDFE4DF);
  static const darkInverseOnSurface = Color(0xFF2C322E);
  static const darkInversePrimary = Color(0xFF006C4E);

  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: lightPrimary,
    onPrimary: lightOnPrimary,
    primaryContainer: lightPrimaryContainer,
    onPrimaryContainer: lightOnPrimaryContainer,
    secondary: lightSecondary,
    onSecondary: lightOnSecondary,
    secondaryContainer: lightSecondaryContainer,
    onSecondaryContainer: lightOnSecondaryContainer,
    tertiary: lightTertiary,
    onTertiary: lightOnTertiary,
    tertiaryContainer: lightTertiaryContainer,
    onTertiaryContainer: lightOnTertiaryContainer,
    error: lightError,
    onError: lightOnError,
    errorContainer: lightErrorContainer,
    onErrorContainer: lightOnErrorContainer,
    surface: lightSurface,
    onSurface: lightOnSurface,
    surfaceDim: lightSurfaceDim,
    surfaceBright: lightSurfaceBright,
    surfaceContainerLowest: lightSurfaceContainerLowest,
    surfaceContainerLow: lightSurfaceContainerLow,
    surfaceContainer: lightSurfaceContainer,
    surfaceContainerHigh: lightSurfaceContainerHigh,
    surfaceContainerHighest: lightSurfaceContainerHighest,
    onSurfaceVariant: lightOnSurfaceVariant,
    outline: lightOutline,
    outlineVariant: lightOutlineVariant,
    inverseSurface: lightInverseSurface,
    onInverseSurface: lightInverseOnSurface,
    inversePrimary: lightInversePrimary,
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
  );

  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: darkPrimary,
    onPrimary: darkOnPrimary,
    primaryContainer: darkPrimaryContainer,
    onPrimaryContainer: darkOnPrimaryContainer,
    secondary: darkSecondary,
    onSecondary: darkOnSecondary,
    secondaryContainer: darkSecondaryContainer,
    onSecondaryContainer: darkOnSecondaryContainer,
    tertiary: darkTertiary,
    onTertiary: darkOnTertiary,
    tertiaryContainer: darkTertiaryContainer,
    onTertiaryContainer: darkOnTertiaryContainer,
    error: darkError,
    onError: darkOnError,
    errorContainer: darkErrorContainer,
    onErrorContainer: darkOnErrorContainer,
    surface: darkSurface,
    onSurface: darkOnSurface,
    surfaceDim: darkSurfaceDim,
    surfaceBright: darkSurfaceBright,
    surfaceContainerLowest: darkSurfaceContainerLowest,
    surfaceContainerLow: darkSurfaceContainerLow,
    surfaceContainer: darkSurfaceContainer,
    surfaceContainerHigh: darkSurfaceContainerHigh,
    surfaceContainerHighest: darkSurfaceContainerHighest,
    onSurfaceVariant: darkOnSurfaceVariant,
    outline: darkOutline,
    outlineVariant: darkOutlineVariant,
    inverseSurface: darkInverseSurface,
    onInverseSurface: darkInverseOnSurface,
    inversePrimary: darkInversePrimary,
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
  );
}

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const page = 16.0;
}

abstract final class AppRadius {
  static const sm = 6.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const full = 999.0;
}

@immutable
class AppTextStyles extends ThemeExtension<AppTextStyles> {
  const AppTextStyles({
    required this.displayLarge,
    required this.headlineLarge,
    required this.headlineMobile,
    required this.headlineMedium,
    required this.headlineSmall,
    required this.titleLarge,
    required this.titleMedium,
    required this.titleSmall,
    required this.bodyLarge,
    required this.bodyMedium,
    required this.bodySmall,
    required this.labelLarge,
    required this.labelMedium,
    required this.labelSmall,
    required this.monoSmall,
  });

  final TextStyle displayLarge;
  final TextStyle headlineLarge;
  final TextStyle headlineMobile;
  final TextStyle headlineMedium;
  final TextStyle headlineSmall;
  final TextStyle titleLarge;
  final TextStyle titleMedium;
  final TextStyle titleSmall;
  final TextStyle bodyLarge;
  final TextStyle bodyMedium;
  final TextStyle bodySmall;
  final TextStyle labelLarge;
  final TextStyle labelMedium;
  final TextStyle labelSmall;
  final TextStyle monoSmall;

  static const _fallback = <String>['NotoNaskhArabic'];

  static const value = AppTextStyles(
    displayLarge: TextStyle(
      fontFamily: 'Chivo',
      fontFamilyFallback: _fallback,
      fontSize: 40,
      height: 44 / 40,
      letterSpacing: -0.5,
      fontWeight: FontWeight.w700,
    ),
    headlineLarge: TextStyle(
      fontFamily: 'Chivo',
      fontFamilyFallback: _fallback,
      fontSize: 34,
      height: 40 / 34,
      letterSpacing: -0.3,
      fontWeight: FontWeight.w700,
    ),
    headlineMobile: TextStyle(
      fontFamily: 'Chivo',
      fontFamilyFallback: _fallback,
      fontSize: 22,
      height: 28 / 22,
      letterSpacing: -0.2,
      fontWeight: FontWeight.w700,
    ),
    headlineMedium: TextStyle(
      fontFamily: 'Chivo',
      fontFamilyFallback: _fallback,
      fontSize: 20,
      height: 26 / 20,
      letterSpacing: -0.15,
      fontWeight: FontWeight.w700,
    ),
    headlineSmall: TextStyle(
      fontFamily: 'Chivo',
      fontFamilyFallback: _fallback,
      fontSize: 18,
      height: 24 / 18,
      fontWeight: FontWeight.w600,
    ),
    titleLarge: TextStyle(
      fontFamily: 'Outfit',
      fontFamilyFallback: _fallback,
      fontSize: 18,
      height: 24 / 18,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: TextStyle(
      fontFamily: 'Outfit',
      fontFamilyFallback: _fallback,
      fontSize: 16,
      height: 22 / 16,
      fontWeight: FontWeight.w600,
    ),
    titleSmall: TextStyle(
      fontFamily: 'Outfit',
      fontFamilyFallback: _fallback,
      fontSize: 14,
      height: 20 / 14,
      letterSpacing: 0.1,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: TextStyle(
      fontFamily: 'Outfit',
      fontFamilyFallback: _fallback,
      fontSize: 16,
      height: 24 / 16,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      fontFamily: 'Outfit',
      fontFamilyFallback: _fallback,
      fontSize: 14,
      height: 20 / 14,
      fontWeight: FontWeight.w400,
    ),
    bodySmall: TextStyle(
      fontFamily: 'Outfit',
      fontFamilyFallback: _fallback,
      fontSize: 12,
      height: 16 / 12,
      letterSpacing: 0.1,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      fontFamily: 'Outfit',
      fontFamilyFallback: _fallback,
      fontSize: 14,
      height: 20 / 14,
      letterSpacing: 0.1,
      fontWeight: FontWeight.w600,
    ),
    labelMedium: TextStyle(
      fontFamily: 'Outfit',
      fontFamilyFallback: _fallback,
      fontSize: 12,
      height: 16 / 12,
      letterSpacing: 0.2,
      fontWeight: FontWeight.w600,
    ),
    labelSmall: TextStyle(
      fontFamily: 'Outfit',
      fontFamilyFallback: _fallback,
      fontSize: 12,
      height: 14 / 12,
      letterSpacing: 0.3,
      fontWeight: FontWeight.w600,
    ),
    monoSmall: TextStyle(
      fontFamily: 'SpaceMono',
      fontFamilyFallback: _fallback,
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w400,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
  );

  @override
  AppTextStyles copyWith({
    TextStyle? displayLarge,
    TextStyle? headlineLarge,
    TextStyle? headlineMobile,
    TextStyle? headlineMedium,
    TextStyle? headlineSmall,
    TextStyle? titleLarge,
    TextStyle? titleMedium,
    TextStyle? titleSmall,
    TextStyle? bodyLarge,
    TextStyle? bodyMedium,
    TextStyle? bodySmall,
    TextStyle? labelLarge,
    TextStyle? labelMedium,
    TextStyle? labelSmall,
    TextStyle? monoSmall,
  }) {
    return AppTextStyles(
      displayLarge: displayLarge ?? this.displayLarge,
      headlineLarge: headlineLarge ?? this.headlineLarge,
      headlineMobile: headlineMobile ?? this.headlineMobile,
      headlineMedium: headlineMedium ?? this.headlineMedium,
      headlineSmall: headlineSmall ?? this.headlineSmall,
      titleLarge: titleLarge ?? this.titleLarge,
      titleMedium: titleMedium ?? this.titleMedium,
      titleSmall: titleSmall ?? this.titleSmall,
      bodyLarge: bodyLarge ?? this.bodyLarge,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      bodySmall: bodySmall ?? this.bodySmall,
      labelLarge: labelLarge ?? this.labelLarge,
      labelMedium: labelMedium ?? this.labelMedium,
      labelSmall: labelSmall ?? this.labelSmall,
      monoSmall: monoSmall ?? this.monoSmall,
    );
  }

  @override
  AppTextStyles lerp(ThemeExtension<AppTextStyles>? other, double t) {
    if (other is! AppTextStyles) {
      return this;
    }
    return AppTextStyles(
      displayLarge: TextStyle.lerp(displayLarge, other.displayLarge, t)!,
      headlineLarge: TextStyle.lerp(headlineLarge, other.headlineLarge, t)!,
      headlineMobile: TextStyle.lerp(headlineMobile, other.headlineMobile, t)!,
      headlineMedium: TextStyle.lerp(headlineMedium, other.headlineMedium, t)!,
      headlineSmall: TextStyle.lerp(headlineSmall, other.headlineSmall, t)!,
      titleLarge: TextStyle.lerp(titleLarge, other.titleLarge, t)!,
      titleMedium: TextStyle.lerp(titleMedium, other.titleMedium, t)!,
      titleSmall: TextStyle.lerp(titleSmall, other.titleSmall, t)!,
      bodyLarge: TextStyle.lerp(bodyLarge, other.bodyLarge, t)!,
      bodyMedium: TextStyle.lerp(bodyMedium, other.bodyMedium, t)!,
      bodySmall: TextStyle.lerp(bodySmall, other.bodySmall, t)!,
      labelLarge: TextStyle.lerp(labelLarge, other.labelLarge, t)!,
      labelMedium: TextStyle.lerp(labelMedium, other.labelMedium, t)!,
      labelSmall: TextStyle.lerp(labelSmall, other.labelSmall, t)!,
      monoSmall: TextStyle.lerp(monoSmall, other.monoSmall, t)!,
    );
  }
}

abstract final class AppTheme {
  static ThemeData light() =>
      _build(AppColors.lightColorScheme, Brightness.light);

  static ThemeData dark() => _build(AppColors.darkColorScheme, Brightness.dark);

  static ThemeData _build(ColorScheme scheme, Brightness brightness) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      fontFamily: 'Outfit',
      fontFamilyFallback: const ['NotoNaskhArabic'],
    );

    final textTheme = base.textTheme
        .copyWith(
          displayLarge: AppTextStyles.value.displayLarge,
          headlineLarge: AppTextStyles.value.headlineLarge,
          headlineMedium: AppTextStyles.value.headlineMedium,
          headlineSmall: AppTextStyles.value.headlineSmall,
          titleLarge: AppTextStyles.value.titleLarge,
          titleMedium: AppTextStyles.value.titleMedium,
          titleSmall: AppTextStyles.value.titleSmall,
          bodyLarge: AppTextStyles.value.bodyLarge,
          bodyMedium: AppTextStyles.value.bodyMedium,
          bodySmall: AppTextStyles.value.bodySmall,
          labelLarge: AppTextStyles.value.labelLarge,
          labelMedium: AppTextStyles.value.labelMedium,
          labelSmall: AppTextStyles.value.labelSmall,
        )
        .apply(
          bodyColor: scheme.onSurface,
          displayColor: scheme.onSurface,
          fontFamily: 'Outfit',
          fontFamilyFallback: const ['NotoNaskhArabic'],
        );

    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
      borderSide: BorderSide(color: scheme.outlineVariant),
    );
    final focusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
      borderSide: BorderSide(color: scheme.primary, width: 1.5),
    );
    final errorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
      borderSide: BorderSide(color: scheme.error),
    );

    return base.copyWith(
      textTheme: textTheme,
      extensions: const [AppTextStyles.value],
      visualDensity: VisualDensity.standard,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: AppTextStyles.value.titleLarge.copyWith(
          color: scheme.onSurface,
        ),
      ),
      iconTheme: IconThemeData(color: scheme.onSurface),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerLowest,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.lg,
        ),
        hintStyle: AppTextStyles.value.bodyMedium.copyWith(
          color: scheme.onSurfaceVariant.withValues(alpha: 0.75),
        ),
        labelStyle: AppTextStyles.value.bodyMedium.copyWith(
          color: scheme.onSurfaceVariant,
        ),
        floatingLabelStyle: AppTextStyles.value.bodyMedium.copyWith(
          color: scheme.primary,
          fontWeight: FontWeight.w600,
        ),
        errorStyle: AppTextStyles.value.bodySmall.copyWith(color: scheme.error),
        prefixIconColor: scheme.onSurfaceVariant,
        suffixIconColor: scheme.onSurfaceVariant,
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: focusedBorder,
        errorBorder: errorBorder,
        focusedErrorBorder: errorBorder.copyWith(
          borderSide: BorderSide(color: scheme.error, width: 1.5),
        ),
        disabledBorder: inputBorder.copyWith(
          borderSide: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 52),
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          disabledBackgroundColor: scheme.primary.withValues(alpha: 0.4),
          disabledForegroundColor: scheme.onPrimary.withValues(alpha: 0.8),
          textStyle: AppTextStyles.value.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 52),
          foregroundColor: scheme.primary,
          side: BorderSide(color: scheme.outlineVariant),
          textStyle: AppTextStyles.value.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          textStyle: AppTextStyles.value.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
        ),
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadiusDirectional.horizontal(
            end: Radius.circular(AppRadius.xl),
          ),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.xl),
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: AppTextStyles.value.bodyMedium.copyWith(
          color: scheme.onInverseSurface,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: scheme.primary),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        headerForegroundColor: scheme.onSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
      ),
    );
  }
}

extension AppThemeContext on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;

  AppTextStyles get appText =>
      Theme.of(this).extension<AppTextStyles>() ?? AppTextStyles.value;
}
