// Contrat d'accès aux quarts et aux arrêts : le domaine dit ce dont il a besoin,
// la couche data dit comment (en mémoire pour l'instant, base drift ensuite).
import '../entities/arret.dart';
import '../entities/quart.dart';

abstract interface class QuartsRepository {
  /// Enregistre un quart.
  Future<void> enregistrerQuart(Quart quart);

  /// Enregistre un arrêt du [poste].
  Future<void> enregistrerArret({required String poste, required Arret arret});

  /// Renvoie le dernier quart enregistré pour le [poste], ou null s'il n'y en a aucun.
  Future<Quart?> dernierQuart(String poste);

  /// Renvoie les arrêts enregistrés pour le [poste].
  Future<List<Arret>> arrets(String poste);
}
