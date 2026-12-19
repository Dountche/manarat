# Tests manuels — Module 2 (Paramètres · Profil · À propos · Tasbih)

À faire sur le téléphone, avec l'APK installé **par-dessus** la version actuelle (ne pas désinstaller).

## Ce qui a été testé automatiquement (pas sur appareil)

- `flutter analyze` sans remarque ; suite `flutter test` verte.
- Aucun débordement de texte à l'échelle 2.0, en français et en arabe, sur toutes les routes (dont Du'a, Tasbih, À propos, Crédits, Confidentialité, Signaler).
- Réglages mémorisés (thème, taille, langue, contraste, prénom) ; contraste élevé appliqué.
- Export JSON (contenu, position exclue, tasbih inclus) et effacement des données locales.
- Tasbih : incrément, annulation, remise à zéro, objectif et tours, redémarrage, écritures groupées, changement de jour, agrégation, migration de la base v2 → v3 sans perte.
- Écran Tasbih : comptage, vibration demandée à chaque tap, annulation, remise à zéro confirmée.
- APK de debug compilé ; les deux widgets sont déclarés à Android.

## À tester sur le téléphone

### 0. Mise à jour sans perte
1. Installer l'APK par-dessus l'ancienne version.
2. Ouvrir Prière → Suivi : les prières et jeûnes déjà notés sont toujours là ; la ville et les réglages adhan aussi.

### 1. Paramètres (Profil → Paramètres)
1. Thème : passer en Sombre, puis Lecture, puis Système. Toute l'app change (Accueil, Prière, Profil). Fermer et rouvrir : le choix est gardé.
2. Taille du texte : Très grand. Parcourir Accueil, Horaires, Suivi, Profil, Tasbih : aucun texte coupé ni bande jaune et noire.
3. Contraste élevé : l'activer ; les textes secondaires deviennent plus foncés (clair) ou plus clairs (sombre). Le désactiver.
4. Langue : العربية. Toute l'app passe de droite à gauche ; les flèches « retour » et les chevrons pointent dans le bon sens. Les textes encore en français sont normaux (traduction arabe à venir). Revenir en Français.
5. Lecteur d'écran : la ligne indique « détecté » quand TalkBack est actif, sinon « non détecté ».
6. Téléchargements : l'écran explique qu'il n'y a rien à télécharger pour l'instant.

### 2. Mon profil
1. Toucher le prénom, saisir « Aïcha », valider. L'Accueil affiche « …, Aïcha ».
2. La série de jours s'actualise quand on coche une prière dans le Suivi.
3. Exporter mes données : la feuille de partage s'ouvre ; enregistrer le fichier (Drive ou Fichiers) et l'ouvrir : on y voit `journal_prieres`, `journal_jeunes`, `journal_tasbih`, `reglages`, **et aucune coordonnée**.
4. (À faire en dernier, ou après un export) Effacer mes données locales → confirmer : suivi, tasbih, prénom et ville disparaissent ; les notifications d'adhan sont annulées jusqu'au choix d'une nouvelle ville.

### 3. À propos (Paramètres → À propos)
1. La version affichée correspond à celle de l'APK.
2. Licences et crédits : polices, icônes, paquets ; la dernière ligne ouvre la liste complète des licences Flutter.
3. Confidentialité : le texte s'affiche (marqué BROUILLON) ; en interface anglaise, la version anglaise.
4. Signaler un problème : la ligne n'apparaît qu'une fois l'adresse de contact renseignée (pas encore le cas).

### 4. Tasbih
1. Accueil → raccourci Tasbih : l'écran s'ouvre. Onglet Du'a : Tasbih + « Invocations — Bientôt disponible ».
2. Taper vite une trentaine de fois : chaque tap compte et vibre légèrement.
3. À 33 : cercle or, vibration plus forte, « 1 tour ». Continuer : le comptage reprend.
4. Fermer complètement l'app (balayer dans les apps récentes), rouvrir le Tasbih : compteur et totaux conservés.
5. « Annuler le dernier » retire 1 ; « Remettre à zéro » demande confirmation ; Aujourd'hui et Total restent.
6. Pastilles 99, 100, Libre : l'objectif affiché change ; en Libre, pas de tour.
7. Toucher la phrase → choisir « Istighfar » : nouvelle phrase, compteur à 0, totaux propres à la phrase.
8. Réglages (roue dentée) : couper la vibration → plus de vibration. Activer « Garder l'écran allumé » et attendre plus que le délai de mise en veille : l'écran reste allumé ; quitter le Tasbih : la veille normale revient.
9. TalkBack : le bouton se lit « Compter, 17 » ; une seule annonce à l'objectif, pas à chaque tap.
10. Le lendemain : « Aujourd'hui » repart de 0, « Total » garde la somme.

### 5. Widgets Android
1. Appui long sur l'écran d'accueil → Widgets → Manārat : ajouter « Horaires de prière » et « Calendrier et suivi ».
2. Horaires : prochaine prière et compte à rebours ; il passe à la prière suivante à l'heure.
3. Toucher un widget ouvre l'app sur le bon écran.
4. Cocher une prière dans l'app : le widget Calendrier et suivi se met à jour.

### 6. Accueil
1. Tous les raccourcis réagissent : Tasbih, Coran, Du'a, Cours et Découvrir (ces derniers ouvrent leur onglet, encore vide).
