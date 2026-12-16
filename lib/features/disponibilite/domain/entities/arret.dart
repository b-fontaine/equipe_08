// Entité métier : un arrêt d'un poste, borné par deux instants en UTC.
import 'package:equatable/equatable.dart';

class Arret extends Equatable {
  const Arret({required this.debut, required this.fin, required this.planifie});

  /// Début de l'arrêt, en UTC.
  final DateTime debut;

  /// Fin de l'arrêt, en UTC.
  final DateTime fin;

  /// Vrai pour un arrêt prévu (pause, préchauffage, maintenance préventive) :
  /// il réduit le temps requis. Faux pour un arrêt subi : il réduit le temps de marche.
  final bool planifie;

  @override
  List<Object?> get props => [debut, fin, planifie];
}
