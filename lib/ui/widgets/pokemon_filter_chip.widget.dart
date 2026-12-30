import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/data/models/pokemon_type.model.dart';
import 'package:pokedex_app/ui/cubits/pokemon_filter.state.dart';
import 'package:pokedex_app/ui/utils/int.extension.dart';

class PokemonFilterChipWidget extends StatelessWidget {
  const PokemonFilterChipWidget({
    super.key,
    required this.filter,
    required this.onCleared,
  });

  final PokemonFilterState filter;
  final VoidCallback onCleared;

  @override
  Widget build(BuildContext context) => switch (filter) {
    NoFilter() => const SizedBox.shrink(),
    TypeFilter(:final PokemonType type) => Chip(
      label: Text('Type ${type.name}'),
      labelStyle: const TextStyle(color: Colors.white),
      backgroundColor: type.color,
      deleteIconColor: Colors.white,
      onDeleted: onCleared,
    ),
    GenerationFilter(:final int generation) => Chip(
      label: Text('Génération ${generation.toRoman()}'),
      onDeleted: onCleared,
    ),
  };
}
