import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/data/models/pokemon.model.dart';
import 'package:pokedex_app/data/models/pokemon_evolutions.model.dart';
import 'package:pokedex_app/data/models/pokemon_ref.model.dart';
import 'package:pokedex_app/ui/cubits/cubit.state.dart';
import 'package:pokedex_app/ui/cubits/pokemon_evolutions.cubit.dart';
import 'package:pokedex_app/ui/cubits/pokemon_evolutions.state.dart';
import 'package:pokedex_app/ui/cubits/pokemons.cubit.dart';
import 'package:pokedex_app/ui/pages/pokemon_details.page.dart';
import 'package:pokedex_app/ui/widgets/pokemon_evolution.widget.dart';

class PokemonEvolutionsWidget extends StatelessWidget {
  const PokemonEvolutionsWidget({super.key, required this.pokedexId});

  final int pokedexId;

  @override
  Widget build(BuildContext context) => BlocProvider<PokemonEvolutionsCubit>(
    // Le cubit est créé avec la page, puis fermé automatiquement avec elle
    create: (_) => PokemonEvolutionsCubit()..getEvolutions(pokedexId),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: BlocBuilder<PokemonEvolutionsCubit, PokemonEvolutionsState>(
        builder: (BuildContext context, PokemonEvolutionsState state) =>
            switch (state) {
              InitialState<PokemonEvolutions>() ||
              LoadingState<PokemonEvolutions>() => const Center(
                child: CircularProgressIndicator(),
              ),
              FailureState<PokemonEvolutions>() => _buildError(context),
              SuccessState<PokemonEvolutions>(:final PokemonEvolutions data) =>
                _buildEvolutions(context, data),
            },
      ),
    ),
  );

  Widget _buildError(BuildContext context) => Row(
    children: <Widget>[
      const Expanded(child: Text('Impossible de charger les évolutions')),
      TextButton(
        onPressed: () =>
            context.read<PokemonEvolutionsCubit>().getEvolutions(pokedexId),
        child: const Text('Réessayer'),
      ),
    ],
  );

  Widget _buildEvolutions(BuildContext context, PokemonEvolutions evolutions) {
    if (evolutions.isEmpty) return const Text('Aucune évolution');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: <Widget>[
        if (evolutions.previous.isNotEmpty) const Text('Évolue de'),
        for (final PokemonRef evolution in evolutions.previous)
          _buildEvolution(context, evolution),
        if (evolutions.next.isNotEmpty) const Text('Évolue en'),
        for (final PokemonRef evolution in evolutions.next)
          _buildEvolution(context, evolution),
      ],
    );
  }

  Widget _buildEvolution(BuildContext context, PokemonRef evolution) {
    // La liste déjà chargée fournit l'image et la page de détails
    final PokemonsCubit pokemonsCubit = context.read<PokemonsCubit>();
    final Pokemon? pokemon = pokemonsCubit.findByPokedexId(evolution.pokedexId);

    return PokemonEvolutionWidget(
      evolution: evolution,
      image: pokemon?.image,
      onTap: pokemon == null
          ? null
          : () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => BlocProvider<PokemonsCubit>.value(
                  value: pokemonsCubit,
                  child: PokemonDetailsPage(pokemon: pokemon),
                ),
              ),
            ),
    );
  }
}
