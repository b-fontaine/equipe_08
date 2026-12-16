// Cas d'usage : consulter la disponibilité du dernier quart d'un poste (story 4).
import '../entities/disponibilite.dart';
import '../regles/calculer_disponibilite.dart';
import '../repositories/quarts_repository.dart';

class ConsulterDisponibilite {
  ConsulterDisponibilite(this._repository);

  final QuartsRepository _repository;

  /// Disponibilité du dernier quart du [poste], ou null si le poste n'a aucun quart.
  Future<Disponibilite?> call(String poste) async {
    final quart = await _repository.dernierQuart(poste);
    if (quart == null) return null;
    return calculerDisponibilite(
      debutQuart: quart.debut,
      finQuart: quart.fin,
      arrets: await _repository.arrets(poste),
    );
  }
}
