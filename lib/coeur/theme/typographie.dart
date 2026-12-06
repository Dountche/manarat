import 'package:material_ui/material_ui.dart';

const _fallback = ['NotoSansArabic', 'Amiri'];

TextStyle _fraunces(double size, FontWeight weight) => TextStyle(
      fontFamily: 'Fraunces',
      fontFamilyFallback: _fallback,
      fontSize: size,
      fontWeight: weight,
      letterSpacing: 0,
    );

TextStyle _jakarta(double size, FontWeight weight) => TextStyle(
      fontFamily: 'PlusJakartaSans',
      fontFamilyFallback: _fallback,
      fontSize: size,
      fontWeight: weight,
      letterSpacing: 0,
    );

TextTheme typographieManarat() => TextTheme(
      displayLarge: _fraunces(57, FontWeight.w700),
      displayMedium: _fraunces(45, FontWeight.w700),
      displaySmall: _fraunces(36, FontWeight.w600),
      headlineLarge: _fraunces(32, FontWeight.w700),
      headlineMedium: _fraunces(28, FontWeight.w600),
      headlineSmall: _fraunces(24, FontWeight.w600),
      titleLarge: _jakarta(22, FontWeight.w700),
      titleMedium: _jakarta(16, FontWeight.w600),
      titleSmall: _jakarta(14, FontWeight.w600),
      bodyLarge: _jakarta(16, FontWeight.w400),
      bodyMedium: _jakarta(14, FontWeight.w400),
      bodySmall: _jakarta(12, FontWeight.w400),
      labelLarge: _jakarta(14, FontWeight.w700),
      labelMedium: _jakarta(12, FontWeight.w600),
      labelSmall: _jakarta(12, FontWeight.w500),
    );
