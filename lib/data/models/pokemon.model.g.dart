// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Pokemon _$PokemonFromJson(Map<String, dynamic> json) => Pokemon(
      pokedexId: (json['pokedex_id'] as num).toInt(),
      name: Pokemon._readName(json, 'name') as String,
      image: Pokemon._readImage(json, 'image') as String,
      stats: PokemonStats.fromJson(json['stats'] as Map<String, dynamic>),
      types: (json['types'] as List<dynamic>)
          .map((e) => PokemonType.fromJson(e as Map<String, dynamic>))
          .toList(),
      generation: (json['generation'] as num).toInt(),
      evolutions: (Pokemon._readEvolutions(json, 'evolutions') as List<dynamic>)
          .map((e) => PokemonRef.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
