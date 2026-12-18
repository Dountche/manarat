import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manarat/coeur/configuration.dart' as config;
import 'package:manarat/coeur/l10n/app_localizations.dart';
import 'package:manarat/coeur/theme/couleurs.dart';
import 'package:manarat/coeur/ui/icone.dart';
import 'package:manarat/coeur/ui/ligne_carte.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// « À propos » : logo, nom, version, crédits, confidentialité, signalement.
class EcranAPropos extends StatelessWidget {
  const EcranAPropos({
    super.key,
    this.adresseContact = config.adresseContact,
    this.urlCodeSource = config.urlCodeSource,
  });

  /// Vide : « Signaler une erreur » est caché.
  final String adresseContact;

  /// Vide : « Code source » est caché.
  final String urlCodeSource;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final couleurs = theme.extension<CouleursManarat>()!;
    final sombre = theme.brightness == Brightness.dark;
    const chevron = Icone(Icones.chevronRight, size: 16);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icone(Icones.chevronLeft, size: 24),
          tooltip: s.precedent,
        ),
        title: Text(s.aProposTitre),
      ),
      body: ListView(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        children: [
          const SizedBox(height: 8),
          ExcludeSemantics(
            child: SvgPicture.asset(
              sombre
                  ? 'assets/logo/manara_mark_dark_bg.svg'
                  : 'assets/logo/manara_mark_light_bg.svg',
              height: 88,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            s.nomApp,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontFamily: 'Fraunces',
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          FutureBuilder<PackageInfo>(
            future: PackageInfo.fromPlatform(),
            builder: (context, infos) => Text(
              infos.hasData
                  ? s.aProposVersion(
                      infos.data!.version,
                      infos.data!.buildNumber,
                    )
                  : '',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: couleurs.texteSecondaire,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            s.aProposSlogan,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: couleurs.texteMarque,
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Column(
              children: [
                LigneCarte(
                  titre: s.aProposCredits,
                  fin: chevron,
                  auToucher: () =>
                      context.push('/profil/reglages/a-propos/credits'),
                ),
                const Divider(),
                LigneCarte(
                  titre: s.aProposConfidentialite,
                  fin: chevron,
                  auToucher: () =>
                      context.push('/profil/reglages/a-propos/confidentialite'),
                ),
                if (adresseContact.isNotEmpty) ...[
                  const Divider(),
                  LigneCarte(
                    titre: s.aProposSignaler,
                    fin: chevron,
                    auToucher: () =>
                        context.push('/profil/reglages/a-propos/signaler'),
                  ),
                ],
                if (urlCodeSource.isNotEmpty) ...[
                  const Divider(),
                  LigneCarte(
                    titre: s.aProposCodeSource,
                    fin: const Icone(Icones.share, size: 16),
                    auToucher: () async {
                      final messager = ScaffoldMessenger.of(context);
                      final ok = await launchUrl(
                        Uri.parse(urlCodeSource),
                        mode: LaunchMode.externalApplication,
                      );
                      if (!ok) {
                        messager.showSnackBar(
                          SnackBar(content: Text(s.lienNonOuvert)),
                        );
                      }
                    },
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
