// Étape « un changement de série de {n} minutes » : arrêt non planifié (glossaire).
import 'package:flutter_test/flutter_test.dart';

import '../helpers/scenario_disponibilite.dart';

/// Usage: un changement de série de {15} minutes
Future<void> unChangementDeSerieDeMinutes(WidgetTester tester, num minutes) =>
    ajouterArretALaSuite(
      motif: 'Changement de série',
      minutes: minutes.toInt(),
      planifie: false,
    );
