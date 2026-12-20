package com.dountche.manarat.widgets

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import com.dountche.manarat.MainActivity
import org.json.JSONArray
import org.json.JSONObject
import java.util.Calendar
import java.util.Locale

/**
 * Données des widgets d'écran d'accueil, préparées et traduites par l'appli
 * (lib/modules/widgets/services/service_widgets.dart). Le code natif ne
 * calcule rien : il choisit le jour courant et affiche.
 */
object DonneesWidgets {
    private const val PREFERENCES = "manarat_widgets"
    private const val CLE = "donnees"
    private const val CLE_ACTIONS = "actions"
    const val ACTION_MAJ = "com.dountche.manarat.MAJ_WIDGETS"
    const val ACTION_PRIERE = "com.dountche.manarat.WIDGET_PRIERE"
    const val ACTION_SELECTION = "com.dountche.manarat.WIDGET_SELECTION"
    const val ACTION_JEUNE = "com.dountche.manarat.WIDGET_JEUNE"
    const val ACTION_FERMER = "com.dountche.manarat.WIDGET_FERMER"
    const val ACTION_MOIS = "com.dountche.manarat.WIDGET_MOIS"
    const val EXTRA_DELTA = "delta"
    private const val CLE_SELECTION = "selection"
    private const val CLE_MOIS = "decalage_mois"
    private const val CLE_JOUR_NAVIGATION = "jour_navigation"
    const val EXTRA_ROUTE = "route"
    const val EXTRA_DATE = "date"
    const val EXTRA_CLE = "cle"
    const val EXTRA_VALEUR = "valeur"
    const val EXTRA_RAMADAN = "ramadan"

    private val verrou = Any()

    /**
     * Nouvelles données envoyées par l'appli. Les actions faites depuis le
     * widget et pas encore lues par l'appli y sont réappliquées : l'affichage
     * ne revient jamais en arrière.
     */
    fun enregistrer(contexte: Context, json: String) {
        synchronized(verrou) {
            val texte = try {
                val donnees = JSONObject(json)
                val actions = actions(contexte)
                for (i in 0 until actions.length()) appliquer(donnees, actions.getJSONObject(i))
                donnees.toString()
            } catch (e: Exception) {
                json
            }
            preferences(contexte).edit().putString(CLE, texte).apply()
        }
        mettreAJourTous(contexte)
    }

