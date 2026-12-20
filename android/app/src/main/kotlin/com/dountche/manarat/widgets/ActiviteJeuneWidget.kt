package com.dountche.manarat.widgets

import android.app.Activity
import android.app.AlertDialog
import android.content.res.Configuration
import android.os.Bundle
import org.json.JSONArray
import org.json.JSONObject

/**
 * Petite fenêtre ouverte par un toucher sur une date du widget de suivi :
 * « As-tu jeûné ce jour ? », mêmes choix que dans l'appli. Aucun écran de
 * l'appli n'est ouvert ; le choix est mis en file pour l'appli.
 */
class ActiviteJeuneWidget : Activity() {
    override fun onCreate(etat: Bundle?) {
        super.onCreate(etat)
        val date = intent.getStringExtra(DonneesWidgets.EXTRA_DATE)
        val donnees = DonneesWidgets.lire(this)
        val textes = donnees?.optJSONObject("jeune")
        if (date == null || textes == null) {
            finish()
            return
        }
        val ramadan = intent.getBooleanExtra(DonneesWidgets.EXTRA_RAMADAN, false)
        val options = textes.optJSONArray(if (ramadan) "ramadan" else "autres") ?: JSONArray()
        val valeurs = mutableListOf<String?>()
        val libelles = mutableListOf<String>()
        for (i in 0 until options.length()) {
            val o = options.getJSONArray(i)
            valeurs += o.optString(0)
            libelles += o.optString(1)
        }
        valeurs += null
        libelles += textes.optString("non")

        val actuel = actuel(donnees, date)
        val sombre = (resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK) ==
            Configuration.UI_MODE_NIGHT_YES
        val theme = if (sombre) {
            android.R.style.Theme_DeviceDefault_Dialog_Alert
        } else {
            android.R.style.Theme_DeviceDefault_Light_Dialog_Alert
        }
        AlertDialog.Builder(this, theme)
            .setTitle(textes.optString("question"))
            .setSingleChoiceItems(libelles.toTypedArray(), valeurs.indexOf(actuel)) { dialogue, i ->
                DonneesWidgets.ajouterAction(
                    this,
                    JSONObject()
                        .put("type", "jeune")
                        .put("date", date)
                        .put("valeur", valeurs[i] ?: JSONObject.NULL),
                )
                dialogue.dismiss()
            }
            .setOnDismissListener { finish() }
            .show()
    }

    private fun actuel(donnees: JSONObject, date: String): String? {
        val c = DonneesWidgets.caseDuJour(donnees, date) ?: return null
        return if (c.isNull("jeune")) null else c.optString("jeune")
    }
}
