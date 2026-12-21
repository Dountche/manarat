import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../coeur/l10n/app_localizations.dart';
import '../../../coeur/theme/couleurs.dart';
import '../../../coeur/theme/theme.dart';

/// Écran de lancement animé, posé au-dessus de l'appli à chaque démarrage à
/// froid. Il prend le relais du splash natif (même fond vert nuit, même
/// logo), anime le logo et le texte, puis s'efface sur l'écran demandé, déjà
/// construit dessous : aucune attente en plus du temps de l'animation.
class LancementAnime extends StatefulWidget {
  const LancementAnime({super.key, required this.child, this.actif = true});

  final Widget child;

  /// Faux dans les tests qui n'en ont pas besoin.
  final bool actif;

  /// Animation du logo et du texte, puis fondu de sortie.
  static const dureeAnimation = Duration(milliseconds: 900);
  static const dureeSortie = Duration(milliseconds: 250);

  @override
  State<LancementAnime> createState() => _LancementAnimeState();
}

class _LancementAnimeState extends State<LancementAnime>
    with TickerProviderStateMixin {
  late final AnimationController _entree = AnimationController(
    vsync: this,
    duration: LancementAnime.dureeAnimation,
  );
  late final AnimationController _sortie = AnimationController(
    vsync: this,
    duration: LancementAnime.dureeSortie,
  );
  late bool _visible = widget.actif;
  bool _demarre = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_visible || _demarre) return;
    _demarre = true;
    // Animations réduites (réglage d'accessibilité) : image fixe, brève.
    if (MediaQuery.disableAnimationsOf(context)) _entree.value = 1;
    _entree.forward().whenComplete(() {
      if (!mounted) return;
      _sortie.forward().whenComplete(() {
        if (mounted) setState(() => _visible = false);
      });
    });
  }

  @override
  void dispose() {
    _entree.dispose();
    _sortie.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) return widget.child;
    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,
        FadeTransition(
          opacity: ReverseAnimation(_sortie),
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: ThemeManarat.barresSysteme(Brightness.dark),
            // Bloque les touchers pendant le lancement.
            child: AbsorbPointer(child: EcranLancement(animation: _entree)),
          ),
        ),
      ],
    );
  }
}

/// Fond vert nuit, logo, nom, promesse et engagements (maquette « Écran de
/// lancement »). [animation] va de 0 à 1 ; à 1, l'écran est complet.
class EcranLancement extends StatelessWidget {
  const EcranLancement({super.key, required this.animation});

  final Animation<double> animation;

  static const tailleTuile = 92.0;

  /// Moitié de la hauteur du texte sous le logo : au départ, le logo est au
  /// centre de l'écran comme dans le splash natif.
  static const decalageInitial = 56.0;

  Animation<double> _intervalle(
    double debut,
    double fin, [
    Curve courbe = Curves.easeOutCubic,
  ]) => CurvedAnimation(
    parent: animation,
    curve: Interval(debut, fin, curve: courbe),
  );

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final couleurs = Theme.of(context).extension<CouleursManarat>()!;
    final textes = Theme.of(context).textTheme;

    // Le logo part de la taille et de la place de celui du splash natif
    // d'Android 12+ (au centre, ≈ 1,3 ×), puis se pose dans sa tuile.
    final echelleLogo = Tween(
      begin: 1.3,
      end: 1.0,
    ).animate(_intervalle(0, 0.55));
    final montee = Tween(
      begin: decalageInitial,
      end: 0.0,
    ).animate(_intervalle(0.1, 0.6));
    final tuile = _intervalle(0, 0.4);
    final halo = _intervalle(0.15, 0.75, Curves.easeOut);

    Widget apparition(Widget enfant, double debut) {
      final a = _intervalle(debut, (debut + 0.4).clamp(0, 1));
      return FadeTransition(
        opacity: a,
        child: SlideTransition(
          position: Tween(
            begin: const Offset(0, 0.4),
            end: Offset.zero,
          ).animate(a),
          child: enfant,
        ),
      );
    }

    return Semantics(
      label: s.nomApp,
      container: true,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: CouleursManarat.gradientLancement,
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 24,
                vertical: 16,
              ),
              child: ExcludeSemantics(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedBuilder(
                      animation: montee,
                      builder: (context, enfant) => Transform.translate(
                        offset: Offset(0, montee.value),
                        child: enfant,
                      ),
                      child: SizedBox.square(
                        dimension: tailleTuile * 1.6,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Halo or : un point de lumière qui s'ouvre puis s'éteint.
                            AnimatedBuilder(
                              animation: halo,
                              builder: (context, _) {
                                final t = halo.value;
                                return Opacity(
                                  opacity:
                                      (t < 0.5 ? t * 2 : (1 - t) * 2).clamp(
                                        0,
                                        1,
                                      ) *
                                      0.45,
                                  child: Container(
                                    width: tailleTuile * (0.2 + 1.4 * t),
                                    height: tailleTuile * (0.2 + 1.4 * t),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: RadialGradient(
                                        colors: [
                                          couleurs.gold,
                                          couleurs.gold.withValues(alpha: 0),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                            ScaleTransition(
                              scale: echelleLogo,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  FadeTransition(
                                    opacity: tuile,
                                    child: Container(
                                      width: tailleTuile,
                                      height: tailleTuile,
                                      decoration: BoxDecoration(
                                        gradient:
                                            CouleursManarat.gradientTuileLogo,
                                        borderRadius: BorderRadius.circular(
                                          tailleTuile * 28 / 120,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SvgPicture.asset(
                                    'assets/logo/manara_mark_dark_bg.svg',
                                    width: tailleTuile,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    apparition(
                      Text(
                        s.nomApp,
                        textAlign: TextAlign.center,
                        style: textes.headlineMedium?.copyWith(
                          fontFamily: 'Fraunces',
                          fontWeight: FontWeight.w700,
                          fontSize: 28,
                          color: CouleursManarat.surLancement,
                        ),
                      ),
                      0.3,
                    ),
                    const SizedBox(height: 6),
                    apparition(
                      Text(
                        s.lancementPromesse,
                        textAlign: TextAlign.center,
                        style: textes.bodyLarge?.copyWith(
                          color: CouleursManarat.surLancement.withValues(
                            alpha: 0.85,
                          ),
                        ),
                      ),
                      0.42,
                    ),
                    const SizedBox(height: 30),
                    apparition(
                      Text(
                        s.lancementEngagements,
                        textAlign: TextAlign.center,
                        style: textes.labelMedium?.copyWith(
                          fontSize: 12,
                          color: couleurs.gold,
                        ),
                      ),
                      0.55,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
