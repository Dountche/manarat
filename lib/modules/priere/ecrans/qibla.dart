import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/accueil/ecrans/localisation_ui.dart';
import 'package:manarat/modules/priere/ecrans/cadran_qibla.dart';
import 'package:manarat/modules/priere/services/boussole.dart';
import 'package:manarat/modules/priere/services/libelles_priere.dart';

class EcranQibla extends StatefulWidget {
  const EcranQibla({super.key});

  @override
  State<EcranQibla> createState() => _EcranQiblaState();
}

class _EcranQiblaState extends State<EcranQibla> with WidgetsBindingObserver {
  final _lissage = LissageCirculaire();
  StreamSubscription<CompassEvent>? _abonnement;
  Timer? _surveillance;

  double? _cap;
  double? _precision;
  double _declinaison = 0;
  (double, double)? _positionDeclinaison;
  int _secondesSansEvenement = 0;
  bool _aRecuDesDonnees = false;
  int _relancesSansDonnees = 0;
  bool _boussoleIndisponible = false;
  bool _aligne = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    localisation.addListener(_surPosition);
    _surPosition();
    _ecouter();
    _surveillance =
        Timer.periodic(const Duration(seconds: 1), (_) => _surveillerFlux());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    localisation.removeListener(_surPosition);
    _surveillance?.cancel();
    _abonnement?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState etat) {
    if (etat == AppLifecycleState.resumed) {
      _lissage.reinitialiser();
      _relancer();
    } else if (etat == AppLifecycleState.paused) {
      _abonnement?.cancel();
      _abonnement = null;
    }
  }

  double? get _directionQibla {
    final position = localisation.position;
    if (position == null) return null;
    return calculPriere.directionQibla(
      latitude: position.latitude,
      longitude: position.longitude,
    );
  }

  void _surPosition() {
    final position = localisation.position;
    if (position == null) return;
    final cle = (position.latitude, position.longitude);
    if (_positionDeclinaison == cle) return;
    _positionDeclinaison = cle;
    declinaisonMagnetique(position.latitude, position.longitude).then((d) {
      if (mounted) setState(() => _declinaison = d);
    });
  }

  void _ecouter() {
    _secondesSansEvenement = 0;
    final flux = FlutterCompass.events;
    if (flux == null) {
      _boussoleIndisponible = true;
      return;
    }
    _abonnement = flux.listen(
      _surEvenement,
      onError: (Object erreur) {
        debugPrint('Boussole : $erreur');
        if (mounted) setState(() => _boussoleIndisponible = true);
      },
    );
  }

  void _relancer() {
    _abonnement?.cancel();
    _abonnement = null;
    _ecouter();
    if (mounted) setState(() {});
  }

  /// Appelée chaque seconde. La flèche ne doit jamais se figer : flux muet,
  /// on se réabonne ; aucun cap reçu malgré une relance, direction statique.
  void _surveillerFlux() {
    if (!mounted) return;
    _secondesSansEvenement++;
    if (!_aRecuDesDonnees) {
      if (_secondesSansEvenement < 4) return;
      if (_relancesSansDonnees < 1) {
        _relancesSansDonnees++;
        _relancer();
      } else if (!_boussoleIndisponible) {
        setState(() => _boussoleIndisponible = true);
      }
    } else if (_secondesSansEvenement >= 6) {
      _relancer();
    }
  }

  void _surEvenement(CompassEvent evenement) {
    final brut = evenement.heading;
    if (brut == null || brut.isNaN) return;
    // iOS envoie un cap vrai, négatif quand il est invalide.
    if (defaultTargetPlatform == TargetPlatform.iOS && brut < 0) return;

    final cap = _lissage.ajouter(normaliserDegres(brut + _declinaison));
    _secondesSansEvenement = 0;
    _aRecuDesDonnees = true;
    _relancesSansDonnees = 0;

    var aligne = false;
    final direction = _directionQibla;
    if (direction != null) {
      final ecart = ecartAngulaire(cap, direction).abs();
      aligne = _aligne
          ? ecart <= seuilDesalignementDegres
          : ecart <= seuilAlignementDegres;
      if (aligne && !_aligne) HapticFeedback.lightImpact();
    }
    if (!mounted) return;
    setState(() {
      _cap = cap;
      _precision = evenement.accuracy;
      _aligne = aligne;
      _boussoleIndisponible = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(s.priereQibla)),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: localisation,
          builder: (context, _) {
            final direction = _directionQibla;
            if (direction == null) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
                      child: ContenuLocalisation(),
                    ),
                  ),
                ),
              );
            }
            return _contenu(context, direction);
          },
        ),
      ),
    );
  }

  Widget _contenu(BuildContext context, double direction) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final cap = _cap;
    final enDirect = !_boussoleIndisponible && cap != null;
    final fiabilite = fiabiliteBoussole(_precision);
    final libelleDirection =
        s.priereDirectionQibla(direction.toStringAsFixed(0), directionCardinale(s, direction));

    final String consigne;
    if (!enDirect) {
      consigne = libelleDirection;
    } else if (_aligne) {
      consigne = s.qiblaFaceA;
    } else {
      final ecart = ecartAngulaire(cap, direction);
      consigne = ecart > 0
          ? s.qiblaTournerDroite(ecart.round())
          : s.qiblaTournerGauche((-ecart).round());
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      children: [
        if (enDirect && fiabilite == FiabiliteBoussole.faible)
          _Bandeau(
            texte: s.qiblaCalibrer,
            couleur: couleurs.terracotta,
          ),
        const SizedBox(height: 8),
        Center(
          child: CadranQibla(
            directionQibla: direction,
            cap: enDirect ? cap : 0,
            repereFixe: enDirect,
            aligne: enDirect && _aligne,
            taille: 280,
          ),
        ),
        const SizedBox(height: 24),
        Semantics(
          liveRegion: true,
          child: Text(
            consigne,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: enDirect && _aligne ? theme.colorScheme.primary : null,
            ),
          ),
        ),
        const SizedBox(height: 6),
        if (enDirect)
          Text(
            '$libelleDirection · ${s.qiblaDepuisNord}',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(color: couleurs.texteSecondaire),
          ),
        const SizedBox(height: 16),
        if (enDirect)
          _LigneFiabilite(fiabilite: fiabilite)
        else if (_boussoleIndisponible)
          _Bandeau(
            texte: '${s.priereQiblaNonDisponible}\n${s.qiblaDirectionStatique(direction.toStringAsFixed(0))}',
            couleur: couleurs.texteOr,
          )
        else
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2, color: couleurs.gold),
              ),
              const SizedBox(width: 10),
              Text(s.qiblaLectureBoussole, style: theme.textTheme.bodyMedium),
            ],
          ),
        const SizedBox(height: 16),
        Text(
          s.priereInstructionQibla,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(color: couleurs.texteSecondaire),
        ),
        Center(
          child: TextButton(
            onPressed: () => _expliquerCalibration(context),
            child: Text(s.qiblaCommentCalibrer),
          ),
        ),
      ],
    );
  }

  Future<void> _expliquerCalibration(BuildContext context) {
    final s = S.of(context);
    return showDialog<void>(
      context: context,
      builder: (contexteDialogue) => AlertDialog(
        title: Text(s.qiblaCommentCalibrer),
        content: Text(s.qiblaCalibrer),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(contexteDialogue).pop(),
            child: Text(s.fermer),
          ),
        ],
      ),
    );
  }
}

class _Bandeau extends StatelessWidget {
  const _Bandeau({required this.texte, required this.couleur});

  final String texte;
  final Color couleur;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: couleur.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icone(Icones.info, size: 18, color: couleur),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              texte,
              style: theme.textTheme.bodySmall?.copyWith(color: couleur, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _LigneFiabilite extends StatelessWidget {
  const _LigneFiabilite({required this.fiabilite});

  final FiabiliteBoussole fiabilite;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final (libelle, couleur) = switch (fiabilite) {
      FiabiliteBoussole.haute => (s.qiblaFiabiliteHaute, theme.colorScheme.primary),
      FiabiliteBoussole.moyenne => (s.qiblaFiabiliteMoyenne, couleurs.texteOr),
      FiabiliteBoussole.faible => (s.qiblaFiabiliteFaible, couleurs.terracotta),
      FiabiliteBoussole.inconnue => (s.qiblaFiabiliteInconnue, couleurs.texteSecondaire),
    };
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: couleur, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          s.qiblaFiabilite(libelle),
          style: theme.textTheme.bodyMedium?.copyWith(color: couleur, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