    private fun preferences(contexte: Context) =
        contexte.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE)

    private fun actions(contexte: Context): JSONArray = try {
        JSONArray(preferences(contexte).getString(CLE_ACTIONS, "[]"))
    } catch (e: Exception) {
        JSONArray()
    }

    /**
     * Action faite dans le widget (prière cochée, jeûne noté), sans ouvrir
     * l'appli : affichée tout de suite, gardée en file jusqu'à ce que
     * l'appli l'inscrive dans sa base (lib/modules/widgets/services/service_widgets.dart).
     */
    fun ajouterAction(contexte: Context, action: JSONObject) {
        synchronized(verrou) {
            val file = actions(contexte).put(action)
            val editeur = preferences(contexte).edit().putString(CLE_ACTIONS, file.toString())
            lire(contexte)?.let {
                appliquer(it, action)
                editeur.putString(CLE, it.toString())
            }
            editeur.apply()
        }
        mettreAJourTous(contexte)
    }

    /** Date dont le panneau du jeûne est ouvert dans le widget, ou null. */
    fun selection(contexte: Context): String? =
        preferences(contexte).getString(CLE_SELECTION, null)

    /** Toucher une date la choisit ; la retoucher revient à aujourd'hui. */
    fun choisirSelection(contexte: Context, date: String?) {
        val nouvelle = if (date != null && date == selection(contexte)) null else date
        preferences(contexte).edit().putString(CLE_SELECTION, nouvelle).apply()
        mettreAJourTous(contexte)
    }

    /**
     * Mois affiché, en écart au mois d'aujourd'hui (0 = mois en cours). La
     * navigation et la date touchée ne valent que pour la journée : le
     * lendemain, le widget revient de lui-même à aujourd'hui.
     */
    fun decalageMois(contexte: Context, aujourdhui: String): Int {
        val p = preferences(contexte)
        if (p.getString(CLE_JOUR_NAVIGATION, null) != aujourdhui) {
            p.edit().remove(CLE_MOIS).remove(CLE_SELECTION).putString(CLE_JOUR_NAVIGATION, aujourdhui).apply()
            return 0
        }
        return p.getInt(CLE_MOIS, 0)
    }

    fun changerMois(contexte: Context, delta: Int) {
        val p = preferences(contexte)
        p.edit()
            .putInt(CLE_MOIS, p.getInt(CLE_MOIS, 0) + delta)
            .remove(CLE_SELECTION)
            .apply()
        mettreAJourTous(contexte)
    }

    /** Indice du mois qui contient la date ISO dans « calendriers », ou -1. */
    fun indiceCalendrier(donnees: JSONObject, date: String): Int {
        val calendriers = donnees.optJSONArray("calendriers") ?: return -1
        for (i in 0 until calendriers.length()) {
            val cases = calendriers.getJSONObject(i).optJSONArray("cases") ?: continue
            for (j in 0 until cases.length()) {
                if (cases.getJSONObject(j).optString("date") == date) return i
            }
        }
        return -1
    }

    /** Jeûne choisi dans le panneau : noté, puis le panneau se referme. */
    fun noterJeune(contexte: Context, date: String, valeur: String?) {
        preferences(contexte).edit().remove(CLE_SELECTION).apply()
        ajouterAction(
            contexte,
            JSONObject().put("type", "jeune").put("date", date).put("valeur", valeur ?: JSONObject.NULL),
        )
    }

    /** Renvoie les actions en attente et vide la file (lu par l'appli). */
    fun lireEtViderActions(contexte: Context): String = synchronized(verrou) {
        val texte = actions(contexte).toString()
        preferences(contexte).edit().putString(CLE_ACTIONS, "[]").apply()
        texte
    }

    private fun appliquer(donnees: JSONObject, action: JSONObject) {
        val date = action.optString("date")
        val jours = jours(donnees)
        val jour = (0 until jours.length()).map { jours.getJSONObject(it) }
            .firstOrNull { it.optString("date") == date }
        val case = caseDuJour(donnees, date)
        when (action.optString("type")) {
            "priere" -> {
                val valeur = action.optBoolean("valeur")
                val priere = jour?.optJSONArray("prieres")?.let { p ->
                    (0 until p.length()).map { p.getJSONObject(it) }
                        .firstOrNull { it.optString("cle") == action.optString("cle") }
                }
                val avant = priere?.optBoolean("faite")
                priere?.put("faite", valeur)
                if (case != null && avant != null && avant != valeur) {
                    val n = case.optInt("prieres") + if (valeur) 1 else -1
                    case.put("prieres", n.coerceIn(0, 5))
                }
            }
            "jeune" -> {
                val type = if (action.isNull("valeur")) null else action.optString("valeur")
                val libelle = type?.let {
                    donnees.optJSONObject("jeune")?.optJSONObject("libelles")?.optString(it)
                }
                jour?.put("jeune", libelle ?: JSONObject.NULL)
                case?.put("jeune", type ?: JSONObject.NULL)
            }
        }
    }

    fun lire(contexte: Context): JSONObject? {
        val json = contexte.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE)
            .getString(CLE, null) ?: return null
        return try {
            JSONObject(json).takeIf { it.optInt("version") == 1 }
        } catch (e: Exception) {
            null
        }
    }

    /** Mois hégirien (parmi ceux envoyés) qui contient la date ISO donnée. */
    fun calendrierDuJour(donnees: JSONObject, date: String): JSONObject? {
        val calendriers = donnees.optJSONArray("calendriers") ?: return null
        for (i in 0 until calendriers.length()) {
            val c = calendriers.getJSONObject(i)
            val cases = c.optJSONArray("cases") ?: continue
            for (j in 0 until cases.length()) {
                if (cases.getJSONObject(j).optString("date") == date) return c
            }
        }
        return null
    }

    fun caseDuJour(donnees: JSONObject, date: String): JSONObject? {
        val cases = calendrierDuJour(donnees, date)?.optJSONArray("cases") ?: return null
        return (0 until cases.length()).map { cases.getJSONObject(it) }
            .firstOrNull { it.optString("date") == date }
    }

    fun jours(donnees: JSONObject): JSONArray = donnees.optJSONArray("jours") ?: JSONArray()

    /** Indice du jour civil courant dans les données, ou -1 si elles sont trop anciennes. */
    fun indiceDuJour(donnees: JSONObject, maintenant: Long): Int {
        val c = Calendar.getInstance().apply { timeInMillis = maintenant }
        val iso = String.format(
            Locale.ROOT, "%04d-%02d-%02d",
            c.get(Calendar.YEAR), c.get(Calendar.MONTH) + 1, c.get(Calendar.DAY_OF_MONTH)
        )
        val jours = jours(donnees)
        for (i in 0 until jours.length()) {
            if (jours.getJSONObject(i).optString("date") == iso) return i
        }
        return -1
    }

    /** Date hégirienne (et mois en arabe) ; elle avance au Maghrib si le réglage l'indique. */
    fun hijri(jour: JSONObject, maintenant: Long): Pair<String, String?> {
        val maghrib = jour.optLong("maghrib", 0L)
        val soir = maghrib > 0L && maintenant >= maghrib && jour.has("hijriSoir")
        val libelle = jour.optString(if (soir) "hijriSoir" else "hijri")
        val cleArabe = if (soir) "hijriArabeSoir" else "hijriArabe"
        val arabe = if (jour.isNull(cleArabe)) null else jour.optString(cleArabe)
        return libelle to arabe
    }

    fun texte(o: JSONObject, cle: String): String? = if (o.isNull(cle)) null else o.optString(cle)

    fun libelle(donnees: JSONObject, cle: String): String =
        donnees.optJSONObject("libelles")?.optString(cle) ?: ""

    fun ouvrir(contexte: Context, route: String, code: Int): PendingIntent {
        val intention = Intent(contexte, MainActivity::class.java).apply {
            action = Intent.ACTION_VIEW
            // Donnée distincte par route : sinon Android réutilise le même PendingIntent.
            data = Uri.parse("manarat://widget$route")
            putExtra(EXTRA_ROUTE, route)
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP
        }
        return PendingIntent.getActivity(
            contexte, code, intention,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }

    /** Hauteur réelle du widget en portrait (dp), 0 si le lanceur ne la donne pas. */
    fun hauteurDp(gestionnaire: AppWidgetManager, id: Int): Int =
        gestionnaire.getAppWidgetOptions(id)?.getInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT) ?: 0

    private fun ids(contexte: Context, classe: Class<*>): IntArray =
        AppWidgetManager.getInstance(contexte).getAppWidgetIds(ComponentName(contexte, classe))

    fun mettreAJourTous(contexte: Context) {
        val gestionnaire = AppWidgetManager.getInstance(contexte)
        ids(contexte, WidgetHoraires::class.java).forEach {
            gestionnaire.updateAppWidget(it, WidgetHoraires.construire(contexte, hauteurDp(gestionnaire, it)))
        }
        ids(contexte, WidgetSuivi::class.java).forEach {
            gestionnaire.updateAppWidget(it, WidgetSuivi.construire(contexte, hauteurDp(gestionnaire, it)))
        }
        planifier(contexte)
    }

    /**
     * Prochain rafraîchissement : prochaine prière, Maghrib (date hégirienne)
     * ou minuit, au plus tôt. Aucun réveil si aucun widget n'est posé.
     */
    fun planifier(contexte: Context) {
        val alarmes = contexte.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val intention = PendingIntent.getBroadcast(
            contexte, 0,
            Intent(contexte, RecepteurWidgets::class.java).setAction(ACTION_MAJ),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        val aucunWidget = ids(contexte, WidgetHoraires::class.java).isEmpty() &&
            ids(contexte, WidgetSuivi::class.java).isEmpty()
        if (aucunWidget) {
            alarmes.cancel(intention)
            return
        }
        val maintenant = System.currentTimeMillis()
        var prochain = Calendar.getInstance().apply {
            timeInMillis = maintenant
            add(Calendar.DAY_OF_MONTH, 1)
            set(Calendar.HOUR_OF_DAY, 0)
            set(Calendar.MINUTE, 0)
            set(Calendar.SECOND, 1)
            set(Calendar.MILLISECOND, 0)
        }.timeInMillis
        lire(contexte)?.let { donnees ->
            val jours = jours(donnees)
            for (i in 0 until jours.length()) {
                val jour = jours.getJSONObject(i)
                val maghrib = jour.optLong("maghrib", 0L)
                if (maghrib > maintenant) prochain = minOf(prochain, maghrib)
                val prieres = jour.optJSONArray("prieres") ?: continue
                for (j in 0 until prieres.length()) {
                    val instant = prieres.getJSONObject(j).optLong("instant")
                    if (instant > maintenant) prochain = minOf(prochain, instant)
                }
            }
        }
        val exacte = Build.VERSION.SDK_INT < Build.VERSION_CODES.S || alarmes.canScheduleExactAlarms()
        if (exacte) {
            alarmes.setExactAndAllowWhileIdle(AlarmManager.RTC, prochain, intention)
        } else {
            alarmes.setAndAllowWhileIdle(AlarmManager.RTC, prochain, intention)
        }
    }
}
