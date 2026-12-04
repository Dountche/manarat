# Module 1 — Prière : tests manuels sur appareil

Rien de cette liste n'a été testé sur un téléphone. À faire sur ton appareil (Android, HyperOS), après
avoir **désinstallé l'ancienne version** (ou effacé ses données) pour repartir d'un premier lancement.
Note pour chaque ligne : OK / KO + capture ou logs.

## Déjà vérifié sans appareil

- `flutter analyze` sans aucune remarque ; 132 tests automatiques verts (localisation et tous ses états,
  planning des notifications, boussole, villes, suivi, Ramadan, libellés, deux parcours d'interface).
- Build APK debug réussi ; permissions finales de l'APK : position approximative, notifications,
  vibration, redémarrage, alarmes exactes. Aucune position précise ni en arrière-plan.
- Rendus d'écran générés en test (français, arabe, clair, sombre) et écran Qibla avec boussole simulée.

## A. Localisation

1. Premier lancement : l'Accueil explique pourquoi la position est nécessaire. **Aucune** boîte de
   dialogue système n'apparaît tant que tu n'as rien touché.
2. « Autoriser la localisation » : la boîte Android apparaît (position approximative ; « Lorsque vous
   utilisez l'appli », « Uniquement cette fois », « Ne pas autoriser »).
3. Accepter : en moins de 15 s, l'Accueil affiche la prochaine prière et le compte à rebours ; l'onglet
   Prière affiche « Abidjan, Côte d'Ivoire · Position automatique » (ou ta ville).
4. Refuser une fois : message + « Réessayer » + « Choisir une ville ». Refuser deux fois :
   « Ouvrir les réglages » ouvre la page de l'appli ; autoriser là-bas puis revenir : les horaires
   apparaissent sans redémarrer.
5. GPS coupé (réglages rapides), sans position mémorisée : « Activer la localisation » ouvre les
   réglages ; l'activer puis revenir : la position est trouvée.
6. « Choisir une ville » : chercher « bouake », choisir Bouaké : horaires mis à jour, « Ville choisie ».
   Fermer et rouvrir l'appli : toujours Bouaké, aucune demande.
7. Position déjà connue puis GPS coupé : les horaires restent affichés avec le bandeau
   « Dernière position connue utilisée ».

## B. Horaires (onglet Prière)

8. Comparer les 5 horaires avec une référence utilisant la même méthode (Ligue islamique mondiale,
   école standard). Écart attendu : 1 à 2 minutes au plus.
9. Entre minuit et Fajr (ex. 00:22) : l'Accueil et l'onglet Prière affichent tous deux « Fajr » et le
   même compte à rebours ; la liste montre les horaires du jour qui commence.
10. Laisser l'appli ouverte au passage d'une prière : le compte à rebours bascule seul sur la suivante.
11. Changer la méthode puis l'école Asr : les horaires changent immédiatement.
12. Toucher la date de la carte verte : l'onglet Suivi s'ouvre sur le calendrier.

## C. Suivi

13. Avant Dhuhr : seules les prières déjà passées sont cochables ; les autres sont grisées
    (appui long : « Pas encore l'heure »).
14. Cocher des prières : la case du jour se colore dans le calendrier, les statistiques suivent.
15. Choisir un jour passé dans le calendrier : ses prières sont cochables. Jour futur : prières et
    jeûne désactivés.
16. Carte Jeûne, jour ordinaire : Surérogatoire / Rattrapage / Non jeûné. Jour de Ramadan (mois
    suivants : Ramadan 1448, vers février–mars 2027) : Jeûné / Non jeûné.
17. Mois précédent / suivant ; en Ramadan, l'événement « Début du Ramadan » apparaît (brouillon).
18. TalkBack : les boutons F D A M I annoncent le nom complet de la prière.

## D. Qibla

19. Téléphone à plat : comparer la direction avec une autre boussole ou une appli de référence.
    Abidjan : la Qibla doit être à **65°** du nord géographique. Donne-moi le résultat : je ne dis pas
    « précis » sans ton test.
20. Tourner lentement sur toi-même : le disque tourne sans saut au passage du nord ; à ±3° de la
    Qibla, vibration légère et cadran vert « Tu es face à la Qibla ».
21. Passer l'appli en arrière-plan puis revenir : la flèche bouge toujours.
22. Près d'un objet métallique : fiabilité « faible » et bandeau « Calibre ta boussole ».

## E. Notifications

23. Réglages adhan → « Autoriser les notifications » : la boîte Android apparaît à ce moment-là
    (jamais au lancement), puis la proposition « Conseils » (fiabilité).
24. « Autoriser les alarmes exactes » : l'écran système « Alarmes et rappels » s'ouvre ; l'activer,
    revenir : « Alarmes exactes : à la minute près ».
25. « Envoyer une notification de test » : notification immédiate avec le son du téléphone ;
    choisir « Silencieux (vibration) » puis renvoyer : vibration seule.
26. Attendre la prochaine prière, écran verrouillé : notification à la minute affichée.
27. Rappel 10 min : un rappel « <Prière> dans 10 min » arrive 10 minutes avant.
28. Redémarrer le téléphone : la notification suivante arrive quand même.
29. Xiaomi/HyperOS : suivre « Fiabilité des notifications » (démarrage automatique, batterie sans
    restriction, appli verrouillée dans les récentes), puis vérifier après plusieurs heures de veille.
30. Version debug : « Diagnostic des notifications » liste les notifications des 6 prochains jours.

## F. Données

31. Profil → « Effacer mes données locales » → confirmer : retour à l'explication de localisation sur
    l'Accueil, suivi vidé.
