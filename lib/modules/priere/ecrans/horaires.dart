import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:geolocator/geolocator.dart';
import 'package:manarat/modules/accueil/services/localisation.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';

class VueHoraires extends StatefulWidget {
  const VueHoraires({super.key});

  @override
  State<VueHoraires> createState() => _VueHorairesState();
}

class _VueHorairesState extends State<VueHoraires> {
  @override
  void initState() {
    super.initState();
    if (localisation.etat == EtatLocalisation.jamaisDemandee) {
      localisation.localiserAuto(reglages: reglages);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;

    return ListenableBuilder(
      listenable: Listenable.merge([serviceHoraires, localisation]),
      builder: (context, _) {
        return ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            _CarteCompteARebours(s: s, couleurs: couleurs, theme: theme),
            const SizedBox(height: 16),
            _EtatLocalisationBandeau(s: s, theme: theme, couleurs: couleurs),
            _ListeHoraires(s: s, theme: theme, couleurs: couleurs),
            const SizedBox(height: 8),
            _LigneLieu(
              s: s,
              theme: theme,
              couleurs: couleurs,
              auToucherReglages: () => context.push('/priere/reglages-adhan'),
            ),
            const SizedBox(height: 24),
            _SectionQibla(s: s, theme: theme, couleurs: couleurs),
            const SizedBox(height: 24),
            _CarteReglagesResume(s: s, theme: theme, couleurs: couleurs),
          ],
        );
      },
    );
  }
}

class _CarteCompteARebours extends StatelessWidget {
  const _CarteCompteARebours({
    required this.s,
    required this.couleurs,
    required this.theme,
  });

  final S s;
  final CouleursManarat couleurs;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final prochaine = serviceHoraires.prochaine;
    final compteARebours = serviceHoraires.compteARebours;

    String texteCompteARebours = '';
    if (compteARebours != null) {
      final heures = compteARebours.inHours;
      final minutes = compteARebours.inMinutes.remainder(60).abs();
      if (heures > 0) {
        texteCompteARebours = s.priereCompteAReboursH(heures, minutes.toString().padLeft(2, '0'));
      } else {
        texteCompteARebours = s.priereCompteAReboursM(minutes.clamp(1, 59));
      }
    }

    final horaires = serviceHoraires.horaires;

