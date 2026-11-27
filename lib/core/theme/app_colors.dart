import 'package:flutter/material.dart';

class ManaraColorPalette {
  const ManaraColorPalette({
    required this.bg,
    required this.surface,
    required this.surfaceHigh,
    required this.ink,
    required this.textSecondary,
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.primaryText,
    required this.gold,
    required this.onGold,
    required this.goldText,
    required this.terracotta,
    required this.onTerracotta,
    required this.error,
    required this.onError,
    required this.outline,
  });

  final Color bg;
  final Color surface;
  final Color surfaceHigh;
  final Color ink;
  final Color textSecondary;
  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color primaryText;
  final Color gold;
  final Color onGold;
  final Color goldText;
  final Color terracotta;
  final Color onTerracotta;
  final Color error;
  final Color onError;
  final Color outline;

  static const light = ManaraColorPalette(
    bg: Color(0xFFF4EBDD),
    surface: Color(0xFFFFFDF8),
    surfaceHigh: Color(0xFFEDE2CF),
    ink: Color(0xFF0B1F20),
    textSecondary: Color(0xFF4F5E5A),
    primary: Color(0xFF1F7A6B),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFD3E8E0),
    onPrimaryContainer: Color(0xFF0F3D3E),
    primaryText: Color(0xFF176356),
    gold: Color(0xFFD9A441),
    onGold: Color(0xFF0B1F20),
    goldText: Color(0xFF76560F),
    terracotta: Color(0xFFB5573A),
    onTerracotta: Color(0xFFFFFFFF),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    outline: Color(0xFF7E7360),
  );

  static const dark = ManaraColorPalette(
    bg: Color(0xFF0B1F20),
    surface: Color(0xFF12302F),
    surfaceHigh: Color(0xFF194040),
    ink: Color(0xFFF4EBDD),
    textSecondary: Color(0xFF9FB3AE),
    primary: Color(0xFF3FB59E),
    onPrimary: Color(0xFF0B1F20),
    primaryContainer: Color(0xFF1F5A52),
    onPrimaryContainer: Color(0xFFD3E8E0),
    primaryText: Color(0xFF3FB59E),
    gold: Color(0xFFD9A441),
    onGold: Color(0xFF0B1F20),
    goldText: Color(0xFFE6B85C),
    terracotta: Color(0xFFE08A6A),
    onTerracotta: Color(0xFF0B1F20),
    error: Color(0xFFFF8A80),
    onError: Color(0xFF0B1F20),
    outline: Color(0xFF6C8B86),
  );

  static const reading = ManaraColorPalette(
    bg: Color(0xFFF3E7CE),
    surface: Color(0xFFFAF2DF),
    surfaceHigh: Color(0xFFEBDDBF),
    ink: Color(0xFF2E241A),
    textSecondary: Color(0xFF5A4B38),
    primary: Color(0xFF2B6B5E),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFD6E3D1),
    onPrimaryContainer: Color(0xFF1D4A41),
    primaryText: Color(0xFF245A4E),
    gold: Color(0xFFC8922F),
    onGold: Color(0xFF2E241A),
    goldText: Color(0xFF6B4C0E),
    terracotta: Color(0xFFA94F33),
    onTerracotta: Color(0xFFFFFFFF),
    error: Color(0xFFA8281D),
    onError: Color(0xFFFFFFFF),
    outline: Color(0xFF7A6A52),
  );
}

class ManaraColors extends ThemeExtension<ManaraColors> {
  const ManaraColors({
    required this.gold,
    required this.onGold,
    required this.goldText,
    required this.terracotta,
    required this.onTerracotta,
    required this.textSecondary,
    required this.primaryText,
    required this.surfaceHigh,
  });

  final Color gold;
  final Color onGold;
  final Color goldText;
  final Color terracotta;
  final Color onTerracotta;
  final Color textSecondary;
  final Color primaryText;
  final Color surfaceHigh;

  factory ManaraColors.fromPalette(ManaraColorPalette p) => ManaraColors(
        gold: p.gold,
        onGold: p.onGold,
        goldText: p.goldText,
        terracotta: p.terracotta,
        onTerracotta: p.onTerracotta,
        textSecondary: p.textSecondary,
        primaryText: p.primaryText,
        surfaceHigh: p.surfaceHigh,
      );

  static final light = ManaraColors.fromPalette(ManaraColorPalette.light);
  static final dark = ManaraColors.fromPalette(ManaraColorPalette.dark);
  static final reading = ManaraColors.fromPalette(ManaraColorPalette.reading);

  @override
  ManaraColors copyWith({
    Color? gold,
    Color? onGold,
    Color? goldText,
    Color? terracotta,
    Color? onTerracotta,
    Color? textSecondary,
    Color? primaryText,
    Color? surfaceHigh,
  }) =>
      ManaraColors(
        gold: gold ?? this.gold,
        onGold: onGold ?? this.onGold,
        goldText: goldText ?? this.goldText,
        terracotta: terracotta ?? this.terracotta,
        onTerracotta: onTerracotta ?? this.onTerracotta,
        textSecondary: textSecondary ?? this.textSecondary,
        primaryText: primaryText ?? this.primaryText,
        surfaceHigh: surfaceHigh ?? this.surfaceHigh,
      );

  @override
  ManaraColors lerp(ManaraColors? other, double t) {
    if (other is! ManaraColors) return this;
    return ManaraColors(
      gold: Color.lerp(gold, other.gold, t)!,
      onGold: Color.lerp(onGold, other.onGold, t)!,
      goldText: Color.lerp(goldText, other.goldText, t)!,
      terracotta: Color.lerp(terracotta, other.terracotta, t)!,
      onTerracotta: Color.lerp(onTerracotta, other.onTerracotta, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      primaryText: Color.lerp(primaryText, other.primaryText, t)!,
      surfaceHigh: Color.lerp(surfaceHigh, other.surfaceHigh, t)!,
    );
  }
}
