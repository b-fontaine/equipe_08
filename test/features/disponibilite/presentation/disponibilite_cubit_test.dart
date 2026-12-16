// Tests du DisponibiliteCubit avec blocTest : la suite d'états attendue.
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/disponibilite/data/quarts_repository_memoire.dart';
import 'package:projet_fil_rouge/features/disponibilite/domain/entities/disponibilite.dart';
import 'package:projet_fil_rouge/features/disponibilite/domain/entities/quart.dart';
import 'package:projet_fil_rouge/features/disponibilite/domain/usecases/consulter_disponibilite.dart';
import 'package:projet_fil_rouge/features/disponibilite/presentation/disponibilite_cubit.dart';
import 'package:projet_fil_rouge/features/disponibilite/presentation/disponibilite_state.dart';

void main() {
  late QuartsRepositoryMemoire repository;

  setUp(() => repository = QuartsRepositoryMemoire());

  DisponibiliteCubit construire() => DisponibiliteCubit(
    consulterDisponibilite: ConsulterDisponibilite(repository),
  );

  blocTest<DisponibiliteCubit, DisponibiliteState>(
    'consulter une presse sans quart affiche le chargement, puis « aucun quart »',
    build: construire,
    act: (cubit) => cubit.consulter('presse 1'),
    expect: () => const [
      DisponibiliteChargement(),
      DisponibiliteAucunQuart('presse 1'),
    ],
  );

  blocTest<DisponibiliteCubit, DisponibiliteState>(
    'consulter une presse avec un quart affiche sa disponibilité',
    setUp: () => repository.enregistrerQuart(
      Quart(
        poste: 'presse 1',
        debut: DateTime.utc(2026, 10, 6, 3),
        fin: DateTime.utc(2026, 10, 6, 11),
      ),
    ),
    build: construire,
    act: (cubit) => cubit.consulter('presse 1'),
    expect: () => const [
      DisponibiliteChargement(),
      DisponibilitePrete(
        poste: 'presse 1',
        disponibilite: Disponibilite(
          tempsRequis: Duration(minutes: 480),
          tempsDeMarche: Duration(minutes: 480),
          taux: 1.0,
        ),
      ),
    ],
  );
}
