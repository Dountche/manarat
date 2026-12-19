import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/coeur/ui/texte_structure.dart';

/// Fichier de la politique pour une langue : anglais en anglais, français sinon
/// (pas de version arabe relue).
String fichierConfidentialite(String langue) => langue == 'en'
    ? 'docs/confidentialite.en.md'
    : 'docs/confidentialite.fr.md';

class EcranConfidentialite extends StatefulWidget {
  const EcranConfidentialite({super.key});

  @override
  State<EcranConfidentialite> createState() => _EcranConfidentialiteState();
}

class _EcranConfidentialiteState extends State<EcranConfidentialite> {
  String? _fichier;
  late Future<String> _texte;

  /// Chargé une seule fois par langue : un nouveau Future à chaque
  /// reconstruction relancerait le chargement sans fin.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final fichier = fichierConfidentialite(S.of(context).localeName);
    if (fichier != _fichier) {
      _fichier = fichier;
      _texte = DefaultAssetBundle.of(context).loadString(fichier);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final langue = s.localeName;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icone(Icones.chevronLeft, size: 24),
          tooltip: s.precedent,
        ),
        title: Text(s.aProposConfidentialite),
      ),
      body: FutureBuilder<String>(
        future: _texte,
        builder: (context, texte) {
          if (texte.hasError) return Center(child: Text(s.texteNonCharge));
          if (!texte.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          // Le texte français reste de gauche à droite même dans l'interface arabe.
          final direction = langue == 'ar'
              ? TextDirection.ltr
              : Directionality.of(context);
          return Directionality(
            textDirection: direction,
            child: ListView(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 24),
              children: [TexteStructure(texte.data!)],
            ),
          );
        },
      ),
    );
  }
}
