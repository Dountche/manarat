package com.dountche.manarat.widgets

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import org.json.JSONObject

/**
 * Rafraîchit les widgets à l'heure prévue, au démarrage et au changement
 * d'heure ; reçoit aussi les touchers du widget de suivi (prière cochée,
 * date choisie, jeûne noté, panneau fermé).
 */
class RecepteurWidgets : BroadcastReceiver() {
    override fun onReceive(contexte: Context, intention: Intent) {
        val date = intention.getStringExtra(DonneesWidgets.EXTRA_DATE)
        when (intention.action) {
            DonneesWidgets.ACTION_PRIERE -> {
                val cle = intention.getStringExtra(DonneesWidgets.EXTRA_CLE) ?: return
                DonneesWidgets.ajouterAction(
                    contexte,
                    JSONObject()
                        .put("type", "priere")
                        .put("date", date ?: return)
                        .put("cle", cle)
                        .put("valeur", intention.getBooleanExtra(DonneesWidgets.EXTRA_VALEUR, true)),
                )
            }
            DonneesWidgets.ACTION_SELECTION -> DonneesWidgets.choisirSelection(contexte, date)
            DonneesWidgets.ACTION_FERMER -> DonneesWidgets.choisirSelection(contexte, null)
            DonneesWidgets.ACTION_MOIS ->
                DonneesWidgets.changerMois(contexte, intention.getIntExtra(DonneesWidgets.EXTRA_DELTA, 0))
            DonneesWidgets.ACTION_JEUNE -> DonneesWidgets.noterJeune(
                contexte,
                date ?: return,
                intention.getStringExtra(DonneesWidgets.EXTRA_VALEUR),
            )
            else -> DonneesWidgets.mettreAJourTous(contexte)
        }
    }
}
