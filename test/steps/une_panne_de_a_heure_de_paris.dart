// Étape « une panne de {'hh:mm'} à {'hh:mm'} heure de Paris » : arrêt subi, le jour du quart.
import 'package:flutter_test/flutter_test.dart';

import '../helpers/scenario_disponibilite.dart';

/// Usage: une panne de {'12:30'} à {'13:30'} heure de Paris
Future<void> unePanneDeAHeureDeParis(
  WidgetTester tester,
  String debut,
  String fin,
) => ajouterArret(
  motif: 'Panne',
  debut: heureDeParisLe6Octobre2026(debut),
  fin: heureDeParisLe6Octobre2026(fin),
  planifie: false,
);
