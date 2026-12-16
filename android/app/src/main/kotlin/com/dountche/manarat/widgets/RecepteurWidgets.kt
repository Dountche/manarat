package com.dountche.manarat.widgets

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

/** Rafraîchit les widgets à l'heure prévue, au démarrage et au changement d'heure. */
class RecepteurWidgets : BroadcastReceiver() {
    override fun onReceive(contexte: Context, intention: Intent) {
        DonneesWidgets.mettreAJourTous(contexte)
    }
}
