import 'dart:convert';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';

/// Une question de la FAQ de l'appli.
class QuestionFaq {
  const QuestionFaq(this.question, this.reponse);

  final String question;
  final String reponse;
}

/// Questions de `assets/content/faq_appli.json` pour une langue : anglais en
/// anglais, français sinon (pas de version arabe relue).
List<QuestionFaq> lireFaq(String json, String langue) {
  final doc = jsonDecode(json) as Map<String, Object?>;
  final liste = (doc[langue == 'en' ? 'en' : 'fr']! as List)
      .cast<Map<String, Object?>>();
  return [
    for (final q in liste) QuestionFaq(q['q']! as String, q['r']! as String),
  ];
}

/// FAQ : questions sur l'utilisation de l'appli (aucun contenu religieux).
class EcranFaq extends StatefulWidget {
  const EcranFaq({super.key});

  @override
  State<EcranFaq> createState() => _EcranFaqState();
}

class _EcranFaqState extends State<EcranFaq> {
  late final Future<String> _json = DefaultAssetBundle.of(context)
      .loadString('assets/content/faq_appli.json');

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final langue = s.localeName;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icone(Icones.chevronLeft, size: 24),
          tooltip: s.precedent,
        ),
        title: Text(s.profilFaq),
      ),
      body: FutureBuilder<String>(
        future: _json,
        builder: (context, json) {
          if (json.hasError) return Center(child: Text(s.texteNonCharge));
          if (!json.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final questions = lireFaq(json.data!, langue);
          // Le texte français reste de gauche à droite dans l'interface arabe.
          return Directionality(
            textDirection: langue == 'ar'
                ? TextDirection.ltr
                : Directionality.of(context),
            child: ListView(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              children: [
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      for (final (i, q) in questions.indexed) ...[
                        if (i > 0) const Divider(),
                        Theme(
                          // Pas de traits ajoutés par la tuile ouverte.
                          data: theme.copyWith(
                            dividerColor: Colors.transparent,
                          ),
                          child: ExpansionTile(
                            title: Text(
                              q.question,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            childrenPadding:
                                const EdgeInsetsDirectional.fromSTEB(
                                  16,
                                  0,
                                  16,
                                  16,
                                ),
                            expandedAlignment: AlignmentDirectional.centerStart,
                            children: [
                              Text(
                                q.reponse,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: couleurs.texteSecondaire,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
