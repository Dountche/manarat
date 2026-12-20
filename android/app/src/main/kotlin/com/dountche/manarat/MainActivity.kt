package com.dountche.manarat

import android.hardware.GeomagneticField
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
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
}
