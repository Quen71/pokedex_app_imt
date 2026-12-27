import 'package:json_annotation/json_annotation.dart';
import 'package:pokedex_app/data/models/pokemon_ref.model.dart';

part 'pokemon_evolutions.model.g.dart';

@JsonSerializable(createToJson: false)
class PokemonEvolutions {
  // L'API renvoie null, et non une liste vide, quand il n'y a pas d'évolution
  const PokemonEvolutions({
    this.previous = const <PokemonRef>[],
    this.next = const <PokemonRef>[],
  });

  factory PokemonEvolutions.fromJson(Map<String, dynamic> json) =>
      _$PokemonEvolutionsFromJson(json);

  @JsonKey(name: 'pre')
  final List<PokemonRef> previous;

  final List<PokemonRef> next;

  bool get isEmpty => previous.isEmpty && next.isEmpty;
}
