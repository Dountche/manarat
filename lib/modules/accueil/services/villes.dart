import 'dart:math' as math;

class Ville {
  const Ville(
    this.nom,
    this.pays,
    this.latitude,
    this.longitude, {
    this.agglomeration,
  });

  final String nom;
  final String pays;
  final double latitude;
  final double longitude;

  /// Pour une commune : la ville dont elle fait partie (« Abidjan »).
  final String? agglomeration;

  /// « Koumassi, Abidjan » pour une commune, « Bouaké, Côte d'Ivoire » sinon.
  String get libelle {
    final agglo = agglomeration;
    if (agglo != null) return '$nom, $agglo';
    return pays.isEmpty ? nom : '$nom, $pays';
  }

  /// Sous-titre dans la liste de choix.
  String get contexte {
    final agglo = agglomeration;
    if (agglo != null) return pays.isEmpty ? agglo : '$agglo, $pays';
    return pays;
  }
}

/// Commune d'une grande ville, décrite par plusieurs points répartis sur son
/// territoire : le point le plus proche donne la commune, ce qui suit ses
/// limites à quelques centaines de mètres près. Le premier point est son centre.
class Commune {
  const Commune(this.nom, this.agglomeration, this.pays, this.points);

  final String nom;
  final String agglomeration;
  final String pays;
  final List<(double, double)> points;

  Ville get commeVille => Ville(
        nom,
        pays,
        points.first.$1,
        points.first.$2,
        agglomeration: agglomeration,
      );
}

class LieuProche {
  const LieuProche(this.ville, this.distanceKm);

  final Ville ville;
  final double distanceKm;
}

double distanceKm(double lat1, double lon1, double lat2, double lon2) {
  const rayonTerreKm = 6371.0;
  double rad(double degres) => degres * math.pi / 180;
  final dLat = rad(lat2 - lat1);
  final dLon = rad(lon2 - lon1);
  final a = math.pow(math.sin(dLat / 2), 2) +
      math.cos(rad(lat1)) * math.cos(rad(lat2)) * math.pow(math.sin(dLon / 2), 2);
  return 2 * rayonTerreKm * math.asin(math.min(1, math.sqrt(a)));
}

/// Commune ou ville la plus proche, sans aucun accès réseau. Une ville
/// découpée en communes (Abidjan) n'est jamais nommée en bloc : ce sont ses
/// communes qui la représentent.
LieuProche lieuLePlusProche(double latitude, double longitude) {
  final agglomerations = {for (final c in communes) c.agglomeration};
  Ville? meilleur;
  var meilleureDistance = double.infinity;

  for (final commune in communes) {
    for (final (lat, lon) in commune.points) {
      final d = distanceKm(latitude, longitude, lat, lon);
      if (d < meilleureDistance) {
        meilleur = commune.commeVille;
        meilleureDistance = d;
      }
    }
  }
  for (final ville in villes) {
    if (agglomerations.contains(ville.nom)) continue;
    final d = distanceKm(latitude, longitude, ville.latitude, ville.longitude);
    if (d < meilleureDistance) {
      meilleur = ville;
      meilleureDistance = d;
    }
  }
  return LieuProche(meilleur!, meilleureDistance);
}

/// Villes et communes proposées au choix manuel.
final List<Ville> lieuxAuChoix = [
  ...villes,
  for (final commune in communes) commune.commeVille,
];

/// Recherche sans accents ni casse, sur le nom, la ville et le pays ; les
/// lieux dont le nom commence par la requête passent en premier.
List<Ville> rechercherVilles(String requete) {
  final q = normaliserTexte(requete);
  final tries = [...lieuxAuChoix]
    ..sort((a, b) => normaliserTexte(a.nom).compareTo(normaliserTexte(b.nom)));
  if (q.isEmpty) return tries;
  final debut = <Ville>[];
  final contient = <Ville>[];
  for (final lieu in tries) {
    final nom = normaliserTexte(lieu.nom);
    if (nom.startsWith(q)) {
      debut.add(lieu);
    } else if (nom.contains(q) || normaliserTexte(lieu.contexte).contains(q)) {
      contient.add(lieu);
    }
  }
  return [...debut, ...contient];
}

String normaliserTexte(String texte) {
  const accents = {
    'à': 'a', 'â': 'a', 'ä': 'a', 'á': 'a', 'ã': 'a', 'å': 'a', 'ā': 'a',
    'ç': 'c',
    'è': 'e', 'é': 'e', 'ê': 'e', 'ë': 'e',
    'ì': 'i', 'í': 'i', 'î': 'i', 'ï': 'i',
    'ñ': 'n',
    'ò': 'o', 'ó': 'o', 'ô': 'o', 'ö': 'o', 'õ': 'o',
    'ù': 'u', 'ú': 'u', 'û': 'u', 'ü': 'u',
    'ý': 'y', 'ÿ': 'y',
    'œ': 'oe', 'æ': 'ae',
    '-': ' ', '’': "'", 'ʿ': "'",
  };
  final buffer = StringBuffer();
  for (final rune in texte.toLowerCase().runes) {
    final c = String.fromCharCode(rune);
    buffer.write(accents[c] ?? c);
  }
  return buffer.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
}

