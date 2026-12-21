import 'package:material_ui/material_ui.dart';

class PaletteManarat {
  const PaletteManarat({
    required this.fond,
    required this.surface,
    required this.surfaceHaut,
    required this.encre,
    required this.texteSecondaire,
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.texteMarque,
    required this.gold,
    required this.onGold,
    required this.texteOr,
    required this.terracotta,
    required this.onTerracotta,
    required this.error,
    required this.onError,
    required this.outline,
    this.contrasteEleve = false,
  });

  final Color fond;
  final Color surface;
  final Color surfaceHaut;
  final Color encre;
  final Color texteSecondaire;
  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color texteMarque;
  final Color gold;
  final Color onGold;
  final Color texteOr;
  final Color terracotta;
  final Color onTerracotta;
  final Color error;
  final Color onError;
  final Color outline;
  final bool contrasteEleve;

  static const clair = PaletteManarat(
    fond: Color(0xFFF4EBDD),
    surface: Color(0xFFFFFDF8),
    surfaceHaut: Color(0xFFEDE2CF),
    encre: Color(0xFF0B1F20),
    texteSecondaire: Color(0xFF4F5E5A),
    primary: Color(0xFF1F7A6B),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFD3E8E0),
    onPrimaryContainer: Color(0xFF0F3D3E),
    texteMarque: Color(0xFF176356),
    gold: Color(0xFFD9A441),
    onGold: Color(0xFF0B1F20),
    texteOr: Color(0xFF76560F),
    terracotta: Color(0xFFB5573A),
    onTerracotta: Color(0xFFFFFFFF),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    outline: Color(0xFF7E7360),
  );

  static const sombre = PaletteManarat(
    fond: Color(0xFF0B1F20),
    surface: Color(0xFF12302F),
    surfaceHaut: Color(0xFF194040),
    encre: Color(0xFFF4EBDD),
    texteSecondaire: Color(0xFF9FB3AE),
    primary: Color(0xFF3FB59E),
    onPrimary: Color(0xFF0B1F20),
    primaryContainer: Color(0xFF1F5A52),
    onPrimaryContainer: Color(0xFFD3E8E0),
    texteMarque: Color(0xFF3FB59E),
    gold: Color(0xFFD9A441),
    onGold: Color(0xFF0B1F20),
    texteOr: Color(0xFFE6B85C),
    terracotta: Color(0xFFE08A6A),
    onTerracotta: Color(0xFF0B1F20),
    error: Color(0xFFFF8A80),
    onError: Color(0xFF0B1F20),
    outline: Color(0xFF6C8B86),
  );

  static const lecture = PaletteManarat(
    fond: Color(0xFFF3E7CE),
    surface: Color(0xFFFAF2DF),
    surfaceHaut: Color(0xFFEBDDBF),
    encre: Color(0xFF2E241A),
    texteSecondaire: Color(0xFF5A4B38),
    primary: Color(0xFF2B6B5E),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFD6E3D1),
    onPrimaryContainer: Color(0xFF1D4A41),
    texteMarque: Color(0xFF245A4E),
    gold: Color(0xFFC8922F),
    onGold: Color(0xFF2E241A),
    texteOr: Color(0xFF6B4C0E),
    terracotta: Color(0xFFA94F33),
    onTerracotta: Color(0xFFFFFFFF),
    error: Color(0xFFA8281D),
    onError: Color(0xFFFFFFFF),
    outline: Color(0xFF7A6A52),
  );

  // Contraste élevé (validé) : texte ≥ 7:1, éléments d'interface ≥ 3:1.
  static const clairContraste = PaletteManarat(
    fond: Color(0xFFF4EBDD),
    surface: Color(0xFFFFFFFF),
    surfaceHaut: Color(0xFFEDE2CF),
    encre: Color(0xFF000000),
    texteSecondaire: Color(0xFF2B3634),
    primary: Color(0xFF0F4D43),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFD3E8E0),
    onPrimaryContainer: Color(0xFF0A2F2A),
    texteMarque: Color(0xFF0F4D43),
    gold: Color(0xFF684A0D),
    onGold: Color(0xFFFFFFFF),
    texteOr: Color(0xFF4F3808),
    terracotta: Color(0xFF7A2E17),
    onTerracotta: Color(0xFFFFFFFF),
    error: Color(0xFF8C1D17),
    onError: Color(0xFFFFFFFF),
    outline: Color(0xFF4A4234),
    contrasteEleve: true,
  );

  static const sombreContraste = PaletteManarat(
    fond: Color(0xFF000F10),
    surface: Color(0xFF0B1F20),
    surfaceHaut: Color(0xFF12302F),
    encre: Color(0xFFFFFFFF),
    texteSecondaire: Color(0xFFD0DDD9),
    primary: Color(0xFF7FE0CB),
    onPrimary: Color(0xFF000F10),
    primaryContainer: Color(0xFF12443D),
    onPrimaryContainer: Color(0xFFE6F4EF),
    texteMarque: Color(0xFF7FE0CB),
    gold: Color(0xFFF0C878),
    onGold: Color(0xFF000F10),
    texteOr: Color(0xFFF0C878),
    terracotta: Color(0xFFF5B39A),
    onTerracotta: Color(0xFF000F10),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF000F10),
    outline: Color(0xFFA9C2BC),
    contrasteEleve: true,
  );

  static const lectureContraste = PaletteManarat(
    fond: Color(0xFFF3E7CE),
    surface: Color(0xFFFFF9EC),
    surfaceHaut: Color(0xFFEBDDBF),
    encre: Color(0xFF120D07),
    texteSecondaire: Color(0xFF3A2F21),
    primary: Color(0xFF174238),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFD6E3D1),
    onPrimaryContainer: Color(0xFF0F2F28),
    texteMarque: Color(0xFF174238),
    gold: Color(0xFF6E4E0E),
    onGold: Color(0xFFFFFFFF),
    texteOr: Color(0xFF4A3407),
    terracotta: Color(0xFF6E2B16),
    onTerracotta: Color(0xFFFFFFFF),
    error: Color(0xFF821C14),
    onError: Color(0xFFFFFFFF),
    outline: Color(0xFF4C4130),
    contrasteEleve: true,
  );
}

