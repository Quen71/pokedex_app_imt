import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/data/models/pokemon_ref.model.dart';
import 'package:pokedex_app/ui/widgets/pokemon_id.widget.dart';

class PokemonEvolutionWidget extends StatelessWidget {
  const PokemonEvolutionWidget({
    super.key,
    required this.evolution,
    this.image,
    this.onTap,
  });

  final PokemonRef evolution;
  final String? image;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final String? image = this.image;
    final String? condition = evolution.condition;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Row(
        spacing: 15,
        children: <Widget>[
          SizedBox.square(
            dimension: 60,
            child: image == null ? null : Image.network(image),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  evolution.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                if (condition != null)
                  Text(
                    condition,
                    style: const TextStyle(color: Colors.grey),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
              ],
            ),
          ),
          PokemonIdWidget(id: evolution.pokedexId),
          if (onTap != null) const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}
