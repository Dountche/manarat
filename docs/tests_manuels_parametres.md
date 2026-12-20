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
2. Série par défaut : Subḥān Allāh, Al-ḥamdu lillāh, Allāhu akbar, 33 fois chacun (« 1 / 3 »).
3. Taper vite : chaque tap compte et vibre légèrement.
4. À 33 : cercle doré, vibration forte **et bip court**, texte « Touche le cercle pour passer au dhikr suivant ». Un tap : la phrase **défile** vers Al-ḥamdu lillāh, compteur à 0, cercle vert, « 2 / 3 ».
5. Après le 3e : « Série terminée — touche le cercle pour recommencer » ; un tap revient au 1er, « 1 série terminée ».
6. Pendant le 2e dhikr, choisir 99 : l'objectif vaut 99 pour celui-ci et le suivant (le 1er garde 33).
7. Faire glisser la phrase vers le haut / le bas : on saute un dhikr ou on revient en arrière, compteur à 0.
8. « Choisir les dhikr » : cocher Istighfar seul → Valider : série d'un seul dhikr. Cocher « Sans phrase (libre) » décoche les autres.
9. Fermer complètement l'app au milieu du 2e dhikr, rouvrir : même dhikr, même compteur, mêmes totaux.
10. « Annuler le dernier » retire 1 ; « Remettre à zéro » demande confirmation et revient au 1er dhikr ; Aujourd'hui et Total restent.
11. Réglages (roue dentée) : couper « Bip à l'objectif » → plus de bip ; couper la vibration → plus de vibration ; « Garder l'écran allumé » : l'écran ne se met pas en veille ; en quittant le Tasbih, la veille revient.
12. Le bip suit le **volume des médias** : s'il est à zéro, pas de bip. Changer d'objectif en cours (33 puis 99, 99 puis 33…) : le bip sonne à chaque objectif atteint, sans exception. Choisir un objectif déjà dépassé par le compteur (40 comptés, puis 33) : cercle doré et bip tout de suite.
13. TalkBack : le bouton se lit « Compter, 17 », puis « Objectif atteint, 33. Toucher pour le dhikr suivant ».

### 5. Widgets Android
1. Retirer puis reposer les deux widgets (appui long sur l'écran d'accueil → Widgets → Manārat) : la taille par défaut ne s'applique qu'à un widget reposé.
2. **Horaires** : il occupe une seule rangée ; on y voit le nom et l'heure de la prochaine prière, le compte à rebours et les 5 horaires (lieu et date hégirienne masqués pour gagner la place). Agrandi à deux rangées (appui long → poignées), lieu, date et « Prochaine prière » réapparaissent.
3. Horaires : il passe à la prière suivante à l'heure ; un toucher ouvre l'onglet Prière.
4. **Calendrier et suivi** : même taille qu'avant (3 × 2), le mois hégirien en grille, cases compactes et régulières ; jours colorés selon les prières (clair 1–2, moyen 3–4, plein 5), aujourd'hui entouré d'or. Selon la hauteur, la ligne « Jeûne » du bas peut être masquée : le point or du calendrier la remplace.
5. Toucher le rond d'une prière déjà passée : il se remplit **sans ouvrir l'appli**, et la couleur du jour change. Re-toucher : il se vide. Une prière dont l'heure n'est pas venue ne réagit pas.
6. Toucher une date passée (ou aujourd'hui) : la date est entourée en vert et un **panneau monte du bas du widget** : « As-tu jeûné ce jour ? », la date, puis les choix (Surérogatoire / Rattrapage / Non jeûné, ou Jeûné / Non jeûné en Ramadan), le choix actuel en vert. Toucher un choix : le panneau se ferme et un point or apparaît sur la date. ✕ ferme sans rien changer. Toucher une autre date change le jour du panneau.
7. Flèches ‹ › de l'en-tête : mois précédent / suivant (trois mois de chaque côté) ; l'en-tête affiche alors le mois parcouru et ses dates grégoriennes (« 10 déc. – 8 janv. 2027 »). Au bout, la flèche s'éteint. Le lendemain, le widget revient seul au mois en cours.
8. Toucher **n'importe quelle date**, même à venir (ex. 2 Chawwal) : l'en-tête affiche cette date (« 2 Chawwal 1448 », « jeudi 7 janvier 2027 »). Pour une date passée ou aujourd'hui, le panneau du jeûne s'ouvre aussi ; pour une date à venir, non. Retoucher la même date revient à aujourd'hui.
9. Toucher le texte de l'en-tête (pas les flèches) : l'appli s'ouvre sur le Suivi, avec les coches et jeûnes faits depuis le widget.
10. Cocher une prière dans l'appli : le widget suit.

### 6. Suivi
1. Prière → Suivi : les prières du jour s'écrivent S D A M I (Soubh) ; les horaires et les notifications gardent « Fajr » (le temps).
2. En bas du Suivi : carte « Cette semaine », une barre par jour (hauteur = prières sur 5), aujourd'hui en or, jours à venir vides. Cocher une prière : la barre du jour monte.
3. Profil → Suivi du jeûne & des prières : même écran, même carte.

### 7. Profil (ajouts)
1. Niveau d'arabe, Badges, Favoris : grisés avec « Bientôt », rien ne se passe au toucher.
2. « Questions fréquentes », juste avant Paramètres : 10 questions ; toucher une question l'ouvre, retoucher la ferme. En anglais, le texte est en anglais ; en arabe, il reste en français (de gauche à droite).

### 8. Accueil
1. Tasbih et Du'a ouvrent leur écran ; Coran, Cours et Découvrir sont grisés avec « Bientôt » (contenu pas encore là).
