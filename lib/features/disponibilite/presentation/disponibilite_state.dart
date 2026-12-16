// États de l'écran de la disponibilité : ce que la page doit afficher à chaque instant.
import 'package:equatable/equatable.dart';

import '../domain/entities/disponibilite.dart';

sealed class DisponibiliteState extends Equatable {
  const DisponibiliteState();

  @override
  List<Object?> get props => [];
}

/// La disponibilité est en cours de calcul.
final class DisponibiliteChargement extends DisponibiliteState {
  const DisponibiliteChargement();
}

/// Le poste n'a encore aucun quart enregistré.
final class DisponibiliteAucunQuart extends DisponibiliteState {
  const DisponibiliteAucunQuart(this.poste);

  final String poste;

  @override
  List<Object?> get props => [poste];
}

/// La disponibilité du dernier quart du poste est prête à afficher.
final class DisponibilitePrete extends DisponibiliteState {
  const DisponibilitePrete({required this.poste, required this.disponibilite});

  final String poste;
  final Disponibilite disponibilite;

  @override
  List<Object?> get props => [poste, disponibilite];
}

/// Une erreur inattendue empêche d'afficher la disponibilité.
final class DisponibiliteErreur extends DisponibiliteState {
  const DisponibiliteErreur(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
