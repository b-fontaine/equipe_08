// Étape « la durée retenue pour la panne est de {n} minutes » : l'écran liste la panne
// avec sa durée tronquée aux bornes du quart.
import 'package:flutter_test/flutter_test.dart';

/// Usage: la durée retenue pour la panne est de {30} minutes
Future<void> laDureeRetenuePourLaPanneEstDeMinutes(
  WidgetTester tester,
  num minutes,
) async {
  expect(find.text('Panne : $minutes min'), findsOneWidget);
}
