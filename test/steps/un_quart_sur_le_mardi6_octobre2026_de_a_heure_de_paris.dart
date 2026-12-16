// Étape « un quart sur {'poste'} le mardi 6 octobre 2026 de {'hh:mm'} à {'hh:mm'}
// heure de Paris » : repart d'une application vide et enregistre ce quart, en UTC.
import 'package:flutter_test/flutter_test.dart';

import '../helpers/scenario_disponibilite.dart';

/// Usage: un quart sur {'presse 1'} le mardi 6 octobre 2026 de {'05:00'} à {'13:00'} heure de Paris
Future<void> unQuartSurLeMardi6Octobre2026DeAHeureDeParis(
  WidgetTester tester,
  String poste,
  String debut,
  String fin,
) => commencerScenarioAvecUnQuart(
  poste: poste,
  debut: heureDeParisLe6Octobre2026(debut),
  fin: heureDeParisLe6Octobre2026(fin),
);