class CouleursManarat extends ThemeExtension<CouleursManarat> {
  const CouleursManarat({
    required this.surface,
    required this.gold,
    required this.onGold,
    required this.texteOr,
    required this.terracotta,
    required this.onTerracotta,
    required this.texteSecondaire,
    required this.texteMarque,
    required this.surfaceHaut,
    required this.gradientHero,
    required this.surGradientHero,
  });

  final Color surface;
  final Color gold;
  final Color onGold;
  final Color texteOr;
  final Color terracotta;
  final Color onTerracotta;
  final Color texteSecondaire;
  final Color texteMarque;
  final Color surfaceHaut;
  final LinearGradient gradientHero;
  final Color surGradientHero;

  static const _gradientMarque = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0F3D3E), Color(0xFF1F7A6B)],
  );

  /// Écran de lancement (identique dans tous les thèmes, comme le splash
  /// natif #0F3D3E) : vert nuit vers l'encre, 160° comme la maquette.
  static const gradientLancement = LinearGradient(
    begin: Alignment(-0.34, -0.94),
    end: Alignment(0.34, 0.94),
    colors: [Color(0xFF0F3D3E), Color(0xFF0B1F20)],
  );

  /// Tuile du logo sur l'écran de lancement.
  static const gradientTuileLogo = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1F7A6B), Color(0xFF0B2B2C)],
  );

  /// Texte sur l'écran de lancement (sable) ; l'or reste [gold].
  static const surLancement = Color(0xFFF4EBDD);

  /// Plus sombre : le texte clair y garde au moins 7:1.
  static const _gradientContraste = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0A2B2C), Color(0xFF0F4D43)],
  );

  factory CouleursManarat.depuisPalette(PaletteManarat p) => CouleursManarat(
        surface: p.surface,
        gold: p.gold,
        onGold: p.onGold,
        texteOr: p.texteOr,
        terracotta: p.terracotta,
        onTerracotta: p.onTerracotta,
        texteSecondaire: p.texteSecondaire,
        texteMarque: p.texteMarque,
        surfaceHaut: p.surfaceHaut,
        gradientHero: p.contrasteEleve ? _gradientContraste : _gradientMarque,
        surGradientHero: p.contrasteEleve ? const Color(0xFFFFFFFF) : const Color(0xFFF4EBDD),
      );

  static final clair = CouleursManarat.depuisPalette(PaletteManarat.clair);
  static final sombre = CouleursManarat.depuisPalette(PaletteManarat.sombre);
  static final lecture = CouleursManarat.depuisPalette(PaletteManarat.lecture);

  @override
  CouleursManarat copyWith({
    Color? surface,
    Color? gold,
    Color? onGold,
    Color? texteOr,
    Color? terracotta,
    Color? onTerracotta,
    Color? texteSecondaire,
    Color? texteMarque,
    Color? surfaceHaut,
    LinearGradient? gradientHero,
    Color? surGradientHero,
  }) =>
      CouleursManarat(
        surface: surface ?? this.surface,
        gold: gold ?? this.gold,
        onGold: onGold ?? this.onGold,
        texteOr: texteOr ?? this.texteOr,
        terracotta: terracotta ?? this.terracotta,
        onTerracotta: onTerracotta ?? this.onTerracotta,
        texteSecondaire: texteSecondaire ?? this.texteSecondaire,
        texteMarque: texteMarque ?? this.texteMarque,
        surfaceHaut: surfaceHaut ?? this.surfaceHaut,
        gradientHero: gradientHero ?? this.gradientHero,
        surGradientHero: surGradientHero ?? this.surGradientHero,
      );

  @override
  CouleursManarat lerp(CouleursManarat? other, double t) {
    if (other is! CouleursManarat) return this;
    return CouleursManarat(
      surface: Color.lerp(surface, other.surface, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      onGold: Color.lerp(onGold, other.onGold, t)!,
      texteOr: Color.lerp(texteOr, other.texteOr, t)!,
      terracotta: Color.lerp(terracotta, other.terracotta, t)!,
      onTerracotta: Color.lerp(onTerracotta, other.onTerracotta, t)!,
      texteSecondaire: Color.lerp(texteSecondaire, other.texteSecondaire, t)!,
      texteMarque: Color.lerp(texteMarque, other.texteMarque, t)!,
      surfaceHaut: Color.lerp(surfaceHaut, other.surfaceHaut, t)!,
      gradientHero: LinearGradient.lerp(gradientHero, other.gradientHero, t)!,
      surGradientHero: Color.lerp(surGradientHero, other.surGradientHero, t)!,
    );
  }
}
