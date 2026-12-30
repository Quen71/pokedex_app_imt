import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/data/models/pokemon.model.dart';
import 'package:pokedex_app/data/models/pokemon_type.model.dart';
import 'package:pokedex_app/ui/cubits/cubit.state.dart';
import 'package:pokedex_app/ui/cubits/pokemon_filter.cubit.dart';
import 'package:pokedex_app/ui/cubits/pokemon_filter.state.dart';
import 'package:pokedex_app/ui/cubits/pokemons.cubit.dart';
import 'package:pokedex_app/ui/cubits/pokemons.state.dart';
import 'package:pokedex_app/ui/modals/pokemon_generations.drawer.dart';
import 'package:pokedex_app/ui/modals/pokemon_search.drawer.dart';
import 'package:pokedex_app/ui/modals/pokemon_types.drawer.dart';
import 'package:pokedex_app/ui/pages/pokemon_details.page.dart';
import 'package:pokedex_app/ui/utils/color.extension.dart';
import 'package:pokedex_app/ui/widgets/home_fab.widget.dart';
import 'package:pokedex_app/ui/widgets/home_header.widget.dart';
import 'package:pokedex_app/ui/widgets/pokemon_card.widget.dart';
import 'package:pokedex_app/ui/widgets/pokemon_filter_chip.widget.dart';
import 'package:shimmer/shimmer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PokemonsCubit _pokemonsCubit = PokemonsCubit();
  final PokemonFilterCubit _pokemonFilterCubit = PokemonFilterCubit();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadData());
    super.initState();
  }

  @override
  void dispose() {
    _pokemonFilterCubit.close();
    super.dispose();
  }

  void _loadData() => _pokemonsCubit.getAll();

  @override
  Widget build(BuildContext context) => BlocBuilder<PokemonsCubit, PokemonsState>(
    bloc: _pokemonsCubit,
    builder: (BuildContext context, PokemonsState state) {
      final List<Pokemon> pokemons = switch (state) {
        SuccessState<PokemonsStateData>(:final PokemonsStateData data) =>
          data.pokemons,
        InitialState<PokemonsStateData>() ||
        LoadingState<PokemonsStateData>() ||
        FailureState<PokemonsStateData>() => Pokemon.mocks(),
      };

      return Scaffold(
        floatingActionButton: state is LoadingState || state is FailureState
            ? null
            : HomeFabWidget(
                onAllTypesClicked: () => _allTypesDialog(context, pokemons: pokemons),
                onAllGenerationsClicked: () => _allGenerationsDialog(context, pokemons: pokemons),
                onSearchClicked: () => _searchDialog(context),
              ),
        body: SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: HomeHeaderWidget()),
              ),
              Expanded(
                child: BlocBuilder<PokemonFilterCubit, PokemonFilterState>(
                  bloc: _pokemonFilterCubit,
                  builder: (BuildContext context, PokemonFilterState filter) {
                    final List<Pokemon> filteredPokemons = filter.apply(pokemons);

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: PokemonFilterChipWidget(
                            filter: filter,
                            onCleared: _pokemonFilterCubit.clear,
                          ),
                        ),
                        Expanded(
                          child: GridView.builder(
                            // Une nouvelle clé replace la liste en haut à chaque filtre
                            key: ValueKey<PokemonFilterState>(filter),
                            padding:
                                const EdgeInsets.symmetric(vertical: 10, horizontal: 20) +
                                EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 10,
                              crossAxisSpacing: 10,
                              // Ce ratio influence la manière dont l'espace est réparti
                              // entre les dimensions horizontale et verticale.
                              // Exemple :
                              //  - Un ratio de 0.5, le widget [PokemonCardWidget] sera deux fois
                              // plus haut que large.
                              //  - Un ratio de 2, le widget [PokemonCardWidget] sera deux fois
                              // plus large que haut.
                              childAspectRatio: 1.4,
                            ),
                            itemCount: filteredPokemons.length,
                            itemBuilder: (BuildContext context, int index) {
                              final Pokemon pokemon = filteredPokemons.elementAt(index);
                              return state is LoadingState
                                  ? Shimmer.fromColors(
                                      enabled: state is LoadingState,
                                      baseColor: Colors.grey.lighten(0.2),
                                      highlightColor: Colors.grey.lighten(0.5),
                                      child: PokemonCardWidget(pokemon: pokemon),
                                    )
                                  : PokemonCardWidget(
                                      pokemon: pokemon,
                                      onTap: () => Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) => BlocProvider<PokemonsCubit>.value(
                                            value: _pokemonsCubit,
                                            child: PokemonDetailsPage(pokemon: pokemon),
                                          ),
                                        ),
                                      ),
                                    );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    },
  );

  void _allTypesDialog(BuildContext context, {required List<Pokemon> pokemons}) async {
    final Map<String, PokemonType> typesByName = <String, PokemonType>{};

    pokemons
        .expand((Pokemon pokemon) => pokemon.types)
        .forEach((PokemonType type) => typesByName.putIfAbsent(type.name, () => type));

    final PokemonType? type = await showModalBottomSheet<PokemonType>(
      isScrollControlled: true,
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.65),
      context: context,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 1,
        expand: false,
        builder: (_, ScrollController scrollController) =>
            PokemonTypesDrawer(types: typesByName.values.toList(), scrollController: scrollController),
      ),
    );

    if (type == null) return;

    _pokemonFilterCubit.filterByType(type);
  }

  void _allGenerationsDialog(BuildContext context, {required List<Pokemon> pokemons}) async {
    final int? generation = await showModalBottomSheet<int>(
      isScrollControlled: true,
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.65),
      context: context,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 1,
        expand: false,
        builder: (_, ScrollController scrollController) =>
            PokemonGenerationsDrawer(pokemons: pokemons, scrollController: scrollController),
      ),
    );

    if (generation == null) return;

    _pokemonFilterCubit.filterByGeneration(generation);
  }

  void _searchDialog(BuildContext context) async {
    final String? search = await showModalBottomSheet<String>(
      context: context,
      builder: (_) => const PokemonSearchDrawer(),
    );

    if (search == null) return;

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Vous avez choisi tapé la recherche '
            'suivante : $search...',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.lightGreen,
        ),
      );
  }
}
