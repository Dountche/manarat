import 'dart:io' show Platform;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/configuration.dart' as config;
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

enum CategorieSignalement { bug, contenu, suggestion }

/// Lien `mailto:` du signalement. Encodage %20 (et non `+`) pour que les
/// clients e-mail affichent bien les espaces.
Uri lienSignalement({
  required String adresse,
  required String sujet,
  required String message,
  String? infosSysteme,
}) {
  final corps = infosSysteme == null
      ? message
      : '$message\n\n---\n$infosSysteme';
  return Uri(
    scheme: 'mailto',
    path: adresse,
    query:
        'subject=${Uri.encodeComponent(sujet)}&body=${Uri.encodeComponent(corps)}',
  );
}

class EcranSignaler extends StatefulWidget {
  const EcranSignaler({super.key, this.adresseContact = config.adresseContact});

  final String adresseContact;

  @override
  State<EcranSignaler> createState() => _EcranSignalerState();
}

class _EcranSignalerState extends State<EcranSignaler> {
  var _categorie = CategorieSignalement.bug;
  var _inclureInfos = true;
  final _message = TextEditingController();

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  String _libelle(S s, CategorieSignalement c) => switch (c) {
    CategorieSignalement.bug => s.signalerBug,
    CategorieSignalement.contenu => s.signalerContenu,
    CategorieSignalement.suggestion => s.signalerSuggestion,
  };

  Future<void> _ecrire(S s) async {
    final messager = ScaffoldMessenger.of(context);
    String? infos;
    if (_inclureInfos) {
      final p = await PackageInfo.fromPlatform();
      infos =
          'Manārat ${p.version} (${p.buildNumber}) · ${Platform.operatingSystem} '
          '${Platform.operatingSystemVersion} · ${s.localeName}';
    }
    final lien = lienSignalement(
      adresse: widget.adresseContact,
      // Catégorie toujours en français dans le sujet : tri plus simple côté équipe.
      sujet: '[Manārat] ${_libelle(lookupS(const Locale('fr')), _categorie)}',
      message: _message.text.trim(),
      infosSysteme: infos,
    );
    final ok = await launchUrl(lien);
    if (!ok) {
      messager.showSnackBar(SnackBar(content: Text(s.signalerAucuneAppli)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icone(Icones.chevronLeft, size: 24),
          tooltip: s.precedent,
        ),
        title: Text(s.aProposSignaler),
      ),
      body: ListView(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        children: [
          Semantics(
            header: true,
            child: Text(s.signalerCategorie, style: theme.textTheme.titleSmall),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final c in CategorieSignalement.values)
                ChoiceChip(
                  label: Text(_libelle(s, c)),
                  selected: _categorie == c,
                  onSelected: (_) => setState(() => _categorie = c),
                ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _message,
            minLines: 5,
            maxLines: 12,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: s.signalerMessage,
              alignLabelWithHint: true,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _inclureInfos,
            onChanged: (v) => setState(() => _inclureInfos = v ?? false),
            title: Text(s.signalerInclureInfos),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () => _ecrire(s),
            child: Text(s.signalerEcrire),
          ),
          const SizedBox(height: 8),
          Text(
            s.signalerAide,
            style: theme.textTheme.bodySmall?.copyWith(
              color: couleurs.texteSecondaire,
            ),
          ),
        ],
      ),
    );
  }
}
