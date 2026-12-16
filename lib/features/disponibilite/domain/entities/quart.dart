// Entité métier : un quart de production sur un poste, borné par deux instants en UTC.
import 'package:equatable/equatable.dart';

class Quart extends Equatable {
  const Quart({required this.poste, required this.debut, required this.fin});

  /// Nom du poste (une presse, ex. : « presse 1 »).
  final String poste;

  /// Début du quart, en UTC.
  final DateTime debut;

  /// Fin du quart, en UTC.
  final DateTime fin;

  @override
  List<Object?> get props => [poste, debut, fin];
}
