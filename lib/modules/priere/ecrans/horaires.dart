import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/priere/services/calcul_priere.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';

class VueHoraires extends StatefulWidget {
  const VueHoraires({super.key});

  @override
  State<VueHoraires> createState() => _VueHorairesState();
}

class _VueHorairesState extends State<VueHoraires> {
  final CalculPriere _service = CalculPriere();
  late ResultatHoraires _horaires;
  late double _directionQibla;
  late Timer _timer;

  // TODO(Step 1) : remplacer par le service Localisation
  final double _latitude = 5.3600;
  final double _longitude = -4.0083;
  final String _nomLieu = 'Abidjan, Côte d\'Ivoire';

  MethodeCalcul _methode = MethodeCalcul.ligueIslamiqueMondiale;
  EcoleAsr _ecole = EcoleAsr.standard;

  @override
  void initState() {
    super.initState();
    _recalculer();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() {});
    });
  }

  void _recalculer() {
    _horaires = _service.calculer(
      latitude: _latitude,
      longitude: _longitude,
      date: DateTime.now(),
      methode: _methode,
      ecoleAsr: _ecole,
    );
    _directionQibla = _service.directionQibla(
      latitude: _latitude,
      longitude: _longitude,
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final maintenant = DateTime.now();
    final prochaine = _horaires.prochainePriere(maintenant);

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      children: [
        _construireCarteCompteARebours(s, theme, prochaine, maintenant),
        const SizedBox(height: 16),
        _construireCarteHoraires(s, theme, couleurs, prochaine, maintenant),
        const SizedBox(height: 8),
        _construireLigneLieu(s, theme, couleurs),
        const SizedBox(height: 24),
        _construireSectionQibla(s, theme, couleurs),
        const SizedBox(height: 24),
        _construireCarteReglages(s, theme, couleurs),
      ],
    );
  }

  Widget _construireCarteCompteARebours(
    S s,
    ThemeData theme,
    HorairePriere? prochaine,
    DateTime maintenant,
  ) {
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

    final diff = prochaine.heure.difference(maintenant);
    final heures = diff.inHours;
    final minutes = diff.inMinutes.remainder(60);
    final compteARebours = heures > 0
        ? s.priereCompteAReboursH(heures, minutes.toString().padLeft(2, '0'))
        : s.priereCompteAReboursM(minutes);

    return Card(
      color: theme.colorScheme.primary,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        child: Column(
          children: [
            Text(
              s.priereProchaineDans(_libellePriere(s, prochaine.cle)),
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onPrimary.withAlpha(200),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              compteARebours,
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

  Widget _construireCarteHoraires(
    S s,
    ThemeData theme,
    CouleursManarat couleurs,
    HorairePriere? prochaine,
    DateTime maintenant,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Column(
          children: _horaires.obligatoires.map((entree) {
            final estProchaine = prochaine?.cle == entree.cle;
            final estPassee = entree.heure.isBefore(maintenant) && !estProchaine;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          _libellePriere(s, entree.cle),
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: estProchaine
                                ? theme.colorScheme.primary
                                : estPassee
                                    ? couleurs.texteSecondaire
                                    : theme.colorScheme.onSurface,
                            fontWeight:
                                estProchaine ? FontWeight.w700 : FontWeight.w400,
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
                      color: estProchaine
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

  Widget _construireLigneLieu(S s, ThemeData theme, CouleursManarat couleurs) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4),
      child: Row(
        children: [
          Icone(Icones.location, size: 16, color: couleurs.texteSecondaire),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '$_nomLieu · ${s.priereLocalisationAuto}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: couleurs.texteSecondaire,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _construireSectionQibla(S s, ThemeData theme, CouleursManarat couleurs) {
    final deg = _directionQibla;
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
                painter: _PeintreQibla(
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

  Widget _construireCarteReglages(S s, ThemeData theme, CouleursManarat couleurs) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
        child: Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.priereMethodeCalcul),
              trailing: Text(
                _nomMethode(_methode),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: couleurs.texteSecondaire,
                ),
              ),
              onTap: () => _montrerChoixMethode(s, theme),
            ),
            Divider(color: couleurs.texteSecondaire.withAlpha(40), height: 1),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.priereEcoleAsr),
              trailing: Text(
                _ecole == EcoleAsr.standard
                    ? s.priereEcoleStandard
                    : s.priereEcoleHanafi,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: couleurs.texteSecondaire,
                ),
              ),
              onTap: () => _montrerChoixEcole(s, theme),
            ),
          ],
        ),
      ),
    );
  }

  void _montrerChoixMethode(S s, ThemeData theme) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          maxChildSize: 0.9,
          minChildSize: 0.4,
          expand: false,
          builder: (_, scrollCtrl) {
            return SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      s.priereMethodeCalcul,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      controller: scrollCtrl,
                      children: MethodeCalcul.values.map((m) {
                        return RadioListTile<MethodeCalcul>(
                          value: m,
                          groupValue: _methode,
                          title: Text(_nomMethode(m)),
                          onChanged: (val) {
                            setState(() {
                              _methode = val!;
                              _recalculer();
                            });
                            Navigator.pop(ctx);
                          },
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _montrerChoixEcole(S s, ThemeData theme) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  s.priereEcoleAsr,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              RadioListTile<EcoleAsr>(
                value: EcoleAsr.standard,
                groupValue: _ecole,
                title: Text('${s.priereEcoleStandard} (Shafi\'i, Maliki, Hanbali)'),
                onChanged: (val) {
                  setState(() {
                    _ecole = val!;
                    _recalculer();
                  });
                  Navigator.pop(ctx);
                },
              ),
              RadioListTile<EcoleAsr>(
                value: EcoleAsr.hanafi,
                groupValue: _ecole,
                title: Text(s.priereEcoleHanafi),
                onChanged: (val) {
                  setState(() {
                    _ecole = val!;
                    _recalculer();
                  });
                  Navigator.pop(ctx);
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  String _nomMethode(MethodeCalcul m) {
    switch (m) {
      case MethodeCalcul.ligueIslamiqueMondiale:
        return 'Ligue islamique mondiale';
      case MethodeCalcul.egypte:
        return 'Autorité égyptienne';
      case MethodeCalcul.karachi:
        return 'Université de Karachi';
      case MethodeCalcul.ummAlQura:
        return 'Umm al-Qura (La Mecque)';
      case MethodeCalcul.dubai:
        return 'Dubai';
      case MethodeCalcul.qatar:
        return 'Qatar';
      case MethodeCalcul.koweit:
        return 'Koweït';
      case MethodeCalcul.moonsightingCommittee:
        return 'Moonsighting Committee';
      case MethodeCalcul.singapour:
        return 'Singapour';
      case MethodeCalcul.turquie:
        return 'Turquie (Diyanet)';
      case MethodeCalcul.teheran:
        return 'Institut géophysique de Téhéran';
      case MethodeCalcul.ameriqueNord:
        return 'ISNA (Amérique du Nord)';
    }
  }

  String _libellePriere(S s, String cle) {
    switch (cle) {
      case 'fajr':
        return s.priereFajr;
      case 'dhuhr':
        return s.priereDhuhr;
      case 'asr':
        return s.priereAsr;
      case 'maghrib':
        return s.priereMaghrib;
      case 'isha':
        return s.priereIsha;
      default:
        return cle;
    }
  }

  String _formaterHeure(DateTime heure) {
    return '${heure.hour.toString().padLeft(2, '0')}:${heure.minute.toString().padLeft(2, '0')}';
  }

  String _directionCardinale(double degres) {
    const directions = ['N', 'N-E', 'E', 'S-E', 'S', 'S-O', 'O', 'N-O'];
    final index = ((degres + 22.5) % 360 / 45).floor();
    return directions[index];
  }
}

class _PeintreQibla extends CustomPainter {
  _PeintreQibla({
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
    aiguillePaint.color = gold;
    canvas.save();
    canvas.translate(centre.dx, centre.dy);
    canvas.rotate(qiblaRad);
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
    final marqueurPaint = Paint()..color = gold;
    canvas.drawCircle(posMarqueur, 6, marqueurPaint);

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
  bool shouldRepaint(_PeintreQibla oldDelegate) =>
      angleQibla != oldDelegate.angleQibla;
}
