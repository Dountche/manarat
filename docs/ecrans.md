# Écrans — Manārat

| # | Maquette | Route | Fichier | Statut |
|---|----------|-------|---------|--------|
| 1 | Accueil | `/accueil` | `lib/modules/accueil/ecrans/accueil.dart` | ✅ Module 1 : prochaine prière, explication de localisation, raccourcis (non prêts désactivés), hadith |
| 2 | Coran | `/coran` | `lib/modules/coran/ecrans/coran.dart` | 🟡 Bientôt disponible |
| 3 | Prière (onglets Horaires / Suivi) | `/priere` | `lib/modules/priere/ecrans/priere.dart` | ✅ Module 1 |
| 4 | Horaires de prière (onglet) | `/priere` | `lib/modules/priere/ecrans/horaires.dart` | ✅ Module 1 : compte à rebours, dates grégorienne et hégirienne, 5 prières, lieu, Qibla, réglages |
| 5 | Suivi du jeûne & des prières + calendrier hégirien | `/priere` (onglet Suivi), `/profil/suivi` | `lib/modules/suivi/ecrans/suivi.dart` | ✅ Module 1 : statistiques, calendrier, prières F D A M I, jeûne, événements (brouillon) |
| 6 | Qibla | `/qibla` | `lib/modules/priere/ecrans/qibla.dart` | ✅ Module 1 : boussole vivante, déclinaison, fiabilité, calibration, mode statique |
| 7 | Réglages adhan | `/priere/reglages-adhan` | `lib/modules/priere/ecrans/reglages_adhan.dart` | ✅ Module 1 : permissions en contexte, son, notification par prière, rappel, calcul, ajustements, calendrier |
| 8 | Fiabilité des notifications | `/priere/fiabilite-notifications` | `lib/modules/priere/ecrans/fiabilite_notifications.dart` | ✅ Module 1 (Xiaomi/HyperOS…) |
| 9 | Diagnostic des notifications | `/priere/diagnostic-notifications` | `lib/modules/priere/ecrans/diagnostic_notifications.dart` | ✅ Debug uniquement |
| 10 | Choix de la ville (feuille) | — | `lib/modules/accueil/ecrans/localisation_ui.dart` | ✅ Module 1 : liste hors ligne, recherche, « Utiliser ma position » |
| 11 | Du'a | `/dua` | `lib/modules/dua/ecrans/dua.dart` | 🟡 Bientôt disponible |
| 12 | Apprendre | `/apprendre` | `lib/modules/apprendre/ecrans/apprendre.dart` | 🟡 Bientôt disponible |
| 13 | Mon profil | `/profil` | `lib/modules/profil/ecrans/profil.dart` | ✅ « Effacer mes données locales » |
| 14 | Plan de lecture | `/profil/plan-lecture` | `lib/modules/suivi/ecrans/plan_lecture.dart` | 🟡 Bientôt disponible |
| 15 | Paramètres | `/profil/reglages` | `lib/modules/profil/ecrans/parametres.dart` | ✅ |
| 16 | Aperçu thème (debug) | `/apercu-theme` | `lib/coeur/theme/apercu_theme.dart` | ✅ Debug |
| 17–34 | Sourate, Lecteur, Tafsir, Recherche, Favoris, Tasbih… | — | — | ⬜ À venir |

Le calendrier hégirien n'a plus d'écran séparé : comme sur la branche dev, il est dans l'onglet Suivi (la date de la carte du compte à rebours y mène).

Tests manuels du module Prière : [tests_manuels_priere.md](tests_manuels_priere.md).
