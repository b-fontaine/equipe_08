// Règle métier pure : la disponibilité d'un poste pour un quart (règles 2 et 3).
import '../entities/arret.dart';
import '../entities/disponibilite.dart';

/// Calcule la disponibilité du quart qui va de [debutQuart] à [finQuart] (UTC).
///
/// Temps requis = durée réelle du quart − arrêts planifiés.
/// Temps de marche = temps requis − arrêts non planifiés.
/// Disponibilité = temps de marche ÷ temps requis, non calculable si le temps
/// requis vaut zéro.
Disponibilite calculerDisponibilite({
  required DateTime debutQuart,
  required DateTime finQuart,
  required List<Arret> arrets,
}) {
  final ouverture = finQuart.difference(debutQuart);
  final retenus = <ArretRetenu>[
    for (final arret in arrets)
      if (_dureeDansLeQuart(arret, debutQuart, finQuart) case final duree
          when duree > Duration.zero)
        (arret: arret, duree: duree),
  ];
  Duration cumul({required bool planifie}) => retenus
      .where((r) => r.arret.planifie == planifie)
      .fold(Duration.zero, (total, r) => total + r.duree);

  final tempsRequis = ouverture - cumul(planifie: true);
  final tempsDeMarche = tempsRequis - cumul(planifie: false);
  return Disponibilite(
    tempsRequis: tempsRequis,
    tempsDeMarche: tempsDeMarche,
    taux: tempsRequis > Duration.zero
        ? tempsDeMarche.inMicroseconds / tempsRequis.inMicroseconds
        : null,
    arretsRetenus: retenus,
  );
}

/// Durée de [arret] tronquée aux bornes du quart : seule la partie comprise
/// entre [debutQuart] et [finQuart] compte ; un arrêt hors du quart vaut zéro.
Duration _dureeDansLeQuart(
  Arret arret,
  DateTime debutQuart,
  DateTime finQuart,
) {
  final debut = arret.debut.isBefore(debutQuart) ? debutQuart : arret.debut;
  final fin = arret.fin.isAfter(finQuart) ? finQuart : arret.fin;
  return fin.isAfter(debut) ? fin.difference(debut) : Duration.zero;
}
