// Aide des scénarios de disponibilité : repart d'une application vide et retient
// le quart du scénario, pour que les étapes « arrêt » sachent où se placer.
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/data/base_de_donnees.dart';
import 'package:projet_fil_rouge/core/di/injection.dart';
import 'package:projet_fil_rouge/features/disponibilite/domain/entities/arret.dart';
import 'package:projet_fil_rouge/features/disponibilite/domain/entities/quart.dart';
import 'package:projet_fil_rouge/features/disponibilite/domain/repositories/quarts_repository.dart';

/// Le quart créé par la première étape du scénario.
late Quart _quart;

/// Instant où commence le prochain arrêt ajouté « à la suite ».
late DateTime _prochainArret;

/// Repart d'une application vide (base en mémoire) et enregistre le quart du scénario.
Future<void> commencerScenarioAvecUnQuart({
  required String poste,
  required DateTime debut,
  required DateTime fin,
}) async {
  await sl.reset();
  configurerDependances(base: BaseDeDonnees(NativeDatabase.memory()));
  addTearDown(sl.reset);
  _quart = Quart(poste: poste, debut: debut, fin: fin);
  _prochainArret = debut;
  await sl<QuartsRepository>().enregistrerQuart(_quart);
}

/// Ajoute au quart du scénario un arrêt de [minutes], placé juste après le précédent.
Future<void> ajouterArretALaSuite({
  required String motif,
  required int minutes,
  required bool planifie,
}) async {
  final debut = _prochainArret;
  _prochainArret = debut.add(Duration(minutes: minutes));
  await sl<QuartsRepository>().enregistrerArret(
    poste: _quart.poste,
    arret: Arret(
      motif: motif,
      debut: debut,
      fin: _prochainArret,
      planifie: planifie,
    ),
  );
}

/// Ajoute au quart du scénario un arrêt borné par deux instants en UTC.
Future<void> ajouterArret({
  required String motif,
  required DateTime debut,
  required DateTime fin,
  required bool planifie,
}) => sl<QuartsRepository>().enregistrerArret(
  poste: _quart.poste,
  arret: Arret(motif: motif, debut: debut, fin: fin, planifie: planifie),
);

/// Instant UTC d'une heure de Paris (« 05:00 ») le mardi 6 octobre 2026.
/// Ce jour-là, Paris est à l'heure d'été : UTC + 2 h.
DateTime heureDeParisLe6Octobre2026(String heure) {
  final [h, m] = heure.split(':').map(int.parse).toList();
  return DateTime.utc(2026, 10, 6, h, m).subtract(const Duration(hours: 2));
}

/// Début du quart du scénario quand l'étape ne donne pas de date :
/// mardi 6 octobre 2026 à 05:00, heure de Paris (équipe du matin).
final debutQuartParDefaut = heureDeParisLe6Octobre2026('05:00');
