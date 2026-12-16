// Tests unitaires de la règle calculerDisponibilite (story 4, règles 2 et 3).
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/disponibilite/domain/entities/arret.dart';
import 'package:projet_fil_rouge/features/disponibilite/domain/regles/calculer_disponibilite.dart';

/// Début d'un quart fictif, en UTC.
final _debut = DateTime.utc(2026, 10, 6, 4);

/// Fin d'un quart qui dure [minutes] à partir de [_debut].
DateTime _finApres(int minutes) => _debut.add(Duration(minutes: minutes));

void main() {
  test('un quart de 480 minutes sans arrêt est disponible à 100 %', () {
    final resultat = calculerDisponibilite(
      debutQuart: _debut,
      finQuart: _finApres(480),
      arrets: const [],
    );

    expect(resultat.tempsRequis, const Duration(minutes: 480));
    expect(resultat.tempsDeMarche, const Duration(minutes: 480));
    expect(resultat.taux, 1.0);
  });

  test('une pause planifiée réduit le temps requis, une panne et un '
      'changement de série réduisent le temps de marche', () {
    final resultat = calculerDisponibilite(
      debutQuart: _debut,
      finQuart: _finApres(480),
      arrets: [
        _arret(depuis: 60, minutes: 30, planifie: true), // pause
        _arret(depuis: 120, minutes: 45, planifie: false), // panne
        _arret(
          depuis: 300,
          minutes: 15,
          planifie: false,
        ), // changement de série
      ],
    );

    expect(resultat.tempsRequis, const Duration(minutes: 450));
    expect(resultat.tempsDeMarche, const Duration(minutes: 390));
    expect(resultat.taux, closeTo(390 / 450, 1e-9)); // affiché 86,7 %
  });

  group('un arrêt est tronqué aux bornes du quart', () {
    test('une panne qui déborde après la fin ne compte que 30 minutes', () {
      // Panne de 450 à 510 minutes après le début, pour un quart de 480 minutes.
      final resultat = calculerDisponibilite(
        debutQuart: _debut,
        finQuart: _finApres(480),
        arrets: [_arret(depuis: 450, minutes: 60, planifie: false)],
      );

      expect(resultat.tempsRequis, const Duration(minutes: 480));
      expect(resultat.tempsDeMarche, const Duration(minutes: 450));
      expect(resultat.taux, closeTo(450 / 480, 1e-9)); // affiché 93,8 %
    });

    test(
      'une panne commencée avant le début ne compte qu’à partir du début',
      () {
        final resultat = calculerDisponibilite(
          debutQuart: _debut,
          finQuart: _finApres(480),
          arrets: [_arret(depuis: -20, minutes: 50, planifie: false)],
        );

        expect(resultat.tempsDeMarche, const Duration(minutes: 450));
      },
    );

    test('un arrêt entièrement hors du quart ne compte pas', () {
      final resultat = calculerDisponibilite(
        debutQuart: _debut,
        finQuart: _finApres(480),
        arrets: [
          _arret(depuis: -60, minutes: 30, planifie: true),
          _arret(depuis: 500, minutes: 30, planifie: false),
        ],
      );

      expect(resultat.tempsRequis, const Duration(minutes: 480));
      expect(resultat.tempsDeMarche, const Duration(minutes: 480));
    });
  });

  test('un quart entièrement en arrêt planifié est non calculable', () {
    final resultat = calculerDisponibilite(
      debutQuart: _debut,
      finQuart: _finApres(480),
      arrets: [_arret(depuis: 0, minutes: 480, planifie: true)],
    );

    expect(resultat.tempsRequis, Duration.zero);
    expect(resultat.taux, isNull);
  });

  test(
    'la nuit du changement d’heure dure 540 minutes, sans constante de 480',
    () {
      // Équipe de nuit du 24 au 25 octobre 2026, 21:00 à 05:00 heure de Paris :
      // 19:00 UTC (heure d'été) à 04:00 UTC (heure d'hiver).
      final resultat = calculerDisponibilite(
        debutQuart: DateTime.utc(2026, 10, 24, 19),
        finQuart: DateTime.utc(2026, 10, 25, 4),
        arrets: const [],
      );

      expect(resultat.tempsRequis, const Duration(minutes: 540));
    },
  );

  test('chaque arrêt qui touche le quart est listé avec sa durée retenue', () {
    final pause = _arret(depuis: 60, minutes: 30, planifie: true);
    final panne = _arret(
      depuis: 450,
      minutes: 60,
      planifie: false,
      motif: 'Panne',
    );
    final horsQuart = _arret(depuis: 500, minutes: 30, planifie: false);

    final resultat = calculerDisponibilite(
      debutQuart: _debut,
      finQuart: _finApres(480),
      arrets: [pause, panne, horsQuart],
    );

    expect(resultat.arretsRetenus, [
      (arret: pause, duree: const Duration(minutes: 30)),
      (arret: panne, duree: const Duration(minutes: 30)),
    ]);
  });
}

/// Un arrêt qui commence [depuis] minutes après [_debut] et dure [minutes].
Arret _arret({
  required int depuis,
  required int minutes,
  required bool planifie,
  String motif = 'Arrêt',
}) {
  final debut = _debut.add(Duration(minutes: depuis));
  return Arret(
    motif: motif,
    debut: debut,
    fin: debut.add(Duration(minutes: minutes)),
    planifie: planifie,
  );
}
