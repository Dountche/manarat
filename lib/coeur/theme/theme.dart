import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../ui/icone.dart';
import 'couleurs.dart';
import 'couleurs_coran.dart';
import 'typographie.dart';

enum ChoixTheme { systeme, clair, sombre, lecture }

class ThemeManarat {
  ThemeManarat._();

  static ThemeData clair = _construire(PaletteManarat.clair, Brightness.light, CouleursCoran.clair);
  static ThemeData sombre = _construire(PaletteManarat.sombre, Brightness.dark, CouleursCoran.sombre);
  static ThemeData lecture =
      _construire(PaletteManarat.lecture, Brightness.light, CouleursCoran.lecture);

  static ThemeData clairContraste =
      _construire(PaletteManarat.clairContraste, Brightness.light, CouleursCoran.clair);
  static ThemeData sombreContraste =
      _construire(PaletteManarat.sombreContraste, Brightness.dark, CouleursCoran.sombre);
  static ThemeData lectureContraste =
      _construire(PaletteManarat.lectureContraste, Brightness.light, CouleursCoran.lecture);

  /// Barres système transparentes (affichage bord à bord), icônes claires
  /// sur fond sombre et sombres sur fond clair.
  static SystemUiOverlayStyle barresSysteme(Brightness fond) {
    final iconesClaires = fond == Brightness.dark;
    return SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: iconesClaires ? Brightness.light : Brightness.dark,
      statusBarBrightness: fond, // iOS
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness: iconesClaires ? Brightness.light : Brightness.dark,
      systemNavigationBarContrastEnforced: false,
    );
  }

  static ThemeData _construire(PaletteManarat p, Brightness brightness, CouleursCoran couleursCoran) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: p.primary,
      onPrimary: p.onPrimary,
      primaryContainer: p.primaryContainer,
      onPrimaryContainer: p.onPrimaryContainer,
      secondary: p.gold,
      onSecondary: p.onGold,
      secondaryContainer: p.primaryContainer,
      onSecondaryContainer: p.onPrimaryContainer,
      tertiary: p.terracotta,
      onTertiary: p.onTerracotta,
      error: p.error,
      onError: p.onError,
      surface: p.surface,
      onSurface: p.encre,
      surfaceContainerHighest: p.surfaceHaut,
      surfaceContainerHigh: p.surfaceHaut,
      surfaceContainer: p.surface,
      surfaceContainerLow: p.fond,
      surfaceContainerLowest: p.fond,
      outline: p.outline,
      outlineVariant: p.outline.withAlpha(80),
      shadow: const Color(0x33000000),
    );

    final text = typographieManarat().apply(
      bodyColor: p.encre,
      displayColor: p.encre,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      textTheme: text,
      scaffoldBackgroundColor: p.fond,
      extensions: [CouleursManarat.depuisPalette(p), couleursCoran],

      // Bouton retour des barres de titre : icône du catalogue, pas Material.
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (context) => const Icone(Icones.navBack, size: 24),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: p.fond,
        foregroundColor: p.encre,
        elevation: 0,
        scrolledUnderElevation: 1,
        surfaceTintColor: p.primary,
        titleTextStyle: text.titleLarge?.copyWith(color: p.encre),
        systemOverlayStyle: barresSysteme(brightness),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: p.surface,
        indicatorColor: p.primaryContainer,
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontFamilyFallback: const ['NotoSansArabic', 'Amiri'],
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: p.onPrimaryContainer, size: 24);
          }
          return IconThemeData(color: p.texteSecondaire, size: 24);
        }),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        height: 72,
      ),

      cardTheme: CardThemeData(
        color: p.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.symmetric(vertical: 6),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 48),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: text.labelLarge,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(0, 48),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: text.labelLarge,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          side: BorderSide(color: p.outline),
          textStyle: text.labelLarge,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(0, 48),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: text.labelLarge,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: p.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: p.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: p.primary, width: 2),
        ),
        labelStyle: text.bodyMedium?.copyWith(color: p.texteSecondaire),
        hintStyle: text.bodyMedium?.copyWith(color: p.texteSecondaire),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: p.surface,
        selectedColor: p.primaryContainer,
        side: BorderSide(color: p.outline.withAlpha(80)),
        labelStyle: text.labelMedium?.copyWith(color: p.encre),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
      ),

      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size(0, 44)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: p.gold,
        linearTrackColor: p.surfaceHaut,
        circularTrackColor: p.surfaceHaut,
        borderRadius: BorderRadius.circular(99),
      ),

      dividerTheme: DividerThemeData(
        color: p.outline.withAlpha(60),
        thickness: 1,
        space: 1,
      ),

      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        minTileHeight: 56,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textColor: p.encre,
        iconColor: p.texteSecondaire,
      ),

      sliderTheme: SliderThemeData(
        activeTrackColor: p.primary,
        inactiveTrackColor: p.surfaceHaut,
        thumbColor: p.primary,
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return p.onPrimary;
          return p.texteSecondaire;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return p.primary;
          return p.surfaceHaut;
        }),
      ),

      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: p.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        ),
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: p.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        titleTextStyle: text.titleLarge?.copyWith(color: p.encre),
        contentTextStyle: text.bodyMedium?.copyWith(color: p.encre),
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.encre,
        contentTextStyle: text.bodyMedium?.copyWith(color: p.fond),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
