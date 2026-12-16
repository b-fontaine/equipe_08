// Écran de la disponibilité : temps requis, temps de marche, disponibilité et arrêts retenus.
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'disponibilite_cubit.dart';
import 'disponibilite_state.dart';
import 'format_disponibilite.dart';

class DisponibilitePage extends StatelessWidget {
  const DisponibilitePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Disponibilité')),
      body: BlocBuilder<DisponibiliteCubit, DisponibiliteState>(
        builder: (context, state) => switch (state) {
          DisponibiliteChargement() => const Center(
            child: CircularProgressIndicator(),
          ),
          DisponibiliteErreur(:final message) => Center(child: Text(message)),
          DisponibiliteAucunQuart(:final poste) => Center(
            child: Text('Aucun quart enregistré pour $poste.'),
          ),
          DisponibilitePrete() => _Contenu(state),
        },
      ),
    );
  }
}

class _Contenu extends StatelessWidget {
  const _Contenu(this.state);

  final DisponibilitePrete state;

  @override
  Widget build(BuildContext context) {
    final disponibilite = state.disponibilite;
    final theme = Theme.of(context).textTheme;
    return Padding(
      padding: const .all(16),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(state.poste, style: theme.titleMedium),
          const SizedBox(height: 8),
          Text(
            'Disponibilité : ${formaterTaux(disponibilite.taux)}',
            style: theme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text('Temps requis : ${formaterMinutes(disponibilite.tempsRequis)}'),
          Text(
            'Temps de marche : ${formaterMinutes(disponibilite.tempsDeMarche)}',
          ),
          const SizedBox(height: 16),
          Text('Arrêts retenus', style: theme.titleMedium),
          if (disponibilite.arretsRetenus.isEmpty)
            const Text('Aucun arrêt sur ce quart.')
          else
            for (final retenu in disponibilite.arretsRetenus)
              Text('${retenu.arret.motif} : ${formaterMinutes(retenu.duree)}'),
        ],
      ),
    );
  }
}
