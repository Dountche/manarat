import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';

/// Cadran de la Qibla. Statique (cap 0, nord en haut) dans l'onglet Prière ;
/// en direct sur l'écran Qibla : le disque tourne avec le téléphone et le
/// repère fixe en haut indique la direction du téléphone.
class CadranQibla extends StatelessWidget {
  const CadranQibla({
    super.key,
    required this.directionQibla,
    this.cap = 0,
    this.repereFixe = false,
    this.aligne = false,
    this.taille = 200,
  });

  /// Azimut vrai de la Kaaba, en degrés depuis le nord.
  final double directionQibla;

  /// Cap vrai du téléphone, en degrés.
  final double cap;
  final bool repereFixe;
  final bool aligne;
  final double taille;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    return SizedBox.square(
      dimension: taille,
      child: CustomPaint(
        painter: _PeintreCadran(
          directionQibla: directionQibla,
          cap: cap,
          repereFixe: repereFixe,
          aligne: aligne,
          gold: couleurs.gold,
          primary: theme.colorScheme.primary,
          secondaire: couleurs.texteSecondaire,
          surSurface: theme.colorScheme.onSurface,
          fond: theme.colorScheme.surface,
          libelles: [s.abrevNord, s.abrevEst, s.abrevSud, s.abrevOuest],
          styleLibelles: theme.textTheme.labelMedium ?? const TextStyle(),
        ),
      ),
    );
  }
}

class _PeintreCadran extends CustomPainter {
  _PeintreCadran({
    required this.directionQibla,
    required this.cap,
    required this.repereFixe,
    required this.aligne,
    required this.gold,
    required this.primary,
    required this.secondaire,
    required this.surSurface,
    required this.fond,
    required this.libelles,
    required this.styleLibelles,
  });

  final double directionQibla;
  final double cap;
  final bool repereFixe;
  final bool aligne;
  final Color gold;
  final Color primary;
  final Color secondaire;
  final Color surSurface;
  final Color fond;
  final List<String> libelles;
  final TextStyle styleLibelles;

  static double _radians(double degres) => degres * math.pi / 180;

  @override
  void paint(Canvas canvas, Size size) {
    final centre = size.center(Offset.zero);
    final rayon = size.width / 2 - (repereFixe ? 16 : 8);
    final accent = aligne ? primary : gold;

    // Azimut → point du cercle, une fois le disque tourné du cap.
    Offset point(double azimut, double distance) {
      final angle = _radians(azimut - cap - 90);
      return centre + Offset(math.cos(angle), math.sin(angle)) * distance;
    }

    canvas.drawCircle(
      centre,
      rayon,
      Paint()
        ..color = accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );

    final marque = Paint()
      ..color = secondaire.withAlpha(120)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 8; i++) {
      final azimut = i * 45.0;
      canvas.drawLine(
        point(azimut, i.isEven ? rayon - 12 : rayon - 8),
        point(azimut, rayon),
        marque,
      );
    }

    for (var i = 0; i < 4; i++) {
      final texte = TextPainter(
        text: TextSpan(
          text: libelles[i],
          style: styleLibelles.copyWith(
            color: i == 0 ? primary : secondaire,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final position = point(i * 90.0, rayon - 24);
      texte.paint(canvas, position - Offset(texte.width / 2, texte.height / 2));
    }

    // Aiguille : une pointe vers le haut, tournée de l'azimut, vise la Kaaba.
    canvas.save();
    canvas.translate(centre.dx, centre.dy);
    canvas.rotate(_radians(directionQibla - cap));
    canvas.drawPath(
      Path()
        ..moveTo(0, -rayon * 0.7)
        ..lineTo(10, 0)
        ..lineTo(-10, 0)
        ..close(),
      Paint()..color = accent,
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, rayon * 0.5)
        ..lineTo(8, 0)
        ..lineTo(-8, 0)
        ..close(),
      Paint()..color = secondaire.withAlpha(110),
    );
    canvas.restore();

    final kaaba = point(directionQibla, rayon);
    canvas.drawCircle(kaaba, 8, Paint()..color = accent);
    canvas.drawPath(
      Path()
        ..moveTo(kaaba.dx, kaaba.dy - 4.5)
        ..lineTo(kaaba.dx + 4, kaaba.dy)
        ..lineTo(kaaba.dx, kaaba.dy + 4.5)
        ..lineTo(kaaba.dx - 4, kaaba.dy)
        ..close(),
      Paint()..color = surSurface,
    );

    canvas.drawCircle(centre, 6, Paint()..color = accent);
    canvas.drawCircle(centre, 3, Paint()..color = fond);

    if (repereFixe) {
      final haut = centre.dy - rayon;
      canvas.drawPath(
        Path()
          ..moveTo(centre.dx - 8, haut - 15)
          ..lineTo(centre.dx + 8, haut - 15)
          ..lineTo(centre.dx, haut - 4)
          ..close(),
        Paint()..color = primary,
      );
    }
  }

  @override
  bool shouldRepaint(_PeintreCadran ancien) =>
      directionQibla != ancien.directionQibla ||
      cap != ancien.cap ||
      aligne != ancien.aligne ||
      repereFixe != ancien.repereFixe ||
      gold != ancien.gold ||
      primary != ancien.primary ||
      styleLibelles != ancien.styleLibelles ||
      libelles.join() != ancien.libelles.join();
}
