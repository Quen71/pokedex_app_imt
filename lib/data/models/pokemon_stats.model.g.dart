// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_stats.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonStats _$PokemonStatsFromJson(Map<String, dynamic> json) => PokemonStats(
      hp: (json['hp'] as num).toInt(),
      attack: (json['atk'] as num).toInt(),
      defense: (json['def'] as num).toInt(),
      specialAttack: (json['spe_atk'] as num).toInt(),
      specialDefense: (json['spe_def'] as num).toInt(),
      speed: (json['vit'] as num).toInt(),
    );