/// Les 10 communes de la ville d'Abidjan. Bingerville, Anyama et Songon
/// (district d'Abidjan) sont des villes de la liste principale.
const communes = <Commune>[
  Commune('Plateau', 'Abidjan', "Côte d'Ivoire", [(5.322, -4.019)]),
  Commune('Adjamé', 'Abidjan', "Côte d'Ivoire", [
    (5.355, -4.022),
    (5.372, -4.015),
  ]),
  Commune('Attécoubé', 'Abidjan', "Côte d'Ivoire", [
    (5.335, -4.043),
    (5.322, -4.058),
    (5.365, -4.045),
  ]),
  Commune('Yopougon', 'Abidjan', "Côte d'Ivoire", [
    (5.340, -4.075),
    (5.360, -4.080),
    (5.322, -4.097),
    (5.330, -4.120),
    (5.375, -4.095),
  ]),
  Commune('Abobo', 'Abidjan', "Côte d'Ivoire", [
    (5.418, -4.017),
    (5.440, -4.035),
    (5.455, -4.052),
    (5.418, -3.997),
  ]),
  Commune('Cocody', 'Abidjan', "Côte d'Ivoire", [
    (5.345, -3.990),
    (5.370, -3.997),
    (5.398, -3.990),
    (5.365, -3.965),
    (5.372, -3.945),
    (5.378, -3.925),
    (5.340, -3.935),
    (5.333, -3.968),
  ]),
  Commune('Treichville', 'Abidjan', "Côte d'Ivoire", [
    (5.295, -4.008),
    (5.300, -3.999),
  ]),
  Commune('Marcory', 'Abidjan', "Côte d'Ivoire", [
    (5.302, -3.985),
    (5.282, -3.975),
    (5.298, -3.968),
  ]),
  Commune('Koumassi', 'Abidjan', "Côte d'Ivoire", [
    (5.295, -3.948),
    (5.302, -3.930),
    (5.285, -3.940),
  ]),
  Commune('Port-Bouët', 'Abidjan', "Côte d'Ivoire", [
    (5.252, -3.930),
    (5.260, -4.000),
    (5.257, -3.968),
    (5.250, -3.900),
    (5.258, -3.870),
    (5.245, -3.840),
  ]),
];

