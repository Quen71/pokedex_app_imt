import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/data/api/pokemon.service.dart';
import 'package:pokedex_app/data/models/pokemon.model.dart';
import 'package:pokedex_app/ui/cubits/cubit.state.dart';
import 'package:pokedex_app/ui/cubits/pokemons.state.dart';

class PokemonsCubit extends Cubit<PokemonsState> {
  PokemonsCubit() : super(const InitialState<PokemonsStateData>());

  Future<void> getAll() async {
    try {
      emit(const LoadingState<PokemonsStateData>());
      final List<Pokemon> pokemons = await PokemonService.getAll();
      emit(
        SuccessState<PokemonsStateData>(
          data: PokemonsStateData(
            pokemons: pokemons,
          ),
        ),
      );
    } on Exception catch (exception) {
      emit(FailureState<PokemonsStateData>(message: exception.toString()));
    }
  }

  Pokemon? findByPokedexId(int pokedexId) {
    final PokemonsState currentState = state;
    if (currentState is! SuccessState<PokemonsStateData>) return null;

    return currentState.data.pokemons.firstWhereOrNull(
      (Pokemon pokemon) => pokemon.pokedexId == pokedexId,
    );
  }

  void like(Pokemon pokemon) {
    final PokemonsState currentState = state;
    if (currentState is! SuccessState<PokemonsStateData>) return;

    final List<Pokemon> likedPokemons = <Pokemon>[
      ...currentState.data.likedPokemons,
    ];

    final int pokemonIndex = likedPokemons.indexWhere(
      (Pokemon currentPokemon) =>
          currentPokemon.pokedexId == pokemon.pokedexId,
    );

    if (pokemonIndex == -1) {
      likedPokemons.add(pokemon);
    } else {
      likedPokemons.removeAt(pokemonIndex);
    }

    emit(
      SuccessState<PokemonsStateData>(
        data: PokemonsStateData(
          pokemons: currentState.data.pokemons,
          likedPokemons: likedPokemons,
        ),
      ),
    );
  }
}
