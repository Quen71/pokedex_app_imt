import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:pokedex_app/data/models/pokemon.model.dart';
import 'package:pokedex_app/data/models/pokemon_evolutions.model.dart';

abstract class PokemonService {
  static const String _baseUrl = 'https://tyradex.app/api/v1';

  static Future<List<Pokemon>> getAll() async {
    final http.Response response = await http.get(Uri.parse('$_baseUrl/pokemon'));

    if (response.statusCode != 200) {
      throw Exception('Pokemon list not available');
    }

    try {
      final List<dynamic> list = json.decode(response.body);
      return list
          // L'API renvoie une entrée n°0, sans types ni statistiques
          .where((dynamic model) => model['pokedex_id'] != 0)
          .map((dynamic model) => Pokemon.fromJson(model))
          .toList();
    } catch (e) {
      throw Exception('Pokemon list not available');
    }
  }

  // Les évolutions sont lues dans la fiche détaillée du Pokémon
  static Future<PokemonEvolutions> getEvolutions(int pokedexId) async {
    final http.Response response = await http.get(
      Uri.parse('$_baseUrl/pokemon/$pokedexId'),
    );

    if (response.statusCode != 200) {
      throw Exception('Pokemon evolutions not available');
    }

    try {
      final Map<String, dynamic> pokemon = json.decode(response.body);
      final Map<String, dynamic>? evolution = pokemon['evolution'];
      if (evolution == null) return const PokemonEvolutions();
      return PokemonEvolutions.fromJson(evolution);
    } catch (e) {
      throw Exception('Pokemon evolutions not available');
    }
  }
}
