import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';

class EcranQibla extends StatefulWidget {
  const EcranQibla({super.key});

  @override
  State<EcranQibla> createState() => _EcranQiblaState();
}

class _EcranQiblaState extends State<EcranQibla> {
  double? _capAppareil;
  double? _bearingQibla;
  StreamSubscription<CompassEvent>? _abonnement;
  bool _boussoleDisponible = true;

  @override
  void initState() {
    super.initState();
    _calculerBearing();
    localisation.addListener(_calculerBearing);
    _ecouterBoussole();
  }

  @override
  void dispose() {
    localisation.removeListener(_calculerBearing);
    _abonnement?.cancel();
    super.dispose();
  }

  void _calculerBearing() {
    final pos = localisation.position;
    if (pos == null) return;
    setState(() {
      _bearingQibla = calculPriere.directionQibla(
        latitude: pos.latitude,
        longitude: pos.longitude,
      );
    });
  }

  void _ecouterBoussole() {
    _abonnement = FlutterCompass.events?.listen(
      (event) {
        if (mounted && event.heading != null) {
          setState(() => _capAppareil = event.heading);
        }
      },
      onError: (_) {
        if (mounted) setState(() => _boussoleDisponible = false);
      },
    );
    if (_abonnement == null) {
      _boussoleDisponible = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;

    return Scaffold(
      appBar: AppBar(title: Text(s.priereQibla)),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_bearingQibla != null) ...[
                  SizedBox(
                    width: 280,
                    height: 280,
                    child: CustomPaint(
                      painter: _PeintreQibla(
                        angleQibla: _bearingQibla!,
                        capAppareil: _capAppareil ?? 0,
                        boussoleActive: _boussoleDisponible &&
                            _capAppareil != null,
                        gold: couleurs.gold,
                        primary: theme.colorScheme.primary,
                        secondaire: couleurs.texteSecondaire,
                        surSurface: theme.colorScheme.onSurface,
                        fond: theme.colorScheme.surface,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    s.priereDirectionQibla(
                      _bearingQibla!.toStringAsFixed(0),
                      _directionCardinale(_bearingQibla!),
                    ),
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s.priereInstructionQibla,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: couleurs.texteSecondaire,
                    ),
                  ),
                  if (!_boussoleDisponible) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: couleurs.terracotta.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icone(
                            Icones.info,
                            size: 18,
                            color: couleurs.terracotta,
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              s.priereQiblaNonDisponible,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: couleurs.terracotta,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ] else ...[
                  Icone(Icones.qibla, size: 64, color: couleurs.gold),
                  const SizedBox(height: 16),
                  Text(
                    s.priereQibla,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  if (localisation.chargement)
                    CircularProgressIndicator(
                      color: theme.colorScheme.primary,
                    )
                  else
                    Text(
                      s.priereInstructionQibla,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: couleurs.texteSecondaire,
                      ),
                    ),
                ],
              ],
            ),
          ),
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

class _PeintreQibla extends CustomPainter {
  _PeintreQibla({
    required this.angleQibla,
    required this.capAppareil,
    required this.boussoleActive,
    required this.gold,
    required this.primary,
    required this.secondaire,
    required this.surSurface,
    required this.fond,
  });

  final double angleQibla;
  final double capAppareil;
  final bool boussoleActive;
  final Color gold;
  final Color primary;
  final Color secondaire;
  final Color surSurface;
  final Color fond;

  @override
  void paint(Canvas canvas, Size size) {
    final centre = Offset(size.width / 2, size.height / 2);
    final rayon = size.width / 2 - 12;

    final rotationBase = boussoleActive ? -capAppareil * math.pi / 180 : 0.0;

    canvas.save();
    canvas.translate(centre.dx, centre.dy);
    canvas.rotate(rotationBase);

    // Cercle extérieur
    final cerclePaint = Paint()
      ..color = gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawCircle(Offset.zero, rayon, cerclePaint);

    // Marques cardinales
    final marquePaint = Paint()
      ..color = secondaire.withAlpha(120)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 8; i++) {
      final angle = i * math.pi / 4 - math.pi / 2;
      final interieur = i % 2 == 0 ? rayon - 14 : rayon - 9;
      final p1 = Offset(
        math.cos(angle) * interieur,
        math.sin(angle) * interieur,
      );
      final p2 = Offset(
        math.cos(angle) * rayon,
        math.sin(angle) * rayon,
      );
      canvas.drawLine(p1, p2, marquePaint);
    }

    // Libellés N E S O
    const libelles = ['N', 'E', 'S', 'O'];
    for (var i = 0; i < 4; i++) {
      final angle = i * math.pi / 2 - math.pi / 2;
      final estNord = i == 0;
      final tp = TextPainter(
        text: TextSpan(
          text: libelles[i],
          style: TextStyle(
            color: estNord ? primary : secondaire,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final pos = Offset(
        math.cos(angle) * (rayon - 24) - tp.width / 2,
        math.sin(angle) * (rayon - 24) - tp.height / 2,
      );
      tp.paint(canvas, pos);
    }

    // Aiguille Qibla
    final qiblaRad = (angleQibla - 90) * math.pi / 180;

    final aiguillePaint = Paint()..style = PaintingStyle.fill;
    canvas.save();
    canvas.rotate(qiblaRad);

    // Pointe principale (or)
    aiguillePaint.color = gold;
    final cheminPrincipal = Path()
      ..moveTo(0, -rayon * 0.7)
      ..lineTo(10, 0)
      ..lineTo(-10, 0)
      ..close();
    canvas.drawPath(cheminPrincipal, aiguillePaint);

    // Queue (primary)
    aiguillePaint.color = primary;
    final cheminArriere = Path()
      ..moveTo(0, rayon * 0.5)
      ..lineTo(8, 0)
      ..lineTo(-8, 0)
      ..close();
    canvas.drawPath(cheminArriere, aiguillePaint);

    canvas.restore();

    // Marqueur Kaaba sur le cercle
    final angleMarqueur = qiblaRad - math.pi / 2;
    final posMarqueur = Offset(
      math.cos(angleMarqueur) * (rayon + 2),
      math.sin(angleMarqueur) * (rayon + 2),
    );
    canvas.drawCircle(posMarqueur, 7, Paint()..color = gold);

    final kaabaPaint = Paint()..color = surSurface;
    final cheminKaaba = Path()
      ..moveTo(posMarqueur.dx, posMarqueur.dy - 4)
      ..lineTo(posMarqueur.dx + 3.5, posMarqueur.dy)
      ..lineTo(posMarqueur.dx, posMarqueur.dy + 4)
      ..lineTo(posMarqueur.dx - 3.5, posMarqueur.dy)
      ..close();
    canvas.drawPath(cheminKaaba, kaabaPaint);

    // Centre
    canvas.drawCircle(Offset.zero, 6, Paint()..color = gold);
    canvas.drawCircle(Offset.zero, 3, Paint()..color = fond);

    canvas.restore();
  }

  @override
  bool shouldRepaint(_PeintreQibla oldDelegate) =>
      angleQibla != oldDelegate.angleQibla ||
      capAppareil != oldDelegate.capAppareil;
}