/// Villes principales (coordonnées du centre, 2 décimales : ≈ 1 km, sans effet
/// mesurable sur les horaires). Données géographiques, aucune API réseau.
const villes = <Ville>[
  // Côte d'Ivoire
  Ville('Abidjan', "Côte d'Ivoire", 5.35, -4.01),
  Ville('Yamoussoukro', "Côte d'Ivoire", 6.82, -5.28),
  Ville('Bouaké', "Côte d'Ivoire", 7.69, -5.03),
  Ville('Daloa', "Côte d'Ivoire", 6.88, -6.45),
  Ville('San-Pédro', "Côte d'Ivoire", 4.75, -6.64),
  Ville('Korhogo', "Côte d'Ivoire", 9.46, -5.63),
  Ville('Man', "Côte d'Ivoire", 7.41, -7.55),
  Ville('Gagnoa', "Côte d'Ivoire", 6.13, -5.95),
  Ville('Divo', "Côte d'Ivoire", 5.84, -5.36),
  Ville('Abengourou', "Côte d'Ivoire", 6.73, -3.49),
  Ville('Odienné', "Côte d'Ivoire", 9.51, -7.56),
  Ville('Séguéla', "Côte d'Ivoire", 7.96, -6.67),
  Ville('Bondoukou', "Côte d'Ivoire", 8.04, -2.80),
  Ville('Ferkessédougou', "Côte d'Ivoire", 9.59, -5.20),
  Ville('Soubré', "Côte d'Ivoire", 5.79, -6.61),
  Ville('Agboville', "Côte d'Ivoire", 5.93, -4.22),
  Ville('Grand-Bassam', "Côte d'Ivoire", 5.21, -3.74),
  Ville('Dabou', "Côte d'Ivoire", 5.32, -4.38),
  Ville('Bingerville', "Côte d'Ivoire", 5.36, -3.89),
  Ville('Anyama', "Côte d'Ivoire", 5.49, -4.05),
  Ville('Songon', "Côte d'Ivoire", 5.31, -4.25),
  Ville('Jacqueville', "Côte d'Ivoire", 5.21, -4.42),
  Ville('Alépé', "Côte d'Ivoire", 5.50, -3.66),
  Ville('Sassandra', "Côte d'Ivoire", 4.95, -6.08),
  Ville('Touba', "Côte d'Ivoire", 8.28, -7.68),
  Ville('Katiola', "Côte d'Ivoire", 8.14, -5.10),
  Ville('Boundiali', "Côte d'Ivoire", 9.52, -6.49),
  Ville('Dimbokro', "Côte d'Ivoire", 6.65, -4.71),
  Ville('Daoukro', "Côte d'Ivoire", 7.06, -3.96),
  Ville('Issia', "Côte d'Ivoire", 6.49, -6.59),
  Ville('Sinfra', "Côte d'Ivoire", 6.62, -5.91),
  Ville('Toumodi', "Côte d'Ivoire", 6.56, -5.02),
  Ville('Adzopé', "Côte d'Ivoire", 6.11, -3.86),
  Ville('Akoupé', "Côte d'Ivoire", 6.38, -3.89),
  Ville('Bouaflé', "Côte d'Ivoire", 6.99, -5.74),
  Ville('Oumé', "Côte d'Ivoire", 6.38, -5.42),
  Ville('Duékoué', "Côte d'Ivoire", 6.74, -7.35),
  Ville('Guiglo', "Côte d'Ivoire", 6.54, -7.49),
  Ville('Danané', "Côte d'Ivoire", 7.26, -8.15),
  Ville('Biankouma', "Côte d'Ivoire", 7.74, -7.61),
  Ville('Tengréla', "Côte d'Ivoire", 10.49, -6.41),
  Ville('Aboisso', "Côte d'Ivoire", 5.47, -3.21),
  Ville('Lakota', "Côte d'Ivoire", 5.85, -5.68),
  Ville('Tiassalé', "Côte d'Ivoire", 5.90, -4.82),
  Ville('Grand-Lahou', "Côte d'Ivoire", 5.13, -5.02),
  Ville('Mankono', "Côte d'Ivoire", 8.06, -6.19),
  Ville('Bouna', "Côte d'Ivoire", 9.27, -3.00),
  Ville('Tabou', "Côte d'Ivoire", 4.42, -7.35),
  Ville('Vavoua', "Côte d'Ivoire", 7.38, -6.48),
  Ville('Zuénoula', "Côte d'Ivoire", 7.43, -6.05),
  Ville('Béoumi', "Côte d'Ivoire", 7.67, -5.58),
  Ville('Sakassou', "Côte d'Ivoire", 7.45, -5.29),
  Ville('Bongouanou', "Côte d'Ivoire", 6.65, -4.20),
  Ville('Bocanda', "Côte d'Ivoire", 7.06, -4.50),
  Ville("M'Bahiakro", "Côte d'Ivoire", 7.45, -4.34),
  Ville('Tanda', "Côte d'Ivoire", 7.80, -3.17),
  Ville('Agnibilékrou', "Côte d'Ivoire", 7.13, -3.20),
  Ville('Kong', "Côte d'Ivoire", 9.15, -4.61),
  Ville('Dabakala', "Côte d'Ivoire", 8.36, -4.43),
  Ville('Minignan', "Côte d'Ivoire", 9.99, -7.84),

  // Afrique de l'Ouest
  Ville('Dakar', 'Sénégal', 14.72, -17.47),
  Ville('Thiès', 'Sénégal', 14.79, -16.93),
  Ville('Touba', 'Sénégal', 14.85, -15.88),
  Ville('Saint-Louis', 'Sénégal', 16.03, -16.49),
  Ville('Kaolack', 'Sénégal', 14.15, -16.07),
  Ville('Ziguinchor', 'Sénégal', 12.57, -16.27),
  Ville('Tambacounda', 'Sénégal', 13.77, -13.67),
  Ville('Mbour', 'Sénégal', 14.42, -16.96),
  Ville('Bamako', 'Mali', 12.64, -8.00),
  Ville('Sikasso', 'Mali', 11.32, -5.67),
  Ville('Ségou', 'Mali', 13.43, -6.26),
  Ville('Mopti', 'Mali', 14.49, -4.18),
  Ville('Kayes', 'Mali', 14.45, -11.44),
  Ville('Koutiala', 'Mali', 12.39, -5.46),
  Ville('Tombouctou', 'Mali', 16.77, -3.01),
  Ville('Gao', 'Mali', 16.27, -0.04),
  Ville('Ouagadougou', 'Burkina Faso', 12.37, -1.52),
  Ville('Bobo-Dioulasso', 'Burkina Faso', 11.18, -4.30),
  Ville('Koudougou', 'Burkina Faso', 12.25, -2.36),
  Ville('Banfora', 'Burkina Faso', 10.63, -4.76),
  Ville('Ouahigouya', 'Burkina Faso', 13.58, -2.42),
  Ville('Kaya', 'Burkina Faso', 13.09, -1.08),
  Ville("Fada N'Gourma", 'Burkina Faso', 12.06, 0.36),
  Ville('Dori', 'Burkina Faso', 14.04, -0.03),
  Ville('Conakry', 'Guinée', 9.64, -13.58),
  Ville('Kankan', 'Guinée', 10.38, -9.31),
  Ville('Labé', 'Guinée', 11.32, -12.28),
  Ville('Nzérékoré', 'Guinée', 7.76, -8.82),
  Ville('Kindia', 'Guinée', 10.06, -12.86),
  Ville('Boké', 'Guinée', 10.94, -14.30),
  Ville('Niamey', 'Niger', 13.51, 2.11),
  Ville('Zinder', 'Niger', 13.80, 8.99),
  Ville('Maradi', 'Niger', 13.50, 7.10),
  Ville('Agadez', 'Niger', 16.97, 7.99),
  Ville('Tahoua', 'Niger', 14.89, 5.27),
  Ville('Dosso', 'Niger', 13.05, 3.19),
  Ville('Lomé', 'Togo', 6.13, 1.22),
  Ville('Sokodé', 'Togo', 8.98, 1.13),
  Ville('Kara', 'Togo', 9.55, 1.19),
  Ville('Atakpamé', 'Togo', 7.53, 1.13),
  Ville('Cotonou', 'Bénin', 6.37, 2.39),
  Ville('Porto-Novo', 'Bénin', 6.50, 2.60),
  Ville('Parakou', 'Bénin', 9.34, 2.63),
  Ville('Djougou', 'Bénin', 9.71, 1.67),
  Ville('Abomey', 'Bénin', 7.18, 1.99),
  Ville('Natitingou', 'Bénin', 10.30, 1.38),
  Ville('Accra', 'Ghana', 5.60, -0.19),
  Ville('Kumasi', 'Ghana', 6.69, -1.62),
  Ville('Tamale', 'Ghana', 9.40, -0.84),
  Ville('Takoradi', 'Ghana', 4.90, -1.76),
  Ville('Wa', 'Ghana', 10.06, -2.50),
  Ville('Bolgatanga', 'Ghana', 10.79, -0.85),
  Ville('Lagos', 'Nigeria', 6.52, 3.38),
  Ville('Abuja', 'Nigeria', 9.08, 7.40),
  Ville('Kano', 'Nigeria', 12.00, 8.52),
  Ville('Ibadan', 'Nigeria', 7.38, 3.95),
  Ville('Kaduna', 'Nigeria', 10.52, 7.44),
  Ville('Sokoto', 'Nigeria', 13.06, 5.24),
  Ville('Maiduguri', 'Nigeria', 11.85, 13.16),
  Ville('Zaria', 'Nigeria', 11.09, 7.71),
  Ville('Ilorin', 'Nigeria', 8.50, 4.55),
  Ville('Katsina', 'Nigeria', 12.99, 7.60),
  Ville('Bauchi', 'Nigeria', 10.31, 9.84),
  Ville('Yola', 'Nigeria', 9.20, 12.48),
  Ville('Port Harcourt', 'Nigeria', 4.82, 7.03),
  Ville('Monrovia', 'Liberia', 6.30, -10.80),
  Ville('Freetown', 'Sierra Leone', 8.48, -13.23),
  Ville('Banjul', 'Gambie', 13.45, -16.58),
  Ville('Serekunda', 'Gambie', 13.44, -16.68),
  Ville('Bissau', 'Guinée-Bissau', 11.86, -15.60),
  Ville('Nouakchott', 'Mauritanie', 18.08, -15.98),
  Ville('Nouadhibou', 'Mauritanie', 20.94, -17.04),
  Ville('Praia', 'Cap-Vert', 14.93, -23.51),

  // Afrique centrale
  Ville('Yaoundé', 'Cameroun', 3.87, 11.52),
  Ville('Douala', 'Cameroun', 4.05, 9.70),
  Ville('Garoua', 'Cameroun', 9.30, 13.40),
  Ville('Maroua', 'Cameroun', 10.59, 14.32),
  Ville('Ngaoundéré', 'Cameroun', 7.32, 13.58),
  Ville('Bafoussam', 'Cameroun', 5.48, 10.42),
  Ville('Bamenda', 'Cameroun', 5.96, 10.15),
  Ville("N'Djamena", 'Tchad', 12.13, 15.06),
  Ville('Moundou', 'Tchad', 8.57, 16.08),
  Ville('Abéché', 'Tchad', 13.83, 20.83),
  Ville('Bangui', 'Centrafrique', 4.39, 18.56),
  Ville('Libreville', 'Gabon', 0.39, 9.45),
  Ville('Port-Gentil', 'Gabon', -0.72, 8.78),
  Ville('Brazzaville', 'Congo', -4.27, 15.27),
  Ville('Pointe-Noire', 'Congo', -4.78, 11.86),
  Ville('Kinshasa', 'RD Congo', -4.32, 15.31),
  Ville('Lubumbashi', 'RD Congo', -11.66, 27.48),
  Ville('Kisangani', 'RD Congo', 0.52, 25.19),
  Ville('Goma', 'RD Congo', -1.68, 29.23),
  Ville('Mbuji-Mayi', 'RD Congo', -6.13, 23.59),
  Ville('Malabo', 'Guinée équatoriale', 3.75, 8.78),
  Ville('São Tomé', 'Sao Tomé-et-Principe', 0.34, 6.73),

  // Afrique de l'Est et australe
  Ville('Khartoum', 'Soudan', 15.50, 32.56),
  Ville('Port-Soudan', 'Soudan', 19.62, 37.22),
  Ville('Addis-Abeba', 'Éthiopie', 9.03, 38.74),
  Ville('Harar', 'Éthiopie', 9.31, 42.12),
  Ville('Djibouti', 'Djibouti', 11.59, 43.15),
  Ville('Mogadiscio', 'Somalie', 2.05, 45.32),
  Ville('Hargeisa', 'Somalie', 9.56, 44.06),
  Ville('Asmara', 'Érythrée', 15.32, 38.93),
  Ville('Nairobi', 'Kenya', -1.29, 36.82),
  Ville('Mombasa', 'Kenya', -4.04, 39.67),
  Ville('Dar es Salaam', 'Tanzanie', -6.79, 39.21),
  Ville('Zanzibar', 'Tanzanie', -6.16, 39.19),
  Ville('Dodoma', 'Tanzanie', -6.16, 35.75),
  Ville('Kampala', 'Ouganda', 0.35, 32.58),
  Ville('Kigali', 'Rwanda', -1.94, 30.06),
  Ville('Bujumbura', 'Burundi', -3.38, 29.36),
  Ville('Gitega', 'Burundi', -3.43, 29.93),
  Ville('Moroni', 'Comores', -11.70, 43.26),
  Ville('Mamoudzou', 'Mayotte', -12.78, 45.23),
  Ville('Antananarivo', 'Madagascar', -18.88, 47.51),
  Ville('Port-Louis', 'Maurice', -20.16, 57.50),
  Ville('Saint-Denis', 'La Réunion', -20.88, 55.45),
  Ville('Maputo', 'Mozambique', -25.97, 32.57),
  Ville('Lilongwe', 'Malawi', -13.96, 33.79),
  Ville('Lusaka', 'Zambie', -15.39, 28.32),
  Ville('Harare', 'Zimbabwe', -17.83, 31.05),
  Ville('Luanda', 'Angola', -8.84, 13.23),
  Ville('Windhoek', 'Namibie', -22.56, 17.08),
  Ville('Gaborone', 'Botswana', -24.65, 25.91),
  Ville('Johannesburg', 'Afrique du Sud', -26.20, 28.05),
  Ville('Pretoria', 'Afrique du Sud', -25.75, 28.19),
  Ville('Le Cap', 'Afrique du Sud', -33.92, 18.42),
  Ville('Durban', 'Afrique du Sud', -29.86, 31.02),

  // Afrique du Nord
  Ville('Rabat', 'Maroc', 34.02, -6.84),
  Ville('Casablanca', 'Maroc', 33.57, -7.59),
  Ville('Fès', 'Maroc', 34.03, -5.00),
  Ville('Marrakech', 'Maroc', 31.63, -7.99),
  Ville('Tanger', 'Maroc', 35.76, -5.83),
  Ville('Agadir', 'Maroc', 30.43, -9.60),
  Ville('Meknès', 'Maroc', 33.90, -5.55),
  Ville('Oujda', 'Maroc', 34.68, -1.91),
  Ville('Tétouan', 'Maroc', 35.57, -5.37),
  Ville('Alger', 'Algérie', 36.75, 3.06),
  Ville('Oran', 'Algérie', 35.70, -0.63),
  Ville('Constantine', 'Algérie', 36.37, 6.61),
  Ville('Annaba', 'Algérie', 36.90, 7.77),
  Ville('Blida', 'Algérie', 36.47, 2.83),
  Ville('Sétif', 'Algérie', 36.19, 5.41),
  Ville('Batna', 'Algérie', 35.56, 6.17),
  Ville('Tlemcen', 'Algérie', 34.88, -1.32),
  Ville('Béjaïa', 'Algérie', 36.75, 5.06),
  Ville('Ghardaïa', 'Algérie', 32.49, 3.67),
  Ville('Tamanrasset', 'Algérie', 22.79, 5.53),
  Ville('Tunis', 'Tunisie', 36.81, 10.18),
  Ville('Sfax', 'Tunisie', 34.74, 10.76),
  Ville('Sousse', 'Tunisie', 35.83, 10.64),
  Ville('Kairouan', 'Tunisie', 35.68, 10.10),
  Ville('Bizerte', 'Tunisie', 37.27, 9.87),
  Ville('Gabès', 'Tunisie', 33.88, 10.10),
  Ville('Tripoli', 'Libye', 32.89, 13.19),
  Ville('Benghazi', 'Libye', 32.12, 20.09),
  Ville('Misrata', 'Libye', 32.38, 15.09),
  Ville('Le Caire', 'Égypte', 30.04, 31.24),
  Ville('Alexandrie', 'Égypte', 31.20, 29.92),
  Ville('Gizeh', 'Égypte', 30.01, 31.21),
  Ville('Louxor', 'Égypte', 25.69, 32.64),
  Ville('Assouan', 'Égypte', 24.09, 32.90),
  Ville('Port-Saïd', 'Égypte', 31.27, 32.30),

  // Moyen-Orient
  Ville('La Mecque', 'Arabie saoudite', 21.42, 39.83),
  Ville('Médine', 'Arabie saoudite', 24.47, 39.61),
  Ville('Riyad', 'Arabie saoudite', 24.71, 46.68),
  Ville('Djeddah', 'Arabie saoudite', 21.49, 39.19),
  Ville('Dammam', 'Arabie saoudite', 26.43, 50.10),
  Ville('Taëf', 'Arabie saoudite', 21.27, 40.42),
  Ville('Tabouk', 'Arabie saoudite', 28.38, 36.57),
  Ville('Abha', 'Arabie saoudite', 18.22, 42.51),
  Ville('Dubaï', 'Émirats arabes unis', 25.20, 55.27),
  Ville('Abou Dabi', 'Émirats arabes unis', 24.45, 54.38),
  Ville('Charjah', 'Émirats arabes unis', 25.35, 55.39),
  Ville('Doha', 'Qatar', 25.29, 51.53),
  Ville('Manama', 'Bahreïn', 26.23, 50.59),
  Ville('Koweït', 'Koweït', 29.38, 47.99),
  Ville('Mascate', 'Oman', 23.59, 58.41),
  Ville('Sanaa', 'Yémen', 15.37, 44.19),
  Ville('Aden', 'Yémen', 12.79, 45.04),
  Ville('Amman', 'Jordanie', 31.95, 35.93),
  Ville('Jérusalem (Al-Qods)', '', 31.78, 35.23),
  Ville('Gaza', 'Palestine', 31.50, 34.47),
  Ville('Ramallah', 'Palestine', 31.90, 35.20),
  Ville('Hébron', 'Palestine', 31.53, 35.10),
  Ville('Beyrouth', 'Liban', 33.89, 35.50),
  Ville('Tripoli', 'Liban', 34.44, 35.85),
  Ville('Damas', 'Syrie', 33.51, 36.29),
  Ville('Alep', 'Syrie', 36.20, 37.13),
  Ville('Homs', 'Syrie', 34.73, 36.71),
  Ville('Bagdad', 'Irak', 33.31, 44.36),
  Ville('Bassora', 'Irak', 30.51, 47.81),
  Ville('Mossoul', 'Irak', 36.34, 43.13),
  Ville('Erbil', 'Irak', 36.19, 44.01),
  Ville('Nadjaf', 'Irak', 32.00, 44.33),
  Ville('Kerbala', 'Irak', 32.62, 44.02),
  Ville('Téhéran', 'Iran', 35.69, 51.39),
  Ville('Mashhad', 'Iran', 36.30, 59.61),
  Ville('Ispahan', 'Iran', 32.65, 51.67),
  Ville('Tabriz', 'Iran', 38.08, 46.29),
  Ville('Chiraz', 'Iran', 29.59, 52.58),
  Ville('Qom', 'Iran', 34.64, 50.88),
  Ville('Istanbul', 'Turquie', 41.01, 28.98),
  Ville('Ankara', 'Turquie', 39.93, 32.86),
  Ville('Izmir', 'Turquie', 38.42, 27.14),
  Ville('Bursa', 'Turquie', 40.19, 29.06),
  Ville('Konya', 'Turquie', 37.87, 32.48),
  Ville('Antalya', 'Turquie', 36.90, 30.70),
  Ville('Gaziantep', 'Turquie', 37.07, 37.38),
  Ville('Diyarbakır', 'Turquie', 37.91, 40.24),

  // Asie centrale et du Sud
  Ville('Kaboul', 'Afghanistan', 34.56, 69.21),
  Ville('Hérat', 'Afghanistan', 34.35, 62.20),
  Ville('Kandahar', 'Afghanistan', 31.61, 65.71),
  Ville('Karachi', 'Pakistan', 24.86, 67.01),
  Ville('Lahore', 'Pakistan', 31.55, 74.34),
  Ville('Islamabad', 'Pakistan', 33.68, 73.05),
  Ville('Rawalpindi', 'Pakistan', 33.60, 73.04),
  Ville('Faisalabad', 'Pakistan', 31.42, 73.08),
  Ville('Peshawar', 'Pakistan', 34.01, 71.58),
  Ville('Multan', 'Pakistan', 30.16, 71.52),
  Ville('Quetta', 'Pakistan', 30.18, 66.98),
  Ville('Hyderabad', 'Pakistan', 25.40, 68.37),
  Ville('New Delhi', 'Inde', 28.61, 77.21),
  Ville('Mumbai', 'Inde', 19.08, 72.88),
  Ville('Hyderabad', 'Inde', 17.39, 78.49),
  Ville('Bangalore', 'Inde', 12.97, 77.59),
  Ville('Chennai', 'Inde', 13.08, 80.27),
  Ville('Kolkata', 'Inde', 22.57, 88.36),
  Ville('Lucknow', 'Inde', 26.85, 80.95),
  Ville('Ahmedabad', 'Inde', 23.02, 72.57),
  Ville('Dacca', 'Bangladesh', 23.81, 90.41),
  Ville('Chittagong', 'Bangladesh', 22.36, 91.78),
  Ville('Sylhet', 'Bangladesh', 24.89, 91.87),
  Ville('Colombo', 'Sri Lanka', 6.93, 79.86),
  Ville('Malé', 'Maldives', 4.18, 73.51),
  Ville('Tachkent', 'Ouzbékistan', 41.30, 69.24),
  Ville('Samarcande', 'Ouzbékistan', 39.65, 66.96),
  Ville('Boukhara', 'Ouzbékistan', 39.77, 64.42),
  Ville('Almaty', 'Kazakhstan', 43.24, 76.89),
  Ville('Astana', 'Kazakhstan', 51.17, 71.45),
  Ville('Bichkek', 'Kirghizistan', 42.87, 74.59),
  Ville('Douchanbé', 'Tadjikistan', 38.56, 68.79),
  Ville('Achgabat', 'Turkménistan', 37.96, 58.33),
  Ville('Bakou', 'Azerbaïdjan', 40.41, 49.87),

  // Asie du Sud-Est et de l'Est, Océanie
  Ville('Jakarta', 'Indonésie', -6.21, 106.85),
  Ville('Surabaya', 'Indonésie', -7.25, 112.75),
  Ville('Bandung', 'Indonésie', -6.92, 107.61),
  Ville('Medan', 'Indonésie', 3.60, 98.67),
  Ville('Makassar', 'Indonésie', -5.15, 119.43),
  Ville('Yogyakarta', 'Indonésie', -7.80, 110.36),
  Ville('Semarang', 'Indonésie', -6.97, 110.42),
  Ville('Palembang', 'Indonésie', -2.98, 104.76),
  Ville('Banda Aceh', 'Indonésie', 5.55, 95.32),
  Ville('Kuala Lumpur', 'Malaisie', 3.14, 101.69),
  Ville('George Town', 'Malaisie', 5.41, 100.33),
  Ville('Johor Bahru', 'Malaisie', 1.49, 103.74),
  Ville('Kota Bharu', 'Malaisie', 6.13, 102.24),
  Ville('Singapour', 'Singapour', 1.35, 103.82),
  Ville('Bandar Seri Begawan', 'Brunei', 4.90, 114.94),
  Ville('Manille', 'Philippines', 14.60, 120.98),
  Ville('Zamboanga', 'Philippines', 6.91, 122.08),
  Ville('Marawi', 'Philippines', 8.00, 124.29),
  Ville('Bangkok', 'Thaïlande', 13.76, 100.50),
  Ville('Pattani', 'Thaïlande', 6.87, 101.25),
  Ville('Pékin', 'Chine', 39.90, 116.41),
  Ville('Shanghai', 'Chine', 31.23, 121.47),
  Ville('Canton', 'Chine', 23.13, 113.26),
  Ville('Ürümqi', 'Chine', 43.83, 87.62),
  Ville('Tokyo', 'Japon', 35.68, 139.69),
  Ville('Séoul', 'Corée du Sud', 37.57, 126.98),
  Ville('Sydney', 'Australie', -33.87, 151.21),
  Ville('Melbourne', 'Australie', -37.81, 144.96),
  Ville('Auckland', 'Nouvelle-Zélande', -36.85, 174.76),

  // Europe
  Ville('Paris', 'France', 48.86, 2.35),
  Ville('Marseille', 'France', 43.30, 5.37),
  Ville('Lyon', 'France', 45.76, 4.84),
  Ville('Toulouse', 'France', 43.60, 1.44),
  Ville('Nice', 'France', 43.70, 7.27),
  Ville('Lille', 'France', 50.63, 3.06),
  Ville('Strasbourg', 'France', 48.57, 7.75),
  Ville('Bordeaux', 'France', 44.84, -0.58),
  Ville('Nantes', 'France', 47.22, -1.55),
  Ville('Montpellier', 'France', 43.61, 3.88),
  Ville('Rennes', 'France', 48.11, -1.68),
  Ville('Grenoble', 'France', 45.19, 5.72),
  Ville('Saint-Étienne', 'France', 45.44, 4.39),
  Ville('Mulhouse', 'France', 47.75, 7.34),
  Ville('Rouen', 'France', 49.44, 1.10),
  Ville('Reims', 'France', 49.26, 4.03),
  Ville('Le Havre', 'France', 49.49, 0.11),
  Ville('Toulon', 'France', 43.12, 5.93),
  Ville('Dijon', 'France', 47.32, 5.04),
  Ville('Nancy', 'France', 48.69, 6.18),
  Ville('Metz', 'France', 49.12, 6.18),
  Ville('Clermont-Ferrand', 'France', 45.78, 3.08),
  Ville('Perpignan', 'France', 42.70, 2.90),
  Ville('Avignon', 'France', 43.95, 4.81),
  Ville('Orléans', 'France', 47.90, 1.91),
  Ville('Tours', 'France', 47.39, 0.69),
  Ville('Limoges', 'France', 45.83, 1.26),
  Ville('Poitiers', 'France', 46.58, 0.34),
  Ville('Angers', 'France', 47.47, -0.55),
  Ville('Brest', 'France', 48.39, -4.49),
  Ville('Caen', 'France', 49.18, -0.37),
  Ville('Amiens', 'France', 49.89, 2.30),
  Ville('Besançon', 'France', 47.24, 6.02),
  Ville('Bruxelles', 'Belgique', 50.85, 4.35),
  Ville('Anvers', 'Belgique', 51.22, 4.40),
  Ville('Liège', 'Belgique', 50.63, 5.57),
  Ville('Charleroi', 'Belgique', 50.41, 4.44),
  Ville('Gand', 'Belgique', 51.05, 3.72),
  Ville('Genève', 'Suisse', 46.20, 6.14),
  Ville('Lausanne', 'Suisse', 46.52, 6.63),
  Ville('Zurich', 'Suisse', 47.38, 8.54),
  Ville('Berne', 'Suisse', 46.95, 7.45),
  Ville('Bâle', 'Suisse', 47.56, 7.59),
  Ville('Luxembourg', 'Luxembourg', 49.61, 6.13),
  Ville('Londres', 'Royaume-Uni', 51.51, -0.13),
  Ville('Birmingham', 'Royaume-Uni', 52.49, -1.89),
  Ville('Manchester', 'Royaume-Uni', 53.48, -2.24),
  Ville('Bradford', 'Royaume-Uni', 53.80, -1.75),
  Ville('Leicester', 'Royaume-Uni', 52.64, -1.13),
  Ville('Glasgow', 'Royaume-Uni', 55.86, -4.25),
  Ville('Dublin', 'Irlande', 53.35, -6.26),
  Ville('Berlin', 'Allemagne', 52.52, 13.40),
  Ville('Hambourg', 'Allemagne', 53.55, 9.99),
  Ville('Munich', 'Allemagne', 48.14, 11.58),
  Ville('Cologne', 'Allemagne', 50.94, 6.96),
  Ville('Francfort', 'Allemagne', 50.11, 8.68),
  Ville('Stuttgart', 'Allemagne', 48.78, 9.18),
  Ville('Düsseldorf', 'Allemagne', 51.23, 6.77),
  Ville('Amsterdam', 'Pays-Bas', 52.37, 4.90),
  Ville('Rotterdam', 'Pays-Bas', 51.92, 4.48),
  Ville('La Haye', 'Pays-Bas', 52.08, 4.30),
  Ville('Madrid', 'Espagne', 40.42, -3.70),
  Ville('Barcelone', 'Espagne', 41.39, 2.17),
  Ville('Séville', 'Espagne', 37.39, -5.98),
  Ville('Valence', 'Espagne', 39.47, -0.38),
  Ville('Ceuta', 'Espagne', 35.89, -5.32),
  Ville('Melilla', 'Espagne', 35.29, -2.94),
  Ville('Lisbonne', 'Portugal', 38.72, -9.14),
  Ville('Rome', 'Italie', 41.90, 12.50),
  Ville('Milan', 'Italie', 45.46, 9.19),
  Ville('Turin', 'Italie', 45.07, 7.69),
  Ville('Naples', 'Italie', 40.85, 14.27),
  Ville('Vienne', 'Autriche', 48.21, 16.37),
  Ville('Stockholm', 'Suède', 59.33, 18.07),
  Ville('Malmö', 'Suède', 55.60, 13.00),
  Ville('Oslo', 'Norvège', 59.91, 10.75),
  Ville('Copenhague', 'Danemark', 55.68, 12.57),
  Ville('Helsinki', 'Finlande', 60.17, 24.94),
  Ville('Sarajevo', 'Bosnie-Herzégovine', 43.86, 18.41),
  Ville('Tirana', 'Albanie', 41.33, 19.82),
  Ville('Pristina', 'Kosovo', 42.66, 21.17),
  Ville('Skopje', 'Macédoine du Nord', 42.00, 21.43),
  Ville('Athènes', 'Grèce', 37.98, 23.73),
  Ville('Sofia', 'Bulgarie', 42.70, 23.32),
  Ville('Bucarest', 'Roumanie', 44.43, 26.10),
  Ville('Varsovie', 'Pologne', 52.23, 21.01),
  Ville('Kiev', 'Ukraine', 50.45, 30.52),
  Ville('Moscou', 'Russie', 55.76, 37.62),
  Ville('Saint-Pétersbourg', 'Russie', 59.93, 30.36),
  Ville('Kazan', 'Russie', 55.79, 49.12),
  Ville('Grozny', 'Russie', 43.32, 45.69),
  Ville('Makhatchkala', 'Russie', 42.98, 47.50),

  // Amériques
  Ville('Montréal', 'Canada', 45.50, -73.57),
  Ville('Québec', 'Canada', 46.81, -71.21),
  Ville('Ottawa', 'Canada', 45.42, -75.70),
  Ville('Toronto', 'Canada', 43.65, -79.38),
  Ville('Vancouver', 'Canada', 49.28, -123.12),
  Ville('Calgary', 'Canada', 51.05, -114.07),
  Ville('Edmonton', 'Canada', 53.55, -113.49),
  Ville('New York', 'États-Unis', 40.71, -74.01),
  Ville('Washington', 'États-Unis', 38.91, -77.04),
  Ville('Philadelphie', 'États-Unis', 39.95, -75.17),
  Ville('Chicago', 'États-Unis', 41.88, -87.63),
  Ville('Detroit', 'États-Unis', 42.33, -83.05),
  Ville('Dearborn', 'États-Unis', 42.32, -83.18),
  Ville('Minneapolis', 'États-Unis', 44.98, -93.27),
  Ville('Atlanta', 'États-Unis', 33.75, -84.39),
  Ville('Miami', 'États-Unis', 25.76, -80.19),
  Ville('Houston', 'États-Unis', 29.76, -95.37),
  Ville('Dallas', 'États-Unis', 32.78, -96.80),
  Ville('Los Angeles', 'États-Unis', 34.05, -118.24),
  Ville('San Francisco', 'États-Unis', 37.77, -122.42),
  Ville('Mexico', 'Mexique', 19.43, -99.13),
  Ville('Port-au-Prince', 'Haïti', 18.54, -72.34),
  Ville('Pointe-à-Pitre', 'Guadeloupe', 16.24, -61.53),
  Ville('Fort-de-France', 'Martinique', 14.62, -61.06),
  Ville("Port-d'Espagne", 'Trinité-et-Tobago', 10.66, -61.51),
  Ville('Paramaribo', 'Suriname', 5.85, -55.20),
  Ville('Cayenne', 'Guyane', 4.92, -52.31),
  Ville('Caracas', 'Venezuela', 10.48, -66.90),
  Ville('Bogota', 'Colombie', 4.71, -74.07),
  Ville('Lima', 'Pérou', -12.05, -77.04),
  Ville('São Paulo', 'Brésil', -23.55, -46.63),
  Ville('Rio de Janeiro', 'Brésil', -22.91, -43.17),
  Ville('Brasilia', 'Brésil', -15.79, -47.88),
  Ville('Buenos Aires', 'Argentine', -34.60, -58.38),
  Ville('Santiago', 'Chili', -33.45, -70.67),
];
