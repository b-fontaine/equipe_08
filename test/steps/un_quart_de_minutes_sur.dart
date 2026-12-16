// Étape « un quart de {n} minutes sur {'poste'} » : repart d'une application vide
// et enregistre un quart de cette durée, le 6 octobre 2026 à partir de 05:00 (Paris).
import 'package:flutter_test/flutter_test.dart';

import '../helpers/scenario_disponibilite.dart';

/// Usage: un quart de {480} minutes sur {'presse 1'}
Future<void> unQuartDeMinutesSur(
  WidgetTester tester,
  num minutes,
  String poste,
) => commencerScenarioAvecUnQuart(
  poste: poste,
  debut: debutQuartParDefaut,
  fin: debutQuartParDefaut.add(Duration(minutes: minutes.toInt())),
);
