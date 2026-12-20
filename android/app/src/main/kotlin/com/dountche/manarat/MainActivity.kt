package com.dountche.manarat

import android.content.Intent
import android.hardware.GeomagneticField
import android.media.AudioManager
import android.media.ToneGenerator
import android.view.WindowManager
import com.dountche.manarat.widgets.DonneesWidgets
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var canalWidgets: MethodChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Tasbih : garder l'écran allumé pendant le comptage, sans permission.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "manarat/ecran")
            .setMethodCallHandler { appel, resultat ->
                if (appel.method == "bip") {
                    // Bip court synthétisé : aucun fichier audio embarqué.
                    try {
                        val tonalite = ToneGenerator(AudioManager.STREAM_NOTIFICATION, 80)
                        tonalite.startTone(ToneGenerator.TONE_PROP_BEEP, 150)
                        android.os.Handler(mainLooper).postDelayed({ tonalite.release() }, 400)
                    } catch (_: RuntimeException) {
                        // Pas de son disponible : la vibration suffit.
                    }
                    resultat.success(null)
                    return@setMethodCallHandler
                }
                if (appel.method != "garderAllume") {
                    resultat.notImplemented()
                    return@setMethodCallHandler
                }
                if (appel.arguments == true) {
                    window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                } else {
                    window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                }
                resultat.success(null)
            }
        // Widgets d'écran d'accueil : l'appli envoie les données, un widget touché
        // renvoie l'écran à ouvrir.
        canalWidgets = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "manarat/widgets").apply {
            setMethodCallHandler { appel, resultat ->
                when (appel.method) {
                    "mettreAJour" -> {
                        val json = appel.arguments as? String
                        if (json == null) {
                            resultat.error("arguments", "JSON attendu", null)
                        } else {
                            DonneesWidgets.enregistrer(applicationContext, json)
                            resultat.success(null)
                        }
                    }
                    "lireActions" -> resultat.success(DonneesWidgets.lireEtViderActions(applicationContext))
                    "routeInitiale" -> {
                        val route = intent?.getStringExtra(DonneesWidgets.EXTRA_ROUTE)
                        intent?.removeExtra(DonneesWidgets.EXTRA_ROUTE)
                        resultat.success(route)
                    }
                    else -> resultat.notImplemented()
                }
            }
        }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "manarat/boussole")
            .setMethodCallHandler { appel, resultat ->
                if (appel.method != "declinaison") {
                    resultat.notImplemented()
                    return@setMethodCallHandler
                }
                val latitude = appel.argument<Double>("latitude")
                val longitude = appel.argument<Double>("longitude")
                if (latitude == null || longitude == null) {
                    resultat.error("arguments", "latitude et longitude requises", null)
                    return@setMethodCallHandler
                }
                // Modèle magnétique mondial embarqué dans Android : aucun accès réseau.
                val champ = GeomagneticField(
                    latitude.toFloat(),
                    longitude.toFloat(),
                    0f,
                    System.currentTimeMillis()
                )
                resultat.success(champ.declination.toDouble())
            }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        val route = intent.getStringExtra(DonneesWidgets.EXTRA_ROUTE) ?: return
        canalWidgets?.invokeMethod("ouvrir", route)
    }
}
