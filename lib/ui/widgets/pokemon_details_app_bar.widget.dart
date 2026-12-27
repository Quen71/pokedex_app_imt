import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/data/models/pokemon.model.dart';

class PokemonDetailsAppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const PokemonDetailsAppBarWidget({super.key, required this.pokemon});

  final Pokemon pokemon;

  @override
  Size get preferredSize => const Size.fromHeight(250);

  @override
  Widget build(BuildContext context) => Container(
        height: preferredSize.height,
        decoration: BoxDecoration(
          color: pokemon.types.first.lightenColor,
        ),
        child: SafeArea(
          bottom: false,
          child: Stack(
            children: <Widget>[
              // Image du Pokémon (en arrière-plan)
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(50),
                  child: Image.network(
                    pokemon.image,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              // Barre d'actions (en haut)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      // Bouton retour
                      SizedBox(
                        width: 50,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          style: ElevatedButton.styleFrom(
                            shape: const CircleBorder(),
                            backgroundColor: Colors.black.withValues(alpha: 0.25),
                            padding: EdgeInsets.zero,
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),

                      // Bouton favori
                      IconButton(
                        onPressed: () {
                          // TODO: implement
                        },
                        icon: const Icon(
                          Icons.favorite_border,
                        ),
                        iconSize: 33,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),

              // Décoration arrondie (en bas)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(50),
                    ),
                    color: Theme.of(context).scaffoldBackgroundColor,
                  ),
                  child: const SizedBox(width: double.maxFinite, height: 30),
                ),
              ),
            ],
          ),
        ),
      );
}
