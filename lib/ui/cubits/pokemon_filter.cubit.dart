import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/data/models/pokemon_type.model.dart';
import 'package:pokedex_app/ui/cubits/pokemon_filter.state.dart';

class PokemonFilterCubit extends Cubit<PokemonFilterState> {
  PokemonFilterCubit() : super(const NoFilter());

  void filterByType(PokemonType type) => emit(TypeFilter(type: type));

  void filterByGeneration(int generation) =>
      emit(GenerationFilter(generation: generation));

  void clear() => emit(const NoFilter());
}
