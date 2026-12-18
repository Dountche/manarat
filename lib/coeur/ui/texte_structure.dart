import 'package:material_ui/material_ui.dart';

/// Mini-affichage d'un texte Markdown simple (titres `#`/`##`, puces `- `,
/// paragraphes, `**gras**`), sans paquet de rendu.
class TexteStructure extends StatelessWidget {
  const TexteStructure(this.source, {super.key});

  final String source;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final blocs = <Widget>[];
    final paragraphe = <String>[];

    void fermerParagraphe() {
      if (paragraphe.isEmpty) return;
      blocs.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text.rich(
            _enrichi(paragraphe.join(' '), theme.textTheme.bodyMedium),
          ),
        ),
      );
      paragraphe.clear();
    }

    for (final brute in source.split('\n')) {
      final ligne = brute.trimRight();
      if (ligne.isEmpty) {
        fermerParagraphe();
      } else if (ligne.startsWith('## ')) {
        fermerParagraphe();
        blocs.add(
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 8),
            child: Semantics(
              header: true,
              child: Text(
                ligne.substring(3),
                style: theme.textTheme.titleMedium,
              ),
            ),
          ),
        );
      } else if (ligne.startsWith('# ')) {
        fermerParagraphe();
        blocs.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Semantics(
              header: true,
              child: Text(
                ligne.substring(2),
                style: theme.textTheme.headlineSmall,
              ),
            ),
          ),
        );
      } else if (ligne.startsWith('- ')) {
        fermerParagraphe();
        blocs.add(
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ExcludeSemantics(
                  child: Text('•  ', style: theme.textTheme.bodyMedium),
                ),
                Expanded(
                  child: Text.rich(
                    _enrichi(ligne.substring(2), theme.textTheme.bodyMedium),
                  ),
                ),
              ],
            ),
          ),
        );
      } else {
        paragraphe.add(ligne);
      }
    }
    fermerParagraphe();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: blocs,
    );
  }

  /// `**gras**` ; le reste tel quel (les accents graves de code sont retirés).
  TextSpan _enrichi(String texte, TextStyle? style) {
    final morceaux = texte.replaceAll('`', '').split('**');
    return TextSpan(
      style: style,
      children: [
        for (var i = 0; i < morceaux.length; i++)
          TextSpan(
            text: morceaux[i],
            style: i.isOdd
                ? const TextStyle(fontWeight: FontWeight.w700)
                : null,
          ),
      ],
    );
  }
}
