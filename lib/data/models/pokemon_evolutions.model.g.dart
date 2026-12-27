// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_evolutions.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonEvolutions _$PokemonEvolutionsFromJson(
  Map<String, dynamic> json,
) => PokemonEvolutions(
  previous:
      (json['pre'] as List<dynamic>?)
          ?.map((e) => PokemonRef.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  next:
      (json['next'] as List<dynamic>?)
          ?.map((e) => PokemonRef.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);
