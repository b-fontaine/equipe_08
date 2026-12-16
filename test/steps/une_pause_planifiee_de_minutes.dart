// Étape « une pause planifiée de {n} minutes » : arrêt prévu, il réduit le temps requis.
import 'package:flutter_test/flutter_test.dart';

import '../helpers/scenario_disponibilite.dart';

/// Usage: une pause planifiée de {30} minutes
Future<void> unePausePlanifieeDeMinutes(WidgetTester tester, num minutes) =>
    ajouterArretALaSuite(
      motif: 'Pause',
      minutes: minutes.toInt(),
      planifie: true,
    );
