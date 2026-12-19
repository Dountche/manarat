package com.dountche.manarat.widgets

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.view.View
import android.widget.RemoteViews
import com.dountche.manarat.R

/** Widget « Calendrier et suivi » : date hégirienne, prières et jeûne du jour. */
class WidgetSuivi : AppWidgetProvider() {
    override fun onUpdate(contexte: Context, gestionnaire: AppWidgetManager, ids: IntArray) {
        val vue = construire(contexte)
        ids.forEach { gestionnaire.updateAppWidget(it, vue) }
        DonneesWidgets.planifier(contexte)
    }

    override fun onDisabled(contexte: Context) {
        DonneesWidgets.planifier(contexte)
    }

    companion object {
        private val colonnes = intArrayOf(R.id.w_s0, R.id.w_s1, R.id.w_s2, R.id.w_s3, R.id.w_s4)
        private val pastilles = intArrayOf(
            R.id.w_s0_pastille, R.id.w_s1_pastille, R.id.w_s2_pastille, R.id.w_s3_pastille, R.id.w_s4_pastille
        )
        private val noms = intArrayOf(R.id.w_s0_nom, R.id.w_s1_nom, R.id.w_s2_nom, R.id.w_s3_nom, R.id.w_s4_nom)

        fun construire(contexte: Context): RemoteViews {
            val vue = RemoteViews(contexte.packageName, R.layout.widget_suivi)
            vue.setOnClickPendingIntent(R.id.w_racine, DonneesWidgets.ouvrir(contexte, "/profil/suivi", 2))
            val donnees = DonneesWidgets.lire(contexte)
                ?: return message(vue, contexte.getString(R.string.widget_ouvrir))
            vue.setInt(R.id.w_racine, "setLayoutDirection",
                if (donnees.optBoolean("rtl")) View.LAYOUT_DIRECTION_RTL else View.LAYOUT_DIRECTION_LTR)

            val maintenant = System.currentTimeMillis()
            val indice = DonneesWidgets.indiceDuJour(donnees, maintenant)
            if (indice < 0) return message(vue, DonneesWidgets.libelle(donnees, "aOuvrir"))
            val jour = DonneesWidgets.jours(donnees).getJSONObject(indice)

            vue.setViewVisibility(R.id.w_contenu, View.VISIBLE)
            vue.setViewVisibility(R.id.w_message, View.GONE)
            val (hijri, arabe) = DonneesWidgets.hijri(jour, maintenant)
            vue.setTextViewText(R.id.w_hijri, hijri)
            vue.setViewVisibility(R.id.w_mois_arabe, if (arabe == null) View.GONE else View.VISIBLE)
            vue.setTextViewText(R.id.w_mois_arabe, arabe ?: "")
            vue.setTextViewText(R.id.w_gregorien, jour.optString("gregorien"))

            // Sans position, pas d'horaires : la ligne des prières est masquée.
            val prieres = jour.optJSONArray("prieres")
            val avecPrieres = prieres != null && prieres.length() >= colonnes.size
            vue.setViewVisibility(R.id.w_ligne_prieres, if (avecPrieres) View.VISIBLE else View.GONE)
            if (avecPrieres) {
                for (i in colonnes.indices) {
                    val p = prieres!!.getJSONObject(i)
                    val faite = p.optBoolean("faite")
                    vue.setTextViewText(noms[i], p.optString("abrevSuivi", p.optString("abrev")))
                    vue.setTextViewText(pastilles[i], if (faite) "✓" else "")
                    vue.setInt(pastilles[i], "setBackgroundResource",
                        if (faite) R.drawable.widget_pastille_faite else R.drawable.widget_pastille_vide)
                    vue.setContentDescription(colonnes[i], p.optString("description"))
                }
            }

            vue.setTextViewText(R.id.w_jeune_titre, DonneesWidgets.libelle(donnees, "jeune"))
            vue.setTextViewText(
                R.id.w_jeune,
                DonneesWidgets.texte(jour, "jeune") ?: DonneesWidgets.libelle(donnees, "pasDeJeune")
            )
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
