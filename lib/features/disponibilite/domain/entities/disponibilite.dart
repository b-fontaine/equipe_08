// Entité métier : la disponibilité d'un poste pour un quart, avec ses temps.
import 'package:equatable/equatable.dart';

import 'arret.dart';

/// Un arrêt et la part de sa durée comprise dans le quart.
typedef ArretRetenu = ({Arret arret, Duration duree});

class Disponibilite extends Equatable {
  const Disponibilite({
    required this.tempsRequis,
    required this.tempsDeMarche,
    required this.taux,
    this.arretsRetenus = const [],
  });

  /// Temps d'ouverture du quart, moins les arrêts planifiés.
  final Duration tempsRequis;

  /// Temps requis, moins les arrêts non planifiés.
  final Duration tempsDeMarche;

  /// Temps de marche divisé par temps requis, entre 0 et 1 ;
  /// nul (« non calculable ») quand le temps requis vaut zéro.
  final double? taux;

  /// Les arrêts qui touchent le quart, avec leur durée tronquée aux bornes du quart.
  final List<ArretRetenu> arretsRetenus;

  @override
  List<Object?> get props => [tempsRequis, tempsDeMarche, taux, arretsRetenus];
}
