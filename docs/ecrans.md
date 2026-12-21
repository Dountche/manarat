# Écrans — Manārat

| # | Maquette | Route | Fichier | Statut |
|---|----------|-------|---------|--------|
| 0 | Écran de lancement | — (au-dessus de l'appli, chaque démarrage à froid) | `lib/modules/demarrage/ecrans/ecran_lancement.dart` | ✅ Module 3 (D1) : relaie le splash natif (fond #0F3D3E, logo), logo animé (échelle, halo or), nom, promesse, engagements ; ≈ 1,15 s puis fondu sur l'écran demandé, déjà construit dessous ; image fixe si animations réduites |
| 1 | Accueil | `/accueil` | `lib/modules/accueil/ecrans/accueil.dart` | ✅ Modules 1–2 : salutation avec prénom, prochaine prière, raccourcis Tasbih → `/dua/tasbih` et Du'a → `/dua` ; Coran, Cours, Découvrir grisés « Bientôt » tant que vides, hadith |
| 2 | Coran | `/coran` | `lib/modules/coran/ecrans/coran.dart` | 🟡 Bientôt disponible |
| 3 | Prière (onglets Horaires / Suivi) | `/priere` | `lib/modules/priere/ecrans/priere.dart` | ✅ Module 1 |
| 4 | Horaires de prière (onglet) | `/priere` | `lib/modules/priere/ecrans/horaires.dart` | ✅ Module 1 : compte à rebours, dates grégorienne et hégirienne, 5 prières, lieu, Qibla, réglages |
| 5 | Suivi du jeûne & des prières + calendrier hégirien | `/priere` (onglet Suivi), `/profil/suivi` | `lib/modules/suivi/ecrans/suivi.dart` | ✅ Modules 1–2 : statistiques, calendrier, prières S D A M I (Soubh), jeûne, événements (brouillon), graphe « Cette semaine » |
| 6 | Qibla | `/qibla` | `lib/modules/priere/ecrans/qibla.dart` | ✅ Module 1 : boussole vivante, déclinaison, fiabilité, calibration, mode statique |
| 7 | Réglages adhan | `/priere/reglages-adhan` | `lib/modules/priere/ecrans/reglages_adhan.dart` | ✅ Module 1 : permissions en contexte, son, notification par prière, rappel, calcul, ajustements, calendrier |
| 8 | Fiabilité des notifications | `/priere/fiabilite-notifications` | `lib/modules/priere/ecrans/fiabilite_notifications.dart` | ✅ Module 1 (Xiaomi/HyperOS…) |
| 9 | Diagnostic des notifications | `/priere/diagnostic-notifications` | `lib/modules/priere/ecrans/diagnostic_notifications.dart` | ✅ Debug uniquement |
| 10 | Choix de la ville (feuille) | — | `lib/modules/accueil/ecrans/localisation_ui.dart` | ✅ Module 1 : liste hors ligne, recherche, « Utiliser ma position » |
| 11 | Du'a (hub) | `/dua` | `lib/modules/dua/ecrans/dua.dart` | ✅ Module 2 : entrée Tasbih + « Invocations — Bientôt disponible » (seul « bientôt » prévu) |
| 11b | Tasbih | `/dua/tasbih` | `lib/modules/dua/ecrans/tasbih.dart` | ✅ Module 2 : série de dhikr (par défaut 3 × 33), défilement visible et manuel, bip et cercle doré à l'objectif, toucher pour le suivant, objectifs 33/99/100/libre, annulation, remise à zéro, vibration, son, écran allumé (Android), Aujourd'hui/Total |
| 12 | Apprendre | `/apprendre` | `lib/modules/apprendre/ecrans/apprendre.dart` | 🟡 Bientôt disponible |
| 13 | Mon profil | `/profil` | `lib/modules/profil/ecrans/profil.dart` | ✅ Module 2 : prénom, série, niveau d'arabe / badges / favoris (grisés « Bientôt »), raccourcis (dont FAQ avant Paramètres), export JSON (partage), effacement des données locales |
| 14 | Plan de lecture | `/profil/plan-lecture` | `lib/modules/suivi/ecrans/plan_lecture.dart` | 🟡 Bientôt disponible |
| 13b | Questions fréquentes (FAQ de l'appli) | `/profil/faq` | `lib/modules/profil/ecrans/faq.dart` | ✅ Module 2 : 10 questions sur l'utilisation (fr/en, `assets/content/faq_appli.json`), aucun contenu religieux ; la FAQ « L'islam en 10 minutes » reste prévue dans Découvrir |
| 15 | Paramètres | `/profil/reglages` | `lib/modules/profil/ecrans/parametres.dart` | ✅ Module 2 : thème, taille du texte, contraste élevé, langue, notifications, téléchargements, À propos |
| 15b | Téléchargements | `/profil/reglages/telechargements` | `lib/modules/profil/ecrans/telechargements.dart` | ✅ État vide expliqué |
| 15c | À propos | `/profil/reglages/a-propos` | `lib/modules/a_propos/ecrans/a_propos.dart` | ✅ Module 2 : version, slogan ; contact et code source masqués tant que non renseignés |
| 15d | Licences et crédits | `/profil/reglages/a-propos/credits` | `lib/modules/a_propos/ecrans/credits.dart` | ✅ Polices, icônes, paquets + licences Flutter |
| 15e | Confidentialité | `/profil/reglages/a-propos/confidentialite` | `lib/modules/a_propos/ecrans/confidentialite.dart` | 🟡 Texte en BROUILLON (fr/en) |
| 15f | Signaler un problème | `/profil/reglages/a-propos/signaler` | `lib/modules/a_propos/ecrans/signaler.dart` | ✅ E-mail prérempli (adresse à fournir) |
| W | Widgets Android | — | `android/app/src/main/kotlin/.../Widget*.kt` | ✅ Horaires de prière ; Calendrier et suivi : prières cochées et jeûne noté depuis le widget (panneau en bas du widget, sans ouvrir l'appli), calendrier hégirien coloré ; Horaires compact sur une rangée |
| 16 | Aperçu thème (debug) | `/apercu-theme` | `lib/coeur/theme/apercu_theme.dart` | ✅ Debug |
| 17–34 | Sourate, Lecteur, Tafsir, Recherche, Favoris, Invocations… | — | — | ⬜ À venir |

Le calendrier hégirien n'a plus d'écran séparé : comme sur la branche dev, il est dans l'onglet Suivi (la date de la carte du compte à rebours y mène).

Tests manuels : [module Prière](tests_manuels_priere.md), [module Paramètres · Profil · À propos · Tasbih](tests_manuels_parametres.md).
