import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:manarat/coeur/appli.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/modules/accueil/ecrans/localisation_ui.dart';
import 'package:manarat/modules/priere/ecrans/cadran_qibla.dart';
import 'package:manarat/modules/priere/services/boussole.dart';
import 'package:manarat/modules/priere/services/libelles_priere.dart';
import 'package:manarat/modules/priere/services/suivi_boussole.dart';

class EcranQibla extends StatefulWidget {
  const EcranQibla({super.key});

  @override
  State<EcranQibla> createState() => _EcranQiblaState();
}

class _EcranQiblaState extends State<EcranQibla> {
  final _boussole = SuiviBoussole();
  final _alignement = DetecteurAlignement();

  @override
  void initState() {
    super.initState();
    localisation.addListener(_surPosition);
    _boussole.addListener(_surCap);
    _surPosition();
    _boussole.demarrer();
  }

  @override
  void dispose() {
    localisation.removeListener(_surPosition);
    _boussole.removeListener(_surCap);
    _boussole.dispose();
    super.dispose();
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
    if (position != null) {
      _boussole.definirPosition(position.latitude, position.longitude);
    }
  }

  void _surCap() {
    final cap = _boussole.cap;
    final direction = _directionQibla;
    if (_boussole.enDirect && cap != null && direction != null) {
      if (_alignement.mettreAJour(cap: cap, direction: direction)) {
        HapticFeedback.lightImpact();
      }
    } else {
      _alignement.reinitialiser();
    }
    if (mounted) setState(() {});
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
                      padding: EdgeInsetsDirectional.fromSTEB(20, 20, 20, 8),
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
    final cap = _boussole.cap;
    final enDirect = _boussole.enDirect && cap != null;
    final aligne = enDirect && _alignement.aligne;
    final fiabilite = _boussole.fiabilite;
    final libelleDirection =
        s.priereDirectionQibla(direction.toStringAsFixed(0), directionCardinale(s, direction));

    final String consigne;
    if (!enDirect) {
      consigne = libelleDirection;
    } else if (aligne) {
      consigne = s.qiblaFaceA;
    } else {
      final ecart = ecartAngulaire(cap, direction);
      consigne = ecart > 0
          ? s.qiblaTournerDroite(ecart.round())
          : s.qiblaTournerGauche((-ecart).round());
    }

    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 16, 24, 24),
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
            aligne: aligne,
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
              color: aligne ? theme.colorScheme.primary : null,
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
        else if (_boussole.indisponible)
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
              Flexible(
                child: Text(s.qiblaLectureBoussole, style: theme.textTheme.bodyMedium),
              ),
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
