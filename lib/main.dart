import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/ui/pages/home.page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Pokedex App',
        theme: ThemeData(
          fontFamily: 'Roboto',
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
          ),
        ),
        //home: PokemonDetailsPage(pokemon: Pokemon.mock()),
        home: const HomePage(),
      );
}
