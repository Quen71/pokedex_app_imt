import 'package:json_annotation/json_annotation.dart';

part 'pokemon_ref.model.g.dart';

@JsonSerializable(createToJson: false)
class PokemonRef {
  const PokemonRef({
    required this.name,
    required this.pokedexId,
    this.condition,
  });

  factory PokemonRef.fromJson(Map<String, dynamic> json) => _$PokemonRefFromJson(json);

  final String name;

  @JsonKey(name: 'pokedex_id')
  final int pokedexId;

  // Condition d'évolution, exemple : "Niveau 16"
  final String? condition;

  static PokemonRef mock([int index = 1]) => PokemonRef(
        name: 'Pokémon $index',
        pokedexId: index,
        condition: 'Niveau 16',
      );
}
