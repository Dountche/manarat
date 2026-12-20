package com.dountche.manarat.widgets

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import org.json.JSONObject

/**
 * Rafraîchit les widgets à l'heure prévue, au démarrage et au changement
 * d'heure ; reçoit aussi les prières cochées dans le widget de suivi.
 */
class RecepteurWidgets : BroadcastReceiver() {
    override fun onReceive(contexte: Context, intention: Intent) {
        if (intention.action == DonneesWidgets.ACTION_PRIERE) {
            val date = intention.getStringExtra(DonneesWidgets.EXTRA_DATE) ?: return
            val cle = intention.getStringExtra(DonneesWidgets.EXTRA_CLE) ?: return
            DonneesWidgets.ajouterAction(
                contexte,
                JSONObject()
                    .put("type", "priere")
                    .put("date", date)
                    .put("cle", cle)
                    .put("valeur", intention.getBooleanExtra(DonneesWidgets.EXTRA_VALEUR, true)),
            )
            return
        }
        DonneesWidgets.mettreAJourTous(contexte)
    }
}
