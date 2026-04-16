import 'Pokemon.dart';
import 'Pokedex.dart';

void main(){

  Pokemon pokemon1 =
    Pokemon(196,'Espeon', 'Psiquico',1,100,100,true);
     pokemon1.proximaEvolucao = 'Espeon so que melhor';
      pokemon1.nivelEvolucao = 20;
  Pokemon pokemon2 =
    Pokemon(131,'Lapras', 'Agua/Gelo', 50, 100, 100, false);

  Pokemon pokemon3 =
    Pokemon(79,'Slowpoke','Agua/Psiquico', 70, 100, 100, true);
      pokemon3.proximaEvolucao = 'Jose';
       pokemon3.nivelEvolucao = 10;
  Pokemon pokemon4 =
    Pokemon(25,'Pikachu','Eletrico', 30, 100, 100, true);

  Pokemon pokemon5 =
    Pokemon(150,'Mewtwo','Psiquico', 100, 100, 100, true);

  Pokemon pokemon6 =
    Pokemon(77,'Ponyta','Fogo', 100, 100, 100, true);

   Pokedex pokedex = Pokedex();
    pokedex.adicionarPokemon(pokemon1);
    pokedex.adicionarPokemon(pokemon2);
    pokedex.adicionarPokemon(pokemon3);
    pokedex.adicionarPokemon(pokemon4);
    pokedex.adicionarPokemon(pokemon5);
    pokedex.adicionarPokemon(pokemon6);

 // criar um objeto de cada subclasse de Pokemon
  PokemonFogo charmander = PokemonFogo(4, 'Charmander', 15, 100, 100, true);
  PokemonAgua squirtle = PokemonAgua(7, 'Squirtle', 20, 100, 100, true);
  PokemonEletrico Magnemite = PokemonEletrico(81, 'Magnemite', 30, 100, 100, true);

  pokedex.adicionarPokemon(charmander);
  pokedex.adicionarPokemon(squirtle);
  pokedex.adicionarPokemon(Magnemite); 
  pokedex.listarTodos();
}