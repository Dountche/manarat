import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:manarat/app/coque.dart';
import 'package:manarat/modules/accueil/ecrans/accueil.dart';
import 'package:manarat/modules/coran/ecrans/coran.dart';
import 'package:manarat/modules/priere/ecrans/priere.dart';
import 'package:manarat/modules/dua/ecrans/dua.dart';
import 'package:manarat/modules/dua/ecrans/tasbih.dart';
import 'package:manarat/modules/apprendre/ecrans/apprendre.dart';
import 'package:manarat/modules/profil/ecrans/profil.dart';
import 'package:manarat/modules/profil/ecrans/faq.dart';
import 'package:manarat/modules/profil/ecrans/parametres.dart';
import 'package:manarat/modules/profil/ecrans/telechargements.dart';
import 'package:manarat/modules/a_propos/ecrans/a_propos.dart';
import 'package:manarat/modules/a_propos/ecrans/confidentialite.dart';
import 'package:manarat/modules/a_propos/ecrans/credits.dart';
import 'package:manarat/modules/a_propos/ecrans/signaler.dart';
import 'package:manarat/modules/suivi/ecrans/suivi.dart';
import 'package:manarat/modules/suivi/ecrans/plan_lecture.dart';
import 'package:manarat/modules/priere/ecrans/diagnostic_notifications.dart';
import 'package:manarat/modules/priere/ecrans/fiabilite_notifications.dart';
import 'package:manarat/modules/priere/ecrans/reglages_adhan.dart';
import 'package:manarat/modules/priere/ecrans/qibla.dart';
import 'package:manarat/coeur/theme/apercu_theme.dart';

final GlobalKey<NavigatorState> _cleNavigateurRacine = GlobalKey<NavigatorState>();

final GoRouter routeur = GoRouter(
  navigatorKey: _cleNavigateurRacine,
  initialLocation: '/accueil',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, coquille) {
        return Coque(coquille: coquille);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/accueil',
              builder: (context, state) => const Accueil(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/coran',
              builder: (context, state) => const EcranCoran(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/priere',
              builder: (context, state) => const EcranPriere(),
              routes: [
                GoRoute(
                  path: 'reglages-adhan',
                  parentNavigatorKey: _cleNavigateurRacine,
                  builder: (context, state) =>
                      const EcranReglagesAdhan(),
                ),
                GoRoute(
                  path: 'fiabilite-notifications',
                  parentNavigatorKey: _cleNavigateurRacine,
                  builder: (context, state) =>
                      const EcranFiabiliteNotifications(),
                ),
                if (kDebugMode)
                  GoRoute(
                    path: 'diagnostic-notifications',
                    parentNavigatorKey: _cleNavigateurRacine,
                    builder: (context, state) =>
                        const EcranDiagnosticNotifications(),
                  ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/dua',
              builder: (context, state) => const EcranDua(),
              routes: [
                GoRoute(
                  path: 'tasbih',
                  builder: (context, state) => const EcranTasbih(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/apprendre',
              builder: (context, state) => const EcranApprendre(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/qibla',
      parentNavigatorKey: _cleNavigateurRacine,
      builder: (context, state) => const EcranQibla(),
    ),
    GoRoute(
      path: '/profil',
      parentNavigatorKey: _cleNavigateurRacine,
      builder: (context, state) => const EcranProfil(),
      routes: [
        GoRoute(
          path: 'suivi',
          parentNavigatorKey: _cleNavigateurRacine,
          builder: (context, state) => const EcranSuivi(),
        ),
        GoRoute(
          path: 'plan-lecture',
          parentNavigatorKey: _cleNavigateurRacine,
          builder: (context, state) => const EcranPlanLecture(),
        ),
        GoRoute(
          path: 'faq',
          builder: (context, state) => const EcranFaq(),
        ),
        GoRoute(
          path: 'reglages',
          parentNavigatorKey: _cleNavigateurRacine,
          builder: (context, state) => const EcranParametres(),
          routes: [
            GoRoute(
              path: 'telechargements',
              parentNavigatorKey: _cleNavigateurRacine,
              builder: (context, state) => const EcranTelechargements(),
            ),
            GoRoute(
              path: 'a-propos',
              parentNavigatorKey: _cleNavigateurRacine,
              builder: (context, state) => const EcranAPropos(),
              routes: [
                GoRoute(
                  path: 'credits',
                  parentNavigatorKey: _cleNavigateurRacine,
                  builder: (context, state) => const EcranCredits(),
                ),
                GoRoute(
                  path: 'confidentialite',
                  parentNavigatorKey: _cleNavigateurRacine,
                  builder: (context, state) => const EcranConfidentialite(),
                ),
                GoRoute(
                  path: 'signaler',
                  parentNavigatorKey: _cleNavigateurRacine,
                  builder: (context, state) => const EcranSignaler(),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    if (kDebugMode)
      GoRoute(
        path: '/apercu-theme',
        builder: (context, state) => const ApercuTheme(),
      ),
  ],
);
