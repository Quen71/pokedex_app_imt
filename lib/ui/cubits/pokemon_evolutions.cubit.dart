import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/data/api/pokemon.service.dart';
import 'package:pokedex_app/data/models/pokemon_evolutions.model.dart';
import 'package:pokedex_app/ui/cubits/cubit.state.dart';
import 'package:pokedex_app/ui/cubits/pokemon_evolutions.state.dart';

class PokemonEvolutionsCubit extends Cubit<PokemonEvolutionsState> {
  PokemonEvolutionsCubit() : super(const InitialState<PokemonEvolutions>());

  Future<void> getEvolutions(int pokedexId) async {
    try {
      emit(const LoadingState<PokemonEvolutions>());
      final PokemonEvolutions evolutions = await PokemonService.getEvolutions(
        pokedexId,
      );
      // La page a pu être fermée pendant l'appel à l'API
      if (isClosed) return;
      emit(SuccessState<PokemonEvolutions>(data: evolutions));
    } on Exception catch (exception) {
      if (isClosed) return;
      emit(FailureState<PokemonEvolutions>(message: exception.toString()));
    }
  }
}
