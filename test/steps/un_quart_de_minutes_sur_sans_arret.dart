// Étape « un quart de {n} minutes sur {'poste'} sans arrêt » : même quart, aucun arrêt.
import 'package:flutter_test/flutter_test.dart';

import 'un_quart_de_minutes_sur.dart';

/// Usage: un quart de {480} minutes sur {'presse 1'} sans arrêt
Future<void> unQuartDeMinutesSurSansArret(
  WidgetTester tester,
  num minutes,
  String poste,
) => unQuartDeMinutesSur(tester, minutes, poste);
