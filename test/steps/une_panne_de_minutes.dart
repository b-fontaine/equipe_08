// Étape « une panne de {n} minutes » : arrêt subi, il réduit le temps de marche.
import 'package:flutter_test/flutter_test.dart';

import '../helpers/scenario_disponibilite.dart';

/// Usage: une panne de {45} minutes
Future<void> unePanneDeMinutes(WidgetTester tester, num minutes) =>
    ajouterArretALaSuite(
      motif: 'Panne',
      minutes: minutes.toInt(),
      planifie: false,
    );
