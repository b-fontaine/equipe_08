// Entité métier : la disponibilité d'un poste pour un quart, avec ses temps.
import 'package:equatable/equatable.dart';

class Disponibilite extends Equatable {
  const Disponibilite({
    required this.tempsRequis,
    required this.tempsDeMarche,
    required this.taux,
  });

  /// Temps d'ouverture du quart, moins les arrêts planifiés.
  final Duration tempsRequis;

  /// Temps requis, moins les arrêts non planifiés.
  final Duration tempsDeMarche;

  /// Temps de marche divisé par temps requis, entre 0 et 1 ;
  /// nul (« non calculable ») quand le temps requis vaut zéro.
  final double? taux;

  @override
  List<Object?> get props => [tempsRequis, tempsDeMarche, taux];
}
