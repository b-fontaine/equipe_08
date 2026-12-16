// Tests du rangement provisoire en mémoire des quarts et des arrêts.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/disponibilite/data/quarts_repository_memoire.dart';
import 'package:projet_fil_rouge/features/disponibilite/domain/entities/arret.dart';
import 'package:projet_fil_rouge/features/disponibilite/domain/entities/quart.dart';

void main() {
  final matin = Quart(
    poste: 'presse 1',
    debut: DateTime.utc(2026, 10, 6, 3),
    fin: DateTime.utc(2026, 10, 6, 11),
  );
  final apresMidi = Quart(
    poste: 'presse 1',
    debut: DateTime.utc(2026, 10, 6, 11),
    fin: DateTime.utc(2026, 10, 6, 19),
  );
  final panne = Arret(
    motif: 'Panne',
    debut: DateTime.utc(2026, 10, 6, 4),
    fin: DateTime.utc(2026, 10, 6, 5),
    planifie: false,
  );

  test(
    'sans quart enregistré, le dernier quart d’une presse est nul',
    () async {
      final repository = QuartsRepositoryMemoire();

      expect(await repository.dernierQuart('presse 1'), isNull);
    },
  );

  test('renvoie le dernier quart enregistré pour la presse demandée', () async {
    final repository = QuartsRepositoryMemoire();
    await repository.enregistrerQuart(matin);
    await repository.enregistrerQuart(apresMidi);

    expect(await repository.dernierQuart('presse 1'), apresMidi);
    expect(await repository.dernierQuart('presse 2'), isNull);
  });

  test('renvoie les arrêts de la presse demandée uniquement', () async {
    final repository = QuartsRepositoryMemoire();
    await repository.enregistrerArret(poste: 'presse 1', arret: panne);

    expect(await repository.arrets('presse 1'), [panne]);
    expect(await repository.arrets('presse 2'), isEmpty);
  });
}