    if (horaires == null) {
      return Card(
        color: theme.colorScheme.primary,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          child: Center(
            child: localisation.chargement
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: theme.colorScheme.onPrimary,
                    ),
                  )
                : Text(
                    s.priereLocalisationAuto,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onPrimary,
                    ),
                  ),
          ),
        ),
      );
    }

    if (prochaine == null) {
      return Card(
        color: theme.colorScheme.primary,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          child: Center(
            child: Text(
              s.priereToutesPassees,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onPrimary,
              ),
            ),
          ),
        ),
      );
    }

    return Card(
      color: theme.colorScheme.primary,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        child: Column(
          children: [
            Text(
              s.priereProchaineDans(_nomPriere(s, prochaine.cle)),
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onPrimary.withAlpha(200),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              texteCompteARebours,
              style: theme.textTheme.headlineLarge?.copyWith(
                color: theme.colorScheme.onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EtatLocalisationBandeau extends StatelessWidget {
  const _EtatLocalisationBandeau({
    required this.s,
    required this.theme,
    required this.couleurs,
  });

  final S s;
  final ThemeData theme;
  final CouleursManarat couleurs;

  @override
  Widget build(BuildContext context) {
    final etat = localisation.etat;
    if (etat == EtatLocalisation.disponible ||
        etat == EtatLocalisation.jamaisDemandee) {
      return const SizedBox.shrink();
    }

    String message;
    IconData icone;
    VoidCallback action;

    switch (etat) {
      case EtatLocalisation.recherche:
        return const SizedBox.shrink();
      case EtatLocalisation.refusee:
        message = 'Permission de localisation refusée';
        icone = Icons.location_off;
        action = () => localisation.localiserAuto(reglages: reglages);
      case EtatLocalisation.refuseeDefinitivement:
        message = 'Localisation bloquée — ouvre les réglages';
        icone = Icons.settings;
        action = () => GeolocatorPlatform.instance.openAppSettings();
      case EtatLocalisation.gpsCoup:
        message = 'GPS désactivé — active-le dans les réglages rapides';
        icone = Icons.gps_off;
        action = () => GeolocatorPlatform.instance.openLocationSettings();
      case EtatLocalisation.echec:
        message = 'Échec de localisation';
        icone = Icons.error_outline;
        action = () => localisation.localiserAuto(reglages: reglages);
      default:
        return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: couleurs.terracotta.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: action,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(icone, size: 20, color: couleurs.terracotta),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    message,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: couleurs.terracotta,
                    ),
                  ),
                ),
                Icon(Icons.chevron_right, size: 20, color: couleurs.terracotta),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ListeHoraires extends StatelessWidget {
  const _ListeHoraires({
    required this.s,
    required this.theme,
    required this.couleurs,
  });

  final S s;
  final ThemeData theme;
  final CouleursManarat couleurs;

  @override
  Widget build(BuildContext context) {
    final horaires = serviceHoraires.horaires;

    if (horaires == null) {
      const cles = ['fajr', 'chourouq', 'dhuhr', 'asr', 'maghrib', 'isha'];
      return Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: Column(
            children: cles.map((cle) {
              final estChourouq = cle == 'chourouq';
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    if (!estChourouq)
                      _iconeParPriere(cle, false, false),
                    if (estChourouq) const SizedBox(width: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        estChourouq
                            ? s.priereChourouqNote
                            : _nomPriere(s, cle),
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: couleurs.texteSecondaire,
                          fontStyle: estChourouq ? FontStyle.italic : FontStyle.normal,
                        ),
                      ),
                    ),
                    Text(
                      '--:--',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: couleurs.texteSecondaire,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      );
    }

    final prochaine = serviceHoraires.prochaine;
    final maintenant = serviceHoraires.horloge();

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Column(
          children: horaires.toutesAvecChourouq.map((entree) {
            final estChourouq = entree.cle == 'chourouq';
            final estProchaine = prochaine?.cle == entree.cle;
            final estPassee = entree.heure.isBefore(maintenant) && !estProchaine;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  if (!estChourouq)
                    _iconeParPriere(entree.cle, estProchaine, estPassee),
                  if (estChourouq) const SizedBox(width: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          estChourouq
                              ? s.priereChourouqNote
                              : _nomPriere(s, entree.cle),
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: estChourouq
                                ? couleurs.texteSecondaire
                                : estProchaine
                                    ? theme.colorScheme.primary
                                    : estPassee
                                        ? couleurs.texteSecondaire
                                        : theme.colorScheme.onSurface,
                            fontWeight: estProchaine
                                ? FontWeight.w700
                                : FontWeight.w400,
                            fontStyle: estChourouq
                                ? FontStyle.italic
                                : FontStyle.normal,
                          ),
                        ),
                        if (estProchaine) ...[
                          const SizedBox(width: 6),
                          Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Text(
                    _formaterHeure(entree.heure),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: estChourouq
                          ? couleurs.texteSecondaire
                          : estProchaine
                              ? theme.colorScheme.primary
                              : estPassee
                                  ? couleurs.texteSecondaire
                                  : theme.colorScheme.onSurface,
                      fontWeight: estProchaine ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _iconeParPriere(String cle, bool actif, bool passe) {
    final icone = switch (cle) {
      'fajr' => Icones.prayerFajr,
      'dhuhr' => Icones.prayerDhuhr,
      'asr' => Icones.prayerAsr,
      'maghrib' => Icones.prayerMaghrib,
      'isha' => Icones.prayerIsha,
      _ => Icones.navPrayer,
    };
    return Icone(
      icone,
      size: 20,
      color: actif
          ? theme.colorScheme.primary
          : passe
              ? couleurs.texteSecondaire
              : theme.colorScheme.onSurface.withValues(alpha: 0.7),
    );
  }
}

class _LigneLieu extends StatelessWidget {
  const _LigneLieu({
    required this.s,
    required this.theme,
    required this.couleurs,
    required this.auToucherReglages,
  });

  final S s;
  final ThemeData theme;
  final CouleursManarat couleurs;
  final VoidCallback auToucherReglages;

  @override
  Widget build(BuildContext context) {
    final pos = localisation.position;
    final nomLieu = pos?.nomAffiche ?? '…';

    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4),
      child: Row(
        children: [
          Icone(Icones.location, size: 16, color: couleurs.texteSecondaire),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              nomLieu,
              style: theme.textTheme.bodySmall?.copyWith(
                color: couleurs.texteSecondaire,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '·',
            style: theme.textTheme.bodySmall?.copyWith(
              color: couleurs.texteSecondaire,
            ),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: auToucherReglages,
            child: Text(
              s.priereReglages,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionQibla extends StatelessWidget {
  const _SectionQibla({
    required this.s,
    required this.theme,
    required this.couleurs,
  });

  final S s;
  final ThemeData theme;
  final CouleursManarat couleurs;

  @override
  Widget build(BuildContext context) {
    final pos = localisation.position;
    if (pos == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                s.priereQibla,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              Icone(
                Icones.qibla,
                size: 48,
                color: couleurs.texteSecondaire.withAlpha(100),
              ),
              const SizedBox(height: 8),
              Text(
                s.priereLocalisationAuto,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: couleurs.texteSecondaire,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final deg = calculPriere.directionQibla(
      latitude: pos.latitude,
      longitude: pos.longitude,
    );
    final direction = _directionCardinale(deg);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              s.priereQibla,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 200,
              height: 200,
              child: CustomPaint(
                painter: _PeintreQiblaInline(
                  angleQibla: deg,
                  gold: couleurs.gold,
                  primary: theme.colorScheme.primary,
                  secondaire: couleurs.texteSecondaire,
                  surSurface: theme.colorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              s.priereDirectionQibla(deg.toStringAsFixed(0), direction),
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              s.priereInstructionQibla,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: couleurs.texteSecondaire,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _directionCardinale(double degres) {
    const directions = ['N', 'N-E', 'E', 'S-E', 'S', 'S-O', 'O', 'N-O'];
    final index = ((degres + 22.5) % 360 / 45).floor();
    return directions[index];
  }
}

class _PeintreQiblaInline extends CustomPainter {
  _PeintreQiblaInline({
    required this.angleQibla,
    required this.gold,
    required this.primary,
    required this.secondaire,
    required this.surSurface,
  });

  final double angleQibla;
  final Color gold;
  final Color primary;
  final Color secondaire;
  final Color surSurface;

  @override
  void paint(Canvas canvas, Size size) {
    final centre = Offset(size.width / 2, size.height / 2);
    final rayon = size.width / 2 - 8;

    final cerclePaint = Paint()
      ..color = gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawCircle(centre, rayon, cerclePaint);

    final marquePaint = Paint()
      ..color = secondaire.withAlpha(120)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 8; i++) {
      final angle = i * math.pi / 4 - math.pi / 2;
      final interieur = i % 2 == 0 ? rayon - 12 : rayon - 8;
      final p1 = Offset(
        centre.dx + math.cos(angle) * interieur,
        centre.dy + math.sin(angle) * interieur,
      );
      final p2 = Offset(
        centre.dx + math.cos(angle) * rayon,
        centre.dy + math.sin(angle) * rayon,
      );
      canvas.drawLine(p1, p2, marquePaint);
    }

    const libelles = ['N', 'E', 'S', 'O'];
    for (var i = 0; i < 4; i++) {
      final angle = i * math.pi / 2 - math.pi / 2;
      final tp = TextPainter(
        text: TextSpan(
          text: libelles[i],
          style: TextStyle(
            color: secondaire,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final pos = Offset(
        centre.dx + math.cos(angle) * (rayon - 22) - tp.width / 2,
        centre.dy + math.sin(angle) * (rayon - 22) - tp.height / 2,
      );
      tp.paint(canvas, pos);
    }

    final qiblaRad = (angleQibla - 90) * math.pi / 180;
    final aiguillePaint = Paint()..style = PaintingStyle.fill;

    canvas.save();
    canvas.translate(centre.dx, centre.dy);
    canvas.rotate(qiblaRad);

    aiguillePaint.color = gold;
    final cheminPrincipal = Path()
      ..moveTo(0, -rayon * 0.7)
      ..lineTo(10, 0)
      ..lineTo(-10, 0)
      ..close();
    canvas.drawPath(cheminPrincipal, aiguillePaint);

    aiguillePaint.color = primary;
    final cheminArriere = Path()
      ..moveTo(0, rayon * 0.7)
      ..lineTo(8, 0)
      ..lineTo(-8, 0)
      ..close();
    canvas.drawPath(cheminArriere, aiguillePaint);

    canvas.restore();

    final angleMarqueur = qiblaRad;
    final posMarqueur = Offset(
      centre.dx + math.cos(angleMarqueur) * (rayon + 2),
      centre.dy + math.sin(angleMarqueur) * (rayon + 2),
    );
    canvas.drawCircle(posMarqueur, 6, Paint()..color = gold);

    final kaabaPaint = Paint()..color = surSurface;
    final cheminKaaba = Path()
      ..moveTo(posMarqueur.dx, posMarqueur.dy - 4)
      ..lineTo(posMarqueur.dx + 3, posMarqueur.dy)
      ..lineTo(posMarqueur.dx, posMarqueur.dy + 4)
      ..lineTo(posMarqueur.dx - 3, posMarqueur.dy)
      ..close();
    canvas.drawPath(cheminKaaba, kaabaPaint);

    canvas.drawCircle(centre, 5, Paint()..color = gold);
  }

  @override
  bool shouldRepaint(_PeintreQiblaInline oldDelegate) =>
      angleQibla != oldDelegate.angleQibla;
}

class _CarteReglagesResume extends StatelessWidget {
  const _CarteReglagesResume({
    required this.s,
    required this.theme,
    required this.couleurs,
  });

  final S s;
  final ThemeData theme;
  final CouleursManarat couleurs;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
        child: Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.priereMethodeCalcul),
              trailing: Text(
                _nomMethode(reglages.methodeCalcul),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: couleurs.texteSecondaire,
                ),
              ),
              onTap: () => context.push('/priere/reglages-adhan'),
            ),
            Divider(color: couleurs.texteSecondaire.withAlpha(40), height: 1),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.priereEcoleAsr),
              trailing: Text(
                reglages.ecoleAsr == EcoleAsr.standard
                    ? s.priereEcoleStandard
                    : s.priereEcoleHanafi,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: couleurs.texteSecondaire,
                ),
              ),
              onTap: () => context.push('/priere/reglages-adhan'),
            ),
          ],
        ),
      ),
    );
  }

  String _nomMethode(MethodeCalcul m) {
    return switch (m) {
      MethodeCalcul.ligueIslamiqueMondiale => 'Ligue islamique mondiale',
      MethodeCalcul.egypte => 'Autorité égyptienne',
      MethodeCalcul.karachi => 'Université de Karachi',
      MethodeCalcul.ummAlQura => 'Umm al-Qura (La Mecque)',
      MethodeCalcul.dubai => 'Dubai',
      MethodeCalcul.qatar => 'Qatar',
      MethodeCalcul.koweit => 'Koweït',
      MethodeCalcul.moonsightingCommittee => 'Moonsighting Committee',
      MethodeCalcul.singapour => 'Singapour',
      MethodeCalcul.turquie => 'Turquie (Diyanet)',
      MethodeCalcul.teheran => 'Institut géophysique de Téhéran',
      MethodeCalcul.ameriqueNord => 'ISNA (Amérique du Nord)',
    };
  }
}

String _nomPriere(S s, String cle) {
  return switch (cle) {
    'fajr' => s.priereFajr,
    'dhuhr' => s.priereDhuhr,
    'asr' => s.priereAsr,
    'maghrib' => s.priereMaghrib,
    'isha' => s.priereIsha,
    _ => cle,
  };
}

String _formaterHeure(DateTime heure) {
  return '${heure.hour.toString().padLeft(2, '0')}:${heure.minute.toString().padLeft(2, '0')}';
}

