// Cubit de l'écran de la disponibilité : reçoit la demande de consultation et produit les états.
import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/usecases/consulter_disponibilite.dart';
import 'disponibilite_state.dart';

class DisponibiliteCubit extends Cubit<DisponibiliteState> {
  DisponibiliteCubit({required this._consulterDisponibilite})
    : super(const DisponibiliteChargement());

  final ConsulterDisponibilite _consulterDisponibilite;

  Future<void> consulter(String poste) async {
    emit(const DisponibiliteChargement());
    try {
      final disponibilite = await _consulterDisponibilite(poste);
      emit(
        disponibilite == null
            ? DisponibiliteAucunQuart(poste)
            : DisponibilitePrete(poste: poste, disponibilite: disponibilite),
      );
    } on Exception catch (e) {
      emit(DisponibiliteErreur('Calcul de la disponibilité impossible : $e'));
    }
  }
}
