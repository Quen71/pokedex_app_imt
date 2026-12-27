import 'dart:math';

import 'package:json_annotation/json_annotation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/ui/utils/color.extension.dart';

part 'pokemon_type.model.g.dart';

@JsonSerializable(createToJson: false)
class PokemonType {
  const PokemonType({required this.name, required this.image});

  factory PokemonType.fromJson(Map<String, dynamic> json) => _$PokemonTypeFromJson(json);

  final String name;
  final String image;

  static PokemonType mock() {
    final List<String> types = <String>['Eau', 'Feu', 'Glace', 'Plante', 'Roche', 'Spectre'];
    final String name = types.elementAt(Random().nextInt(types.length));
    return PokemonType(
      name: name,
      image:
          'https://static.wikia.nocookie.net/pokemongo'
          '/images/0/05/Poison.png',
    );
  }

  Color get color => switch (name) {
    'Normal' => const Color(0xFFA7A877),
    'Feu' => const Color(0xFFFB6C6C),
    'Eau' => const Color(0xFF77BDFE),
    'Plante' => const Color(0xFF48D0B0),
    'Électrik' => const Color(0xFFFFCE4B),
    'Glace' => const Color(0xFF99D7D8),
    'Combat' => const Color(0xFFC03128),
    'Poison' => const Color(0xFF9F419F),
    'Sol' => const Color(0xFFE1C068),
    'Vol' => const Color(0xFFA890F0),
    'Psy' => const Color(0xFFF95887),
    'Insecte' => const Color(0xFFA8B91F),
    'Roche' => const Color(0xFFB8A038),
    'Spectre' => const Color(0xFF705998),
    'Ténèbres' => const Color(0xFF6F5848),
    'Dragon' => const Color(0xFF7138F8),
    'Acier' => const Color(0xFFB8B8D0),
    'Fée' => const Color(0xFFA890F0),
    _ => Colors.grey,
  };

  Color get lightenColor => color.lighten();

  @override
  bool operator ==(Object other) {
    if (other is! PokemonType) return false;

    return other.name == name;
  }

  @override
  int get hashCode => name.hashCode;
}
