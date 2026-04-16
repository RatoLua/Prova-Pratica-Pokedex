import 'Pokemon.dart';
import 'Pokedex.dart';

void main(){

  Pokemon pokemon1 =
    Pokemon(196,'Espeon', 'Psiquico',1,100,100,true,);

  Pokemon pokemon2 =
    Pokemon(131,'Lapras', 'Agua' + 'Gelo', 50, 25, 100, false); 

  Pokemon pokemon3 =
    Pokemon(79,'Slowpoke','Agua' + 'Psiquico', 70, 15, 100, true); 
     
  Pokemon pokemon4 =
    Pokemon(25,'Pikachu','Eletrico', 30, 100, 100, false);

  Pokemon pokemon5 =
    Pokemon(150,'Mewtwo','Psiquico', 100, 100, 100, true);

  Pokemon pokemon6 =
    Pokemon(77,'Ponyta','Fogo', 100, 45, 100, false); 

  Pokedex pokedex = Pokedex();  
    PokemonFogo charmander = PokemonFogo(4, 'Charmander', 15, 50, 100, true); 
    PokemonAgua squirtle = PokemonAgua(7, 'Squirtle', 20, 60, 100, true);
    PokemonEletrico Magnemite = PokemonEletrico(81, 'Magnemite', 30, 40, 100, true); 
  
  RegistravelNaPokedex registravel = RegistravelNaPokedex(); 
   registravel.Favoritar(pokemon1); 
  
  
    pokedex.adicionarPokemon(pokemon1);
    pokedex.adicionarPokemon(pokemon2);
    pokedex.adicionarPokemon(pokemon3);
    pokedex.adicionarPokemon(pokemon4);
    pokedex.adicionarPokemon(pokemon5);
    pokedex.adicionarPokemon(pokemon6);
    pokedex.adicionarPokemon(charmander);
    pokedex.adicionarPokemon(squirtle);
    pokedex.adicionarPokemon(Magnemite);

   pokedex.totalPokemons();
   pokedex.quantidadePorTipo();
   pokedex.PokemonsFavoritos();
   pokedex.NivelDecrescente();
   pokedex.mediaDeNivel();
   pokedex.percentualCapturados();
   
   
  
}