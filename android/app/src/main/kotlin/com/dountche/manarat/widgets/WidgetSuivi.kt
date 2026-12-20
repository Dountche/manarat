package com.dountche.manarat.widgets

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.graphics.Typeface
import android.net.Uri
import android.text.SpannableString
import android.text.Spanned
import android.text.style.ForegroundColorSpan
import android.text.style.StyleSpan
import android.view.View
import android.widget.RemoteViews
import com.dountche.manarat.R
import org.json.JSONObject

/**
 * Widget « Calendrier et suivi » : prières du jour cochées d'un toucher,
 * calendrier hégirien du mois coloré selon les prières, jeûne noté en
 * touchant une date. Seul l'en-tête ouvre l'appli.
 */
class WidgetSuivi : AppWidgetProvider() {
    override fun onUpdate(contexte: Context, gestionnaire: AppWidgetManager, ids: IntArray) {
        ids.forEach { gestionnaire.updateAppWidget(it, construire(contexte, DonneesWidgets.hauteurDp(gestionnaire, it))) }
        DonneesWidgets.planifier(contexte)
    }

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
        private val colonnes = intArrayOf(R.id.w_s0, R.id.w_s1, R.id.w_s2, R.id.w_s3, R.id.w_s4)
        private val pastilles = intArrayOf(
            R.id.w_s0_pastille, R.id.w_s1_pastille, R.id.w_s2_pastille, R.id.w_s3_pastille, R.id.w_s4_pastille
        )
        private val noms = intArrayOf(R.id.w_s0_nom, R.id.w_s1_nom, R.id.w_s2_nom, R.id.w_s3_nom, R.id.w_s4_nom)
        private val entetes = intArrayOf(R.id.w_e0, R.id.w_e1, R.id.w_e2, R.id.w_e3, R.id.w_e4, R.id.w_e5, R.id.w_e6)
        private val rangs = intArrayOf(R.id.w_rang0, R.id.w_rang1, R.id.w_rang2, R.id.w_rang3, R.id.w_rang4, R.id.w_rang5)
        private val cases = intArrayOf(
            R.id.w_c0, R.id.w_c1, R.id.w_c2, R.id.w_c3, R.id.w_c4, R.id.w_c5, R.id.w_c6,
            R.id.w_c7, R.id.w_c8, R.id.w_c9, R.id.w_c10, R.id.w_c11, R.id.w_c12, R.id.w_c13,
            R.id.w_c14, R.id.w_c15, R.id.w_c16, R.id.w_c17, R.id.w_c18, R.id.w_c19, R.id.w_c20,
            R.id.w_c21, R.id.w_c22, R.id.w_c23, R.id.w_c24, R.id.w_c25, R.id.w_c26, R.id.w_c27,
            R.id.w_c28, R.id.w_c29, R.id.w_c30, R.id.w_c31, R.id.w_c32, R.id.w_c33, R.id.w_c34,
            R.id.w_c35, R.id.w_c36, R.id.w_c37, R.id.w_c38, R.id.w_c39, R.id.w_c40, R.id.w_c41,
        )

        private val options = intArrayOf(R.id.w_opt0, R.id.w_opt1, R.id.w_opt2)

        /** En dessous, la ligne « Jeûne » est masquée : le point or du calendrier suffit. */
        private const val HAUTEUR_LIGNE_JEUNE_DP = 270

        fun construire(contexte: Context, hauteurDp: Int = 0): RemoteViews {
            val vue = RemoteViews(contexte.packageName, R.layout.widget_suivi)
            vue.setViewVisibility(R.id.w_panneau, View.GONE)
            vue.setViewVisibility(R.id.w_ligne_jeune,
                if (hauteurDp in 1 until HAUTEUR_LIGNE_JEUNE_DP) View.GONE else View.VISIBLE)
            val ouvrir = DonneesWidgets.ouvrir(contexte, "/profil/suivi", 2)
            vue.setOnClickPendingIntent(R.id.w_entete_textes, ouvrir)
            vue.setOnClickPendingIntent(R.id.w_message, ouvrir)
            val donnees = DonneesWidgets.lire(contexte)
                ?: return message(vue, contexte.getString(R.string.widget_ouvrir))
            vue.setInt(R.id.w_racine, "setLayoutDirection",
                if (donnees.optBoolean("rtl")) View.LAYOUT_DIRECTION_RTL else View.LAYOUT_DIRECTION_LTR)

            val maintenant = System.currentTimeMillis()
            val indice = DonneesWidgets.indiceDuJour(donnees, maintenant)
            if (indice < 0) return message(vue, DonneesWidgets.libelle(donnees, "aOuvrir"))
            val jour = DonneesWidgets.jours(donnees).getJSONObject(indice)
            val date = jour.optString("date")

            vue.setViewVisibility(R.id.w_contenu, View.VISIBLE)
            vue.setViewVisibility(R.id.w_message, View.GONE)
            val (hijri, arabe) = DonneesWidgets.hijri(jour, maintenant)
            vue.setTextViewText(R.id.w_hijri, hijri)
            vue.setViewVisibility(R.id.w_mois_arabe, if (arabe == null) View.GONE else View.VISIBLE)
            vue.setTextViewText(R.id.w_mois_arabe, arabe ?: "")
            vue.setTextViewText(R.id.w_gregorien, jour.optString("gregorien"))

            prieres(contexte, vue, jour, date, maintenant)

            // Mois affiché : celui d'aujourd'hui décalé par les flèches, borné
            // aux mois envoyés par l'appli.
            val calendriers = donnees.optJSONArray("calendriers")
            val nombreMois = calendriers?.length() ?: 0
            val indiceAujourdhui = DonneesWidgets.indiceCalendrier(donnees, date)
            val indiceAffiche = if (indiceAujourdhui < 0) {
                -1
            } else {
                (indiceAujourdhui + DonneesWidgets.decalageMois(contexte, date)).coerceIn(0, nombreMois - 1)
            }
            val calendrier = if (indiceAffiche < 0) null else calendriers!!.getJSONObject(indiceAffiche)
            fleches(contexte, vue, donnees.optBoolean("rtl"), indiceAffiche, nombreMois, indiceAffiche - indiceAujourdhui)

            val selection = DonneesWidgets.selection(contexte)
            val caseChoisie = selection?.let { DonneesWidgets.caseDuJour(donnees, it) }
            // En-tête : la date touchée, sinon le mois parcouru, sinon aujourd'hui.
            when {
                caseChoisie != null -> {
                    val mois = DonneesWidgets.calendrierDuJour(donnees, selection)
                    vue.setTextViewText(R.id.w_hijri, caseChoisie.optString("hijri"))
                    vue.setTextViewText(R.id.w_gregorien, caseChoisie.optString("gregorien"))
                    moisArabe(vue, mois)
                }
                calendrier != null && indiceAffiche != indiceAujourdhui -> {
                    vue.setTextViewText(R.id.w_hijri, calendrier.optString("titre"))
                    vue.setTextViewText(R.id.w_gregorien, calendrier.optString("periode"))
                    moisArabe(vue, calendrier)
                }
            }
            calendrier(contexte, vue, calendrier, selection)
            panneau(contexte, vue, donnees, caseChoisie)

            vue.setTextViewText(R.id.w_jeune_titre, DonneesWidgets.libelle(donnees, "jeune"))
            vue.setTextViewText(
                R.id.w_jeune,
                DonneesWidgets.texte(jour, "jeune") ?: DonneesWidgets.libelle(donnees, "pasDeJeune")
            )
            return vue
        }

        /** Un toucher coche ou décoche ; jamais une prière dont l'heure n'est pas venue. */
        private fun prieres(contexte: Context, vue: RemoteViews, jour: JSONObject, date: String, maintenant: Long) {
            // Sans position, pas d'horaires : la ligne des prières est masquée.
            val prieres = jour.optJSONArray("prieres")
            val avecPrieres = prieres != null && prieres.length() >= colonnes.size
            vue.setViewVisibility(R.id.w_ligne_prieres, if (avecPrieres) View.VISIBLE else View.GONE)
            if (!avecPrieres) return
            for (i in colonnes.indices) {
                val p = prieres!!.getJSONObject(i)
                val faite = p.optBoolean("faite")
                val cle = p.optString("cle")
                vue.setTextViewText(noms[i], p.optString("abrevSuivi", p.optString("abrev")))
                vue.setTextViewText(pastilles[i], if (faite) "✓" else "")
                vue.setInt(pastilles[i], "setBackgroundResource",
                    if (faite) R.drawable.widget_pastille_faite else R.drawable.widget_pastille_vide)
                vue.setContentDescription(colonnes[i], p.optString("description"))
                val arrivee = p.optLong("instant") <= maintenant
                val intention = if (arrivee) {
                    PendingIntent.getBroadcast(
                        contexte, 10 + i,
                        Intent(contexte, RecepteurWidgets::class.java)
                            .setAction(DonneesWidgets.ACTION_PRIERE)
                            .setData(Uri.parse("manarat://widget/priere/$date/$cle/${!faite}"))
                            .putExtra(DonneesWidgets.EXTRA_DATE, date)
                            .putExtra(DonneesWidgets.EXTRA_CLE, cle)
                            .putExtra(DonneesWidgets.EXTRA_VALEUR, !faite),
                        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
                    )
                } else {
                    null
                }
                vue.setOnClickPendingIntent(colonnes[i], intention)
            }
        }

        private fun moisArabe(vue: RemoteViews, mois: JSONObject?) {
            val arabe = if (mois == null || mois.isNull("arabe")) null else mois.optString("arabe")
            vue.setViewVisibility(R.id.w_mois_arabe, if (arabe == null) View.GONE else View.VISIBLE)
            vue.setTextViewText(R.id.w_mois_arabe, arabe ?: "")
        }

        /** ‹ › : mois précédent / suivant ; une flèche s'efface au bout des mois envoyés. */
        private fun fleches(
            contexte: Context,
            vue: RemoteViews,
            rtl: Boolean,
            indice: Int,
            nombre: Int,
            decalage: Int,
        ) {
            vue.setTextViewText(R.id.w_mois_prec, if (rtl) "›" else "‹")
            vue.setTextViewText(R.id.w_mois_suiv, if (rtl) "‹" else "›")
            for ((id, delta, possible) in listOf(
                Triple(R.id.w_mois_prec, -1, indice > 0),
                Triple(R.id.w_mois_suiv, 1, indice in 0 until nombre - 1),
            )) {
                // Flèche éteinte au bout : couleur du contour (setAlpha n'existe pas en RemoteViews).
                vue.setTextColor(id, contexte.getColor(if (possible) R.color.widget_encre else R.color.widget_contour))
                vue.setOnClickPendingIntent(id, if (possible) {
                    diffuser(contexte, if (delta < 0) 320 else 321, DonneesWidgets.ACTION_MOIS,
                        "manarat://widget/mois/$delta/$decalage") {
                        putExtra(DonneesWidgets.EXTRA_DELTA, delta)
                    }
                } else {
                    null
                })
            }
        }

        private fun diffuser(contexte: Context, code: Int, action: String, uri: String, remplir: Intent.() -> Unit) =
            PendingIntent.getBroadcast(
                contexte, code,
                Intent(contexte, RecepteurWidgets::class.java).setAction(action).setData(Uri.parse(uri)).apply(remplir),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )

        /** Panneau du bas : « As-tu jeûné ce jour ? », mêmes choix que dans l'appli. */
        private fun panneau(contexte: Context, vue: RemoteViews, donnees: JSONObject, case: JSONObject?) {
            val textes = donnees.optJSONObject("jeune")
            if (case == null || textes == null || case.optBoolean("futur")) return
            val date = case.optString("date")
            vue.setViewVisibility(R.id.w_panneau, View.VISIBLE)
            vue.setTextViewText(R.id.w_panneau_titre, textes.optString("question"))
            vue.setTextViewText(R.id.w_panneau_date, case.optString("description").split(", ").take(2).joinToString(" · "))
            vue.setOnClickPendingIntent(R.id.w_panneau_fermer,
                diffuser(contexte, 300, DonneesWidgets.ACTION_FERMER, "manarat://widget/fermer") {})
            vue.setContentDescription(R.id.w_panneau_fermer, DonneesWidgets.libelle(donnees, "fermer"))

            val choix = textes.optJSONArray(if (case.optBoolean("ramadan")) "ramadan" else "autres")
            val valeurs = mutableListOf<String?>()
            val libelles = mutableListOf<String>()
            for (i in 0 until (choix?.length() ?: 0)) {
                val o = choix!!.getJSONArray(i)
                valeurs += o.optString(0)
                libelles += o.optString(1)
            }
            valeurs += null
            libelles += textes.optString("non")
            val actuel = if (case.isNull("jeune")) null else case.optString("jeune")
            val choisie = contexte.getColor(R.color.widget_sur_primaire)
            val normale = contexte.getColor(R.color.widget_encre)
            for (i in options.indices) {
                if (i >= valeurs.size) {
                    vue.setViewVisibility(options[i], View.GONE)
                    continue
                }
                val estActuel = valeurs[i] == actuel
                vue.setViewVisibility(options[i], View.VISIBLE)
                vue.setTextViewText(options[i], if (estActuel) "✓ ${libelles[i]}" else libelles[i])
                vue.setTextColor(options[i], if (estActuel) choisie else normale)
                vue.setInt(options[i], "setBackgroundResource",
                    if (estActuel) R.drawable.widget_option_choisie else R.drawable.widget_option)
                val valeur = valeurs[i]
                vue.setOnClickPendingIntent(options[i],
                    diffuser(contexte, 310 + i, DonneesWidgets.ACTION_JEUNE, "manarat://widget/jeune/$date/${valeur ?: "non"}") {
                        putExtra(DonneesWidgets.EXTRA_DATE, date)
                        if (valeur != null) putExtra(DonneesWidgets.EXTRA_VALEUR, valeur)
                    })
            }
        }

        /** Mois hégirien : fond selon les prières (1–2, 3–4, 5), point or si jeûne. */
        private fun calendrier(contexte: Context, vue: RemoteViews, calendrier: JSONObject?, selection: String?) {
            vue.setViewVisibility(R.id.w_grille, if (calendrier == null) View.GONE else View.VISIBLE)
            if (calendrier == null) return
            val titres = calendrier.optJSONArray("entetes")
            for (i in entetes.indices) vue.setTextViewText(entetes[i], titres?.optString(i) ?: "")
            val debut = calendrier.optInt("debut")
            val jours = calendrier.optJSONArray("cases")
            val nombre = jours?.length() ?: 0
            vue.setViewVisibility(rangs[5], if (debut + nombre > 35) View.VISIBLE else View.GONE)

            val or = contexte.getColor(R.color.widget_texte_or)
            val encre = contexte.getColor(R.color.widget_encre)
            val secondaire = contexte.getColor(R.color.widget_texte_secondaire)
            val surPrimaire = contexte.getColor(R.color.widget_sur_primaire)
            for (i in cases.indices) {
                val n = i - debut
                val c = if (jours != null && n in 0 until nombre) jours.getJSONObject(n) else null
                if (c == null) {
                    vue.setTextViewText(cases[i], "")
                    vue.setInt(cases[i], "setBackgroundResource", 0)
                    vue.setContentDescription(cases[i], "")
                    vue.setOnClickPendingIntent(cases[i], null)
                    continue
                }
                val prieres = c.optInt("prieres")
                val aujourdhui = c.optBoolean("aujourdhui")
                val futur = c.optBoolean("futur")
                val jeune = !c.isNull("jeune")
                val numero = c.optInt("numero").toString()
                val texte = SpannableString(if (jeune) "$numero•" else numero)
                val couleur = when {
                    prieres >= 5 -> surPrimaire
                    futur -> secondaire
                    else -> encre
                }
                texte.setSpan(ForegroundColorSpan(couleur), 0, numero.length, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
                if (aujourdhui) {
                    texte.setSpan(StyleSpan(Typeface.BOLD), 0, numero.length, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
                }
                if (jeune) {
                    texte.setSpan(ForegroundColorSpan(or), numero.length, texte.length, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
                }
                vue.setTextViewText(cases[i], texte)
                val fond = when {
                    c.optString("date") == selection -> R.drawable.widget_case_selection
                    prieres >= 5 -> if (aujourdhui) R.drawable.widget_case_5_auj else R.drawable.widget_case_5
                    prieres >= 3 -> if (aujourdhui) R.drawable.widget_case_3_auj else R.drawable.widget_case_3
                    prieres >= 1 -> if (aujourdhui) R.drawable.widget_case_1_auj else R.drawable.widget_case_1
                    else -> if (aujourdhui) R.drawable.widget_case_0_auj else 0
                }
                vue.setInt(cases[i], "setBackgroundResource", fond)
                vue.setContentDescription(cases[i], c.optString("description"))
                val date = c.optString("date")
                // Toute date se touche (correspondance hégirien / grégorien
                // dans l'en-tête) ; le panneau du jeûne, lui, jamais pour l'avenir.
                val intention =
                    diffuser(contexte, 100 + i, DonneesWidgets.ACTION_SELECTION, "manarat://widget/jour/$date") {
                        putExtra(DonneesWidgets.EXTRA_DATE, date)
                    }
                vue.setOnClickPendingIntent(cases[i], intention)
            }
        }

        private fun message(vue: RemoteViews, texte: String): RemoteViews {
            vue.setViewVisibility(R.id.w_contenu, View.GONE)
            vue.setViewVisibility(R.id.w_message, View.VISIBLE)
            vue.setTextViewText(R.id.w_message, texte)
            return vue
        }
    }
}
