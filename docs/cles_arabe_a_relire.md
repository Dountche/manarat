# Clés arabes à relire

Valeurs de `lib/coeur/l10n/app_ar.arb` qui ne sont pas une traduction arabe relue :
- **repli** : l'interface arabe affiche pour l'instant le texte anglais (module Prière) ou français (module Paramètres) ;
- **à vérifier** : arabe repris d'une source (paquet `hijri` pour les mois) ou nom de langue.

Pour valider une clé : remplacer la valeur arabe dans `app_ar.arb`, lancer `flutter gen-l10n`, retirer la ligne d'ici.

| Clé | Français | Anglais | Valeur arabe actuelle | État |
|---|---|---|---|---|
| `oui` | Oui | Yes | Yes | repli |
| `non` | Non | No | No | repli |
| `priereCalcul` | Calcul des horaires | Prayer time calculation | Prayer time calculation | repli |
| `priereEcoleStandardDetail` | Standard (chaféite, malikite, hanbalite) | Standard (Shafi'i, Maliki, Hanbali) | Standard (Shafi'i, Maliki, Hanbali) | repli |
| `methodeLigueIslamique` | Ligue islamique mondiale | Muslim World League | Muslim World League | repli |
| `methodeEgypte` | Autorité égyptienne | Egyptian General Authority | Egyptian General Authority | repli |
| `methodeKarachi` | Université de Karachi | University of Karachi | University of Karachi | repli |
| `methodeUmmAlQura` | Umm al-Qura (La Mecque) | Umm al-Qura (Makkah) | Umm al-Qura (Makkah) | repli |
| `methodeDubai` | Dubaï | Dubai | Dubai | repli |
| `methodeQatar` | Qatar | Qatar | Qatar | repli |
| `methodeKoweit` | Koweït | Kuwait | Kuwait | repli |
| `methodeMoonsighting` | Moonsighting Committee | Moonsighting Committee | Moonsighting Committee | repli |
| `methodeSingapour` | Singapour | Singapore | Singapore | repli |
| `methodeTurquie` | Turquie (Diyanet) | Turkey (Diyanet) | Turkey (Diyanet) | repli |
| `methodeTeheran` | Institut de géophysique de Téhéran | Institute of Geophysics, Tehran | Institute of Geophysics, Tehran | repli |
| `methodeAmeriqueNord` | ISNA (Amérique du Nord) | ISNA (North America) | ISNA (North America) | repli |
| `moisHegirien1` | Mouharram | Muharram | محرم | à vérifier |
| `moisHegirien2` | Safar | Safar | صفر | à vérifier |
| `moisHegirien3` | Rabiʿ al-Awwal | Rabi' al-Awwal | ربيع الاول | à vérifier |
| `moisHegirien4` | Rabiʿ ath-Thani | Rabi' al-Thani | ربيع الثاني | à vérifier |
| `moisHegirien5` | Joumada al-Oula | Jumada al-Ula | جمادى الأول | à vérifier |
| `moisHegirien6` | Joumada ath-Thania | Jumada al-Thani | جمادى الثاني | à vérifier |
| `moisHegirien7` | Rajab | Rajab | رجب | à vérifier |
| `moisHegirien8` | Chaʿbane | Sha'ban | شعبان | à vérifier |
| `moisHegirien9` | Ramadan | Ramadan | رمضان | à vérifier |
| `moisHegirien10` | Chawwal | Shawwal | شوال | à vérifier |
| `moisHegirien11` | Dhoul Qiʿda | Dhu al-Qi'dah | ذو القعدة | à vérifier |
| `moisHegirien12` | Dhoul Hijja | Dhu al-Hijjah | ذو الحجة | à vérifier |
| `dirNE` | N-E | NE | NE | repli |
| `dirSE` | S-E | SE | SE | repli |
| `dirSO` | S-O | SW | SW | repli |
| `dirNO` | N-O | NW | NW | repli |
| `localisationTitre` | Ta position | Your location | Your location | repli |
| `localisationExplication` | Manārat a besoin de ta position approximative pour calculer les horaires de prière et la direction de la Qibla. Elle reste sur ton téléphone et n'est jamais envoyée. | Manārat needs your approximate location to calculate prayer times and the Qibla direction. It stays on your phone and is never sent. | Manārat needs your approximate location to calculate prayer times and the Qibla direction. It stays on your phone and is never sent. | repli |
| `localisationAutoriser` | Autoriser la localisation | Allow location | Allow location | repli |
| `localisationRecherche` | Recherche de ta position… | Finding your location… | Finding your location… | repli |
| `localisationRefusee` | Tu as refusé l'accès à ta position. Autorise-le ou choisis une ville. | You denied location access. Allow it or choose a city. | You denied location access. Allow it or choose a city. | repli |
| `localisationBloquee` | L'accès à ta position est bloqué. Autorise-le dans les réglages du téléphone ou choisis une ville. | Location access is blocked. Allow it in your phone settings or choose a city. | Location access is blocked. Allow it in your phone settings or choose a city. | repli |
| `localisationOuvrirReglages` | Ouvrir les réglages | Open settings | Open settings | repli |
| `localisationGpsCoupe` | La localisation du téléphone est désactivée. Active-la ou choisis une ville. | Location is turned off on your phone. Turn it on or choose a city. | Location is turned off on your phone. Turn it on or choose a city. | repli |
| `localisationActiver` | Activer la localisation | Turn on location | Turn on location | repli |
| `localisationEchec` | Position introuvable pour le moment. Réessaie ou choisis une ville. | Location not found for now. Try again or choose a city. | Location not found for now. Try again or choose a city. | repli |
| `localisationChoisirVille` | Choisir une ville | Choose a city | Choose a city | repli |
| `localisationDernierePosition` | Dernière position connue utilisée. | Using last known location. | Using last known location. | repli |
| `localisationUtiliserMaPosition` | Utiliser ma position | Use my location | Use my location | repli |
| `localisationRechercherVille` | Rechercher une ville | Search for a city | Search for a city | repli |
| `localisationAucuneVille` | Aucune ville trouvée. | No city found. | No city found. | repli |
| `localisationRequiseHoraires` | Définis ta position pour afficher les horaires | Set your location to see prayer times | Set your location to see prayer times | repli |
| `localisationRequiseQibla` | Définis ta position pour connaître la direction de la Qibla. | Set your location to find the Qibla direction. | Set your location to find the Qibla direction. | repli |
| `localisationNonDefinie` | Position non définie | Location not set | Location not set | repli |
| `localisationModeAuto` | Position automatique | Automatic location | Automatic location | repli |
| `localisationModeManuel` | Ville choisie | Chosen city | Chosen city | repli |
| `localisationModeApproximatif` | Position approximative | Approximate location | Approximate location | repli |
| `localisationPreciser` | Position approximative : touche pour autoriser la position précise (commune exacte). | Approximate location: tap to allow precise location (exact district). | Approximate location: tap to allow precise location (exact district). | repli |
| `localisationChanger` | Changer | Change | Change | repli |
| `lieuPresDe` | Près de {lieu} | Near {lieu} | Near {lieu} | repli |
| `qiblaDepuisNord` | depuis le nord géographique | from true north | from true north | repli |
| `qiblaOuvrirBoussole` | Ouvrir la boussole | Open the compass | Open the compass | repli |
| `qiblaFaceA` | Tu es face à la Qibla | You are facing the Qibla | You are facing the Qibla | repli |
| `qiblaTournerDroite` | Tourne de {degres}° vers la droite | Turn {degres}° to the right | Turn {degres}° to the right | repli |
| `qiblaTournerGauche` | Tourne de {degres}° vers la gauche | Turn {degres}° to the left | Turn {degres}° to the left | repli |
| `qiblaCalibrer` | Calibre ta boussole : décris lentement un 8 avec le téléphone, loin des objets métalliques et des appareils électriques. | Calibrate your compass: slowly draw a figure 8 with your phone, away from metal objects and electrical devices. | Calibrate your compass: slowly draw a figure 8 with your phone, away from metal objects and electrical devices. | repli |
| `qiblaCommentCalibrer` | Comment calibrer la boussole ? | How to calibrate the compass? | How to calibrate the compass? | repli |
| `qiblaDirectionStatique` | La Qibla est à {degres}° du nord géographique, dans le sens des aiguilles d'une montre. | The Qibla is {degres}° from true north, clockwise. | The Qibla is {degres}° from true north, clockwise. | repli |
| `qiblaLectureBoussole` | Lecture de la boussole… | Reading the compass… | Reading the compass… | repli |
| `qiblaFiabilite` | Fiabilité : {niveau} | Reliability: {niveau} | Reliability: {niveau} | repli |
| `qiblaFiabiliteHaute` | élevée | high | high | repli |
| `qiblaFiabiliteMoyenne` | moyenne | medium | medium | repli |
| `qiblaFiabiliteFaible` | faible | low | low | repli |
| `qiblaFiabiliteInconnue` | inconnue | unknown | unknown | repli |
| `suiviJourAVenir` | Jour à venir | Upcoming day | Upcoming day | repli |
| `suiviPositionRequise` | Définis ta position pour cocher les prières d'aujourd'hui. | Set your location to check off today's prayers. | Set your location to check off today's prayers. | repli |
| `suiviEvenementsMois` | Événements du mois | This month's events | This month's events | repli |
| `contenuBrouillon` | brouillon | draft | draft | repli |
| `priereEvenementNouvelAn` | Nouvel an hégirien | Islamic New Year | Islamic New Year | repli |
| `priereAjustements` | Ajustement ± minutes | Manual adjustment ± minutes | Manual adjustment ± minutes | repli |
| `priereAjustementValeur` | {valeur} min | {valeur} min | {valeur} min | repli |
| `ajustementMoins` | Diminuer | Decrease | Decrease | repli |
| `ajustementPlus` | Augmenter | Increase | Increase | repli |
| `notifSonAdhan` | Son de l'adhan | Adhan sound | Adhan sound | repli |
| `sonAdhanSysteme` | Son par défaut du téléphone | Phone's default sound | Phone's default sound | repli |
| `sonAdhanSilencieux` | Silencieux (vibration) | Silent (vibration) | Silent (vibration) | repli |
| `notifAutresAdhans` | D'autres voix d'adhan seront ajoutées plus tard. | More adhan voices will be added later. | More adhan voices will be added later. | repli |
| `notifTest` | Envoyer une notification de test | Send a test notification | Send a test notification | repli |
| `notifTestTitre` | Notification de test | Test notification | Test notification | repli |
| `notifTestCorps` | Les notifications d'adhan fonctionnent sur ce téléphone. | Adhan notifications work on this phone. | Adhan notifications work on this phone. | repli |
| `notifCorpsAdhan` | C'est l'heure de la prière. | It is time for prayer. | It is time for prayer. | repli |
| `notifTitreRappel` | {priere} dans {minutes} min | {priere} in {minutes} min | {priere} in {minutes} min | repli |
| `notifCorpsRappel` | À {heure} | At {heure} | At {heure} | repli |
| `notifCanalAdhan` | Adhan — {son} | Adhan — {son} | Adhan — {son} | repli |
| `notifCanalAdhanDescription` | Notification à l'heure de chaque prière | Notification at the time of each prayer | Notification at the time of each prayer | repli |
| `notifCanalRappel` | Rappels avant la prière | Reminders before prayer | Reminders before prayer | repli |
| `notifCanalRappelDescription` | Rappel quelques minutes avant chaque prière | Reminder a few minutes before each prayer | Reminder a few minutes before each prayer | repli |
| `notifIndisponibles` | Notifications indisponibles sur cet appareil | Notifications not available on this device | Notifications not available on this device | repli |
| `notifNonAutorisees` | Notifications non autorisées | Notifications not allowed | Notifications not allowed | repli |
| `notifPermissionTitre` | Notifications d'adhan | Adhan notifications | Adhan notifications | repli |
| `notifPermissionExplication` | Autorise les notifications pour être prévenu à l'heure de chaque prière, même téléphone verrouillé. | Allow notifications to be alerted at the time of each prayer, even when your phone is locked. | Allow notifications to be alerted at the time of each prayer, even when your phone is locked. | repli |
| `notifAutoriser` | Autoriser les notifications | Allow notifications | Allow notifications | repli |
| `notifRefusees` | Notifications refusées. Tu peux les autoriser dans les réglages du téléphone. | Notifications denied. You can allow them in your phone settings. | Notifications denied. You can allow them in your phone settings. | repli |
| `notifModeExact` | Alarmes exactes : à la minute près | Exact alarms: on the minute | Exact alarms: on the minute | repli |
| `notifModeInexact` | Alarmes exactes non autorisées : la notification peut arriver avec quelques minutes de retard | Exact alarms not allowed: notifications may arrive a few minutes late | Exact alarms not allowed: notifications may arrive a few minutes late | repli |
| `notifAlarmesExactesExplication` | Pour une notification à la minute près, autorise « Alarmes et rappels » pour Manārat. | For notifications on the minute, allow "Alarms & reminders" for Manārat. | For notifications on the minute, allow "Alarms & reminders" for Manārat. | repli |
| `notifAutoriserAlarmes` | Autoriser les alarmes exactes | Allow exact alarms | Allow exact alarms | repli |
| `notifFiabiliteTitre` | Fiabilité des notifications | Notification reliability | Notification reliability | repli |
| `notifFiabiliteSuggestion` | Sur certains téléphones, l'économie d'énergie bloque les notifications programmées. | On some phones, battery saving blocks scheduled notifications. | On some phones, battery saving blocks scheduled notifications. | repli |
| `notifFiabiliteVoir` | Conseils | Tips | Tips | repli |
| `notifFiabiliteIntro` | Sur certains téléphones (Xiaomi, Redmi, POCO, Huawei, Oppo, Vivo…), l'économie d'énergie supprime les notifications programmées. Pour recevoir l'adhan à l'heure : | On some phones (Xiaomi, Redmi, POCO, Huawei, Oppo, Vivo…), battery saving removes scheduled notifications. To receive the adhan on time: | On some phones (Xiaomi, Redmi, POCO, Huawei, Oppo, Vivo…), battery saving removes scheduled notifications. To receive the adhan on time: | repli |
| `notifFiabiliteEtape1` | Autorise le démarrage automatique de Manārat. | Allow Manārat to start automatically (autostart). | Allow Manārat to start automatically (autostart). | repli |
| `notifFiabiliteEtape2` | Batterie : choisis « Aucune restriction » pour Manārat. | Battery: choose "No restrictions" for Manārat. | Battery: choose "No restrictions" for Manārat. | repli |
| `notifFiabiliteEtape3` | Verrouille Manārat dans les applis récentes (icône de cadenas). | Lock Manārat in recent apps (padlock icon). | Lock Manārat in recent apps (padlock icon). | repli |
| `notifFiabiliteOuvrir` | Ouvrir les réglages de l'appli | Open app settings | Open app settings | repli |
| `notifFiabiliteNote` | Le nom exact de ces réglages varie selon le téléphone. Le démarrage automatique se trouve souvent dans l'appli Sécurité. | The exact name of these settings varies by phone. Autostart is often found in the Security app. | The exact name of these settings varies by phone. Autostart is often found in the Security app. | repli |
| `notifDiagnostic` | Diagnostic des notifications | Notification diagnostics | Notification diagnostics | repli |
| `notifDiagDisponible` | Notifications disponibles | Notifications available | Notifications available | repli |
| `notifDiagAutorisees` | Notifications autorisées | Notifications allowed | Notifications allowed | repli |
| `notifDiagExactes` | Alarmes exactes | Exact alarms | Exact alarms | repli |
| `notifDiagEnAttente` | {n, plural, =0{Aucune notification en attente sur l'appareil} =1{1 notification en attente sur l'appareil} other{{n} notifications en attente sur l'appareil}} | {n, plural, =0{No pending notification on the device} =1{1 pending notification on the device} other{{n} pending notifications on the device}} | {n, plural, =0{No pending notification on the device} =1{1 pending notification on the device} other{{n} pending notifications on the device}} | repli |
| `notifDiagDerniere` | Dernière programmation : {date} | Last scheduled: {date} | Last scheduled: {date} | repli |
| `notifPlanifieesNombre` | {n, plural, =0{Aucune notification programmée} =1{1 notification programmée} other{{n} notifications programmées}} | {n, plural, =0{No scheduled notification} =1{1 scheduled notification} other{{n} scheduled notifications}} | {n, plural, =0{No scheduled notification} =1{1 scheduled notification} other{{n} scheduled notifications}} | repli |
| `notifAucunePlanifiee` | Aucune notification programmée. | No scheduled notification. | No scheduled notification. | repli |
| `jeuneQuestion` | As-tu jeûné ce jour ? | Did you fast this day? | Did you fast this day? | repli |
| `jeuneSurerogatoire` | Surérogatoire | Supererogatory | Supererogatory | repli |
| `jeuneRattrapage` | Rattrapage | Make-up | Make-up | repli |
| `jeuneNon` | Non jeûné | Not fasted | Not fasted | repli |
| `jeuneOui` | Jeûné | Fasted | Fasted | repli |
| `jeuneSupprimer` | Supprimer | Remove | Remove | repli |
| `jeuneDecalageRamadan` | Décalage début Ramadan | Ramadan start offset | Ramadan start offset | repli |
| `jeuneDecalageJour` | {n} jour | {n} day | {n} day | repli |
| `calendrierChangeDateMaghrib` | Date hégirienne change au Maghrib | Hijri date changes at Maghrib | Hijri date changes at Maghrib | repli |
| `calendrierChangeDateMinuit` | Date hégirienne change à minuit | Hijri date changes at midnight | Hijri date changes at midnight | repli |
| `suiviPriereFuture` | Pas encore l'heure | Not yet time | Not yet time | repli |
| `profilEffacerDonnees` | Effacer mes données locales | Erase my local data | Erase my local data | repli |
| `profilEffacerBouton` | Effacer | Erase | Erase | repli |
| `hadithNiyyahIntro` | Le Prophète ﷺ a dit : | The Prophet ﷺ said: | The Prophet ﷺ said: | repli |
| `hadithNiyyahTexte` | « Les actes ne valent que par les intentions, et chaque homme n'aura que ce qu'il a eu réellement l'intention de faire. » | "Actions are but by intentions, and every person will have only what they intended." | "Actions are but by intentions, and every person will have only what they intended." | repli |
| `hadithNiyyahSource` | Rapporté par Al-Bukhârî & Muslim — Livre des Révélations, hadith n°1 | Reported by Al-Bukhārī & Muslim — Book of Revelation, hadith no. 1 | Reported by Al-Bukhārī & Muslim — Book of Revelation, hadith no. 1 | repli |
| `reglagesTailleNormal` | Normal | Normal | Normal | repli |
| `reglagesTailleGrand` | Grand | Large | Grand | repli |
| `reglagesTailleTresGrand` | Très grand | Extra large | Très grand | repli |
| `reglagesApercuTexte` | Aperçu : le texte de l'appli s'affiche à cette taille. | Preview: the app's text is shown at this size. | Aperçu : le texte de l'appli s'affiche à cette taille. | repli |
| `reglagesTelechargements` | Téléchargements | Downloads | Téléchargements | repli |
| `telechargementsVide` | Aucun téléchargement pour le moment. Le Coran et l'audio apparaîtront ici. | No downloads yet. The Quran and audio will appear here. | Aucun téléchargement pour le moment. Le Coran et l'audio apparaîtront ici. | repli |
| `telechargementsEspace` | Espace utilisé : {taille} Mo | Space used: {taille} MB | Espace utilisé : {taille} Mo | repli |
| `reglagesLecteurDetecte` | Détecté | Detected | Détecté | repli |
| `reglagesLecteurNonDetecte` | Non détecté | Not detected | Non détecté | repli |
| `reglagesLecteurExplication` | Manārat est compatible avec TalkBack (Android) et VoiceOver (iPhone) : boutons, horaires et compteurs sont annoncés. Le lecteur d'écran s'active dans les réglages d'accessibilité du téléphone. | Manārat works with TalkBack (Android) and VoiceOver (iPhone): buttons, prayer times and counters are announced. The screen reader is turned on in your phone's accessibility settings. | Manārat est compatible avec TalkBack (Android) et VoiceOver (iPhone) : boutons, horaires et compteurs sont annoncés. Le lecteur d'écran s'active dans les réglages d'accessibilité du téléphone. | repli |
| `reglagesContrasteSysteme` | Activé par le téléphone | Turned on by your phone | Activé par le téléphone | repli |
| `notifAutorisees` | Notifications autorisées | Notifications allowed | Notifications autorisées | repli |
| `langueFrancais` | Français | Français | Français | repli |
| `langueAnglais` | English | English | English | repli |
| `langueArabe` | العربية | العربية | العربية | à vérifier |
| `widgetProchainePriere` | Prochaine prière | Next prayer | Prochaine prière | repli |
| `widgetDans` | dans %s | in %s | dans %s | repli |
| `widgetSansPosition` | Ouvre Manārat pour choisir ta position | Open Manārat to set your location | Ouvre Manārat pour choisir ta position | repli |
| `widgetAOuvrir` | Ouvre Manārat pour mettre à jour | Open Manārat to refresh | Ouvre Manārat pour mettre à jour | repli |
| `widgetPrieres` | Prières | Prayers | Prières | repli |
| `widgetJeune` | Jeûne | Fast | Jeûne | repli |
| `widgetPasDeJeune` | Pas de jeûne noté | No fast logged | Pas de jeûne noté | repli |
| `widgetPriereFaite` | {priere} : accomplie | {priere}: done | {priere} : accomplie | repli |
| `widgetPriereNonFaite` | {priere} : non notée | {priere}: not logged | {priere} : non notée | repli |
| `profilDonneesLocales` | Tes données restent sur ce téléphone. | Your data stays on this phone. | Tes données restent sur ce téléphone. | repli |
| `profilSerie` | {n, plural, =1{série 1 jour} other{série {n} jours}} | {n, plural, =1{1-day streak} other{{n}-day streak}} | {n, plural, =1{série 1 jour} other{série {n} jours}} | repli |
| `profilSerieZero` | Commence ta série aujourd'hui | Start your streak today | Commence ta série aujourd'hui | repli |
| `profilPrenomTitre` | Ton prénom | Your first name | Ton prénom | repli |
| `profilPrenomAide` | Facultatif. Il reste sur ce téléphone et n'est jamais envoyé. | Optional. It stays on this phone and is never sent. | Facultatif. Il reste sur ce téléphone et n'est jamais envoyé. | repli |
| `profilModifierPrenom` | Modifier le prénom | Edit first name | Modifier le prénom | repli |
| `enregistrer` | Enregistrer | Save | Enregistrer | repli |
| `profilExportSujet` | Mes données Manārat | My Manārat data | Mes données Manārat | repli |
| `profilExportErreur` | L'export n'a pas pu être préparé. | The export could not be prepared. | L'export n'a pas pu être préparé. | repli |
| `profilEffacerConfirmation` | Seront effacés de ce téléphone : • ton journal des prières • ton journal des jeûnes • tes compteurs de tasbih • tous tes réglages : prénom, thème, langue, taille du texte, position choisie, calcul des horaires, adhan et rappels • les notifications de prière programmées  Cette action est irréversible. | The following will be deleted from this phone: • your prayer log • your fasting log • your tasbih counts • all your settings: first name, theme, language, text size, chosen location, prayer time calculation, adhan and reminders • scheduled prayer notifications  This cannot be undone. | Seront effacés de ce téléphone : • ton journal des prières • ton journal des jeûnes • tes compteurs de tasbih • tous tes réglages : prénom, thème, langue, taille du texte, position choisie, calcul des horaires, adhan et rappels • les notifications de prière programmées  Cette action est irréversible. | repli |
| `profilEffacerFait` | Données locales effacées | Local data deleted | Données locales effacées | repli |
| `accueilSalutationPrenom` | Salam ʿalaykum, {prenom} | As Salamou'alaykoum, {prenom} | السّلام عليكم، {prenom} | à vérifier (salutation arabe existante + virgule arabe) |
| `aProposTitre` | À propos | About | À propos | repli |
| `aProposSlogan` | Gratuite, sans publicité, sans pistage, open source | Free, no ads, no tracking, open source | Gratuite, sans publicité, sans pistage, open source | repli |
| `aProposVersion` | Version {version} (build {build}) | Version {version} (build {build}) | Version {version} (build {build}) | repli |
| `aProposCredits` | Crédits & licences | Credits & licences | Crédits & licences | repli |
| `aProposConfidentialite` | Politique de confidentialité | Privacy policy | Politique de confidentialité | repli |
| `aProposSignaler` | Signaler une erreur | Report a problem | Signaler une erreur | repli |
| `aProposCodeSource` | Code source | Source code | Code source | repli |
| `creditsPolices` | Polices | Fonts | Polices | repli |
| `creditsIcones` | Icônes | Icons | Icônes | repli |
| `creditsIconesPerso` | Icônes personnalisées (Kaaba, mihrab, minaret, mushaf, tasbih…) dessinées pour Manārat dans le style de Lucide. | Custom icons (Kaaba, mihrab, minaret, mushaf, tasbih…) drawn for Manārat in the Lucide style. | Icônes personnalisées (Kaaba, mihrab, minaret, mushaf, tasbih…) dessinées pour Manārat dans le style de Lucide. | repli |
| `creditsCalcul` | Calcul des horaires | Prayer time calculation | Calcul des horaires | repli |
| `creditsCalendrier` | Calendrier hégirien | Hijri calendar | Calendrier hégirien | repli |
| `creditsLicencesPaquets` | Licences des paquets | Package licences | Licences des paquets | repli |
| `creditsLicencesPaquetsDetail` | Licences complètes des bibliothèques et des polices | Full licences of libraries and fonts | Licences complètes des bibliothèques et des polices | repli |
| `signalerCategorie` | Catégorie | Category | Catégorie | repli |
| `signalerBug` | Bug | Bug | Bug | repli |
| `signalerContenu` | Erreur de contenu | Content error | Erreur de contenu | repli |
| `signalerSuggestion` | Suggestion | Suggestion | Suggestion | repli |
| `signalerMessage` | Ton message | Your message | Ton message | repli |
| `signalerInclureInfos` | Inclure la version et le système | Include app version and system | Inclure la version et le système | repli |
| `signalerEcrire` | Écrire l'e-mail | Write the e-mail | Écrire l'e-mail | repli |
| `signalerAide` | Ton application e-mail s'ouvre avec le message prêt ; rien n'est envoyé sans toi. | Your e-mail app opens with the message ready; nothing is sent without you. | Ton application e-mail s'ouvre avec le message prêt ; rien n'est envoyé sans toi. | repli |
| `signalerAucuneAppli` | Aucune application e-mail trouvée. | No e-mail app found. | Aucune application e-mail trouvée. | repli |
| `texteNonCharge` | Le texte n'a pas pu être chargé. | The text could not be loaded. | Le texte n'a pas pu être chargé. | repli |
| `lienNonOuvert` | Le lien n'a pas pu être ouvert. | The link could not be opened. | Le lien n'a pas pu être ouvert. | repli |
| `tasbihObjectif` | Objectif : {n} | Goal: {n} | Objectif : {n} | repli |
| `tasbihSansObjectif` | Sans objectif | No goal | Sans objectif | repli |
| `tasbihLibre` | Libre | Free | Libre | repli |
| `tasbihCompter` | Compter, {n} | Count, {n} | Compter, {n} | repli |
| `tasbihObjectifAtteint` | Objectif atteint : {n} | Goal reached: {n} | Objectif atteint : {n} | repli |
| `tasbihRemettreAZero` | Remettre à zéro | Reset | Remettre à zéro | repli |
| `tasbihRemettreConfirmation` | Revenir au début de la série, compteur à zéro ? Les nombres d'aujourd'hui et le total sont conservés. | Go back to the start of the series with the counter at zero? Today's count and the total are kept. | Revenir au début de la série, compteur à zéro ? Les nombres d'aujourd'hui et le total sont conservés. | repli |
| `tasbihAnnuler` | Annuler le dernier | Undo last | Annuler le dernier | repli |
| `tasbihAujourdhui` | Aujourd'hui | Today | Aujourd'hui | repli |
| `tasbihTotal` | Total | Total | Total | repli |
| `tasbihPhraseLibre` | Sans phrase (libre) | No phrase (free) | Sans phrase (libre) | repli |
| `tasbihReglages` | Réglages du tasbih | Tasbih settings | Réglages du tasbih | repli |
| `tasbihVibration` | Vibration | Vibration | Vibration | repli |
| `tasbihEcranAllume` | Garder l'écran allumé | Keep screen on | Garder l'écran allumé | repli |
| `duaTasbihDetail` | Compteur et objectif | Counter and goal | Compteur et objectif | repli |
| `duaInvocations` | Invocations | Invocations | Invocations | repli |
| `priereAbrevFajr` | F | F | F | à vérifier (lettre latine) |
| `priereAbrevDhuhr` | D | D | D | à vérifier (lettre latine) |
| `priereAbrevAsr` | A | A | A | à vérifier (lettre latine) |
| `priereAbrevMaghrib` | M | M | M | à vérifier (lettre latine) |
| `priereAbrevIsha` | I | I | I | à vérifier (lettre latine) |
| `dirN` | N | N | N | à vérifier (lettre latine) |
| `dirE` | E | E | E | à vérifier (lettre latine) |
| `dirS` | S | S | S | à vérifier (lettre latine) |
| `abrevNord` | N | N | N | à vérifier (lettre latine) |
| `abrevSud` | S | S | S | à vérifier (lettre latine) |
| `abrevEst` | E | E | E | à vérifier (lettre latine) |
| `tasbihSon` | Bip à l'objectif | Beep at goal | Bip à l'objectif | repli |
| `tasbihChoisirSerie` | Choisir les dhikr | Choose the dhikr | Choisir les dhikr | repli |
| `tasbihChoisirSerieAide` | Coche un ou plusieurs dhikr : ils s'enchaînent dans cet ordre. | Tick one or more dhikr: they follow in this order. | Coche un ou plusieurs dhikr : ils s'enchaînent dans cet ordre. | repli |
| `tasbihValider` | Valider | Confirm | Valider | repli |
| `tasbihToucherSuivant` | Touche le cercle pour passer au dhikr suivant | Tap the circle for the next dhikr | Touche le cercle pour passer au dhikr suivant | repli |
| `tasbihToucherRecommencer` | Série terminée — touche le cercle pour recommencer | Series complete — tap the circle to start again | Série terminée — touche le cercle pour recommencer | repli |
| `tasbihSeriesTerminees` | {n, plural, =1{1 série terminée} other{{n} séries terminées}} | {n, plural, =1{1 series complete} other{{n} series complete}} | {n, plural, =1{1 série terminée} other{{n} séries terminées}} | repli |
| `tasbihCompterSuivant` | Objectif atteint, {n}. Toucher pour le dhikr suivant | Goal reached, {n}. Tap for the next dhikr | Objectif atteint, {n}. Toucher pour le dhikr suivant | repli |
| `tasbihDefilerAide` | Fais glisser vers le haut ou le bas pour changer de dhikr | Swipe up or down to change dhikr | Fais glisser vers le haut ou le bas pour changer de dhikr | repli |
| `priereSoubh` | Soubh | Subh | Soubh | repli (nom de la prière, distinct du temps Fajr) |
| `priereAbrevSoubh` | S | S | S | à vérifier (lettre latine) |
| `profilNiveauArabe` | Niveau d'arabe | Arabic level | Niveau d'arabe | repli |
| `profilBadges` | Badges | Badges | Badges | repli |
| `profilFavoris` | Favoris | Favourites | Favoris | repli |
| `suiviCetteSemaine` | Cette semaine | This week | Cette semaine | repli |
| `suiviBarreJour` | {jour} : {fait} prières sur 5 | {jour}: {fait} of 5 prayers | {jour} : {fait} prières sur 5 | repli |
| `profilFaq` | Questions fréquentes | Frequently asked questions | Questions fréquentes | repli |
| `lancementPromesse` | Un phare pour chaque pas | A beacon for every step | Un phare pour chaque pas | repli |
| `lancementEngagements` | Gratuit · Sans pub · Open source | Free · No ads · Open source | Gratuit · Sans pub · Open source | repli |

Les formats sans mot (`{degrees}° {direction}`, `{fait} / {total}`, coordonnées, `{priere} · {heure}`) n'ont rien à traduire.

La FAQ de l'appli (`assets/content/faq_appli.json`) n'existe qu'en français et en anglais : l'interface arabe affiche le français.
