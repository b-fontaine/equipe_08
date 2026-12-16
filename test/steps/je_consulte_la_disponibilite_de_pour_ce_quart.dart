// Étape « je consulte la disponibilité de {'poste'} pour ce quart » : ouvre l'écran
// de la disponibilité du poste et attend la fin du calcul.
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projet_fil_rouge/core/di/injection.dart';
import 'package:projet_fil_rouge/features/disponibilite/presentation/disponibilite_cubit.dart';
import 'package:projet_fil_rouge/features/disponibilite/presentation/disponibilite_page.dart';

/// Usage: je consulte la disponibilité de {'presse 1'} pour ce quart
Future<void> jeConsulteLaDisponibiliteDePourCeQuart(
  WidgetTester tester,
  String poste,
) async {
  await tester.pumpWidget(
    MaterialApp(
      home: BlocProvider(
        create: (_) => sl<DisponibiliteCubit>()..consulter(poste),
        child: const DisponibilitePage(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}
