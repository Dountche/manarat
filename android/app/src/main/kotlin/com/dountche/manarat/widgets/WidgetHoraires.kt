package com.dountche.manarat.widgets

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.os.SystemClock
import android.view.View
import android.widget.RemoteViews
import com.dountche.manarat.R
import org.json.JSONObject

/** Widget « Horaires de prière » : compte à rebours et horaires du jour. */
class WidgetHoraires : AppWidgetProvider() {
    override fun onUpdate(contexte: Context, gestionnaire: AppWidgetManager, ids: IntArray) {
        ids.forEach { gestionnaire.updateAppWidget(it, construire(contexte, DonneesWidgets.hauteurDp(gestionnaire, it))) }
        DonneesWidgets.planifier(contexte)
    }

    /** Taille changée par l'utilisateur : version compacte sur une seule rangée. */
    override fun onAppWidgetOptionsChanged(
        contexte: Context,
        gestionnaire: AppWidgetManager,
        id: Int,
        options: android.os.Bundle,
    ) {
        gestionnaire.updateAppWidget(id, construire(contexte, DonneesWidgets.hauteurDp(gestionnaire, id)))
    }

    override fun onDisabled(contexte: Context) {
        DonneesWidgets.planifier(contexte)
    }

    companion object {
        private val colonnes = intArrayOf(R.id.w_p0, R.id.w_p1, R.id.w_p2, R.id.w_p3, R.id.w_p4)
        private val noms = intArrayOf(R.id.w_p0_nom, R.id.w_p1_nom, R.id.w_p2_nom, R.id.w_p3_nom, R.id.w_p4_nom)
        private val heures =
            intArrayOf(R.id.w_p0_heure, R.id.w_p1_heure, R.id.w_p2_heure, R.id.w_p3_heure, R.id.w_p4_heure)

        /** En dessous, on masque lieu, date et « Prochaine prière » pour tenir sur une rangée. */
        private const val HAUTEUR_COMPACTE_DP = 110

        fun construire(contexte: Context, hauteurDp: Int = 0): RemoteViews {
            val vue = RemoteViews(contexte.packageName, R.layout.widget_horaires)
            val compact = hauteurDp in 1 until HAUTEUR_COMPACTE_DP
            vue.setViewVisibility(R.id.w_ligne_haut, if (compact) View.GONE else View.VISIBLE)
            vue.setViewVisibility(R.id.w_prochaine_libelle, if (compact) View.GONE else View.VISIBLE)
            vue.setOnClickPendingIntent(R.id.w_racine, DonneesWidgets.ouvrir(contexte, "/priere", 1))
            val donnees = DonneesWidgets.lire(contexte)
                ?: return message(vue, contexte.getString(R.string.widget_ouvrir))
            vue.setInt(R.id.w_racine, "setLayoutDirection",
                if (donnees.optBoolean("rtl")) View.LAYOUT_DIRECTION_RTL else View.LAYOUT_DIRECTION_LTR)

            val maintenant = System.currentTimeMillis()
            val indice = DonneesWidgets.indiceDuJour(donnees, maintenant)
            if (indice < 0) return message(vue, DonneesWidgets.libelle(donnees, "aOuvrir"))
            val jours = DonneesWidgets.jours(donnees)
            val jour = jours.getJSONObject(indice)
            val prieres = jour.optJSONArray("prieres")
            if (prieres == null || prieres.length() < colonnes.size) {
                return message(vue, DonneesWidgets.libelle(donnees, "sansPosition"))
            }

            // Prochaine prière : aujourd'hui, sinon le Fajr du lendemain.
            var prochaine: JSONObject? = null
            var prochaineAujourdhui = -1
            for (i in 0 until prieres.length()) {
                val p = prieres.getJSONObject(i)
                if (p.optLong("instant") > maintenant) {
                    prochaine = p
                    prochaineAujourdhui = i
                    break
                }
            }
            if (prochaine == null && indice + 1 < jours.length()) {
                prochaine = jours.getJSONObject(indice + 1).optJSONArray("prieres")?.optJSONObject(0)
            }
            if (prochaine == null) return message(vue, DonneesWidgets.libelle(donnees, "aOuvrir"))

            vue.setViewVisibility(R.id.w_contenu, View.VISIBLE)
            vue.setViewVisibility(R.id.w_message, View.GONE)
            vue.setTextViewText(R.id.w_lieu, DonneesWidgets.texte(donnees, "lieu") ?: "")
            vue.setTextViewText(R.id.w_hijri, DonneesWidgets.hijri(jour, maintenant).first)
            vue.setTextViewText(R.id.w_prochaine_libelle, DonneesWidgets.libelle(donnees, "prochaine"))
            vue.setTextViewText(R.id.w_prochaine_nom, prochaine.optString("nom"))
            vue.setTextViewText(R.id.w_prochaine_heure, prochaine.optString("heure"))
            // Le lanceur fait défiler le compte à rebours lui-même : aucun réveil chaque seconde.
            val base = SystemClock.elapsedRealtime() + (prochaine.optLong("instant") - maintenant)
            vue.setChronometer(R.id.w_compte, base, DonneesWidgets.libelle(donnees, "dans"), true)
            vue.setChronometerCountDown(R.id.w_compte, true)

            for (i in colonnes.indices) {
                val p = prieres.getJSONObject(i)
                vue.setTextViewText(noms[i], p.optString("abrev"))
                vue.setTextViewText(heures[i], p.optString("heure"))
                vue.setContentDescription(colonnes[i], "${p.optString("nom")}, ${p.optString("heure")}")
                vue.setInt(colonnes[i], "setBackgroundResource",
                    if (i == prochaineAujourdhui) R.drawable.widget_surbrillance else 0)
            }
            return vue
        }

        private fun message(vue: RemoteViews, texte: String): RemoteViews {
            vue.setViewVisibility(R.id.w_contenu, View.GONE)
            vue.setViewVisibility(R.id.w_message, View.VISIBLE)
            vue.setTextViewText(R.id.w_message, texte)
            return vue
        }
    }
}
