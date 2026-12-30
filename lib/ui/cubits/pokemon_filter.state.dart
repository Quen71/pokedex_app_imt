import 'package:pokedex_app/data/models/pokemon.model.dart';
import 'package:pokedex_app/data/models/pokemon_type.model.dart';

sealed class PokemonFilterState {
  const PokemonFilterState();

  // Le switch est exhaustif : ajouter un filtre sans le gérer ici
  // provoque une erreur de compilation
  List<Pokemon> apply(List<Pokemon> pokemons) => switch (this) {
    NoFilter() => pokemons,
    TypeFilter(:final PokemonType type) =>
      pokemons
          .where((Pokemon pokemon) => pokemon.types.contains(type))
          .toList(),
    GenerationFilter(:final int generation) =>
      pokemons
          .where((Pokemon pokemon) => pokemon.generation == generation)
          .toList(),
  };
}

final class NoFilter extends PokemonFilterState {
  const NoFilter();
}

final class TypeFilter extends PokemonFilterState {
  const TypeFilter({required this.type});

  final PokemonType type;
}

final class GenerationFilter extends PokemonFilterState {
  const GenerationFilter({required this.generation});

  final int generation;
}
