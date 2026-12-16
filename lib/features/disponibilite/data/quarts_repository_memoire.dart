// Rangement provisoire des quarts et des arrêts, en mémoire : les données disparaissent
// à la fermeture de l'application. Il sera remplacé par une implémentation drift.
import '../domain/entities/arret.dart';
import '../domain/entities/quart.dart';
import '../domain/repositories/quarts_repository.dart';

class QuartsRepositoryMemoire implements QuartsRepository {
  final _quarts = <Quart>[];
  final _arrets = <({String poste, Arret arret})>[];

  @override
  Future<void> enregistrerQuart(Quart quart) async => _quarts.add(quart);

  @override
  Future<void> enregistrerArret({
    required String poste,
    required Arret arret,
  }) async => _arrets.add((poste: poste, arret: arret));

  @override
  Future<Quart?> dernierQuart(String poste) async =>
      _quarts.where((q) => q.poste == poste).lastOrNull;

  @override
  Future<List<Arret>> arrets(String poste) async => [
    for (final a in _arrets)
      if (a.poste == poste) a.arret,
  ];
}
