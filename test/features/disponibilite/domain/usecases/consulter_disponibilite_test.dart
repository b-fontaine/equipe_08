// Tests du cas d'usage ConsulterDisponibilite, sur le rangement en mémoire.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/disponibilite/data/quarts_repository_memoire.dart';
import 'package:projet_fil_rouge/features/disponibilite/domain/entities/arret.dart';
import 'package:projet_fil_rouge/features/disponibilite/domain/entities/quart.dart';
import 'package:projet_fil_rouge/features/disponibilite/domain/usecases/consulter_disponibilite.dart';

void main() {
  test('sans quart pour la presse, la disponibilité est nulle', () async {
    final consulter = ConsulterDisponibilite(QuartsRepositoryMemoire());

    expect(await consulter('presse 1'), isNull);
  });

  test(
    'calcule la disponibilité du dernier quart avec les arrêts de la presse',
    () async {
      final repository = QuartsRepositoryMemoire();
      final debut = DateTime.utc(2026, 10, 6, 3);
      await repository.enregistrerQuart(
        Quart(
          poste: 'presse 1',
          debut: debut,
          fin: debut.add(const Duration(minutes: 480)),
        ),
      );
      await repository.enregistrerArret(
        poste: 'presse 1',
        arret: Arret(
          motif: 'Panne',
          debut: debut.add(const Duration(minutes: 450)),
          fin: debut.add(const Duration(minutes: 510)),
          planifie: false,
        ),
      );

      final disponibilite = await ConsulterDisponibilite(repository)(
        'presse 1',
      );

      expect(disponibilite?.tempsDeMarche, const Duration(minutes: 450));
      expect(disponibilite?.taux, closeTo(450 / 480, 1e-9));
    },
  );
}
