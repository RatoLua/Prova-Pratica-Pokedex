import 'Pokemon.dart';
import 'Pokedex.dart';

void main(){

  Pokemon pokemon1 =
    Pokemon(196,'Espeon', 'Psiquico',1,100,100,true);
  
  Pokemon pokemon2 =
    Pokemon(131,'Lapras', 'Agua/Gelo', 50, 100, 100, true);

  Pokemon pokemon3 =
    Pokemon(79,'Slowpoke','Agua/Psiquico', 70, 100, 100, true);

  Pokemon pokemon4 =
    Pokemon(25,'Pikachu','Eletrico', 30, 100, 100, true);

  Pokemon pokemon5 =
    Pokemon(150,'Mewtwo','Psiquico', 100, 100, 100, true);

    
  Pokedex pokedex = Pokedex();
    pokedex.adicionarPokemon(pokemon1);
    pokedex.adicionarPokemon(pokemon2);
    pokedex.adicionarPokemon(pokemon3);
    pokedex.adicionarPokemon(pokemon4);
    pokedex.adicionarPokemon(pokemon5);
    pokedex.adicionarPokemon(pokemon1); // teste de pokemon duplicado
    pokedex.listarTodos();
    pokedex.removerPokemonPorNumero(79);
    pokedex.listarTodos(); // checando se o pokemon foi removido
    pokedex.removerPokemonPorNumero(999); // teste de pokemon inexistente
    pokedex.buscarPorNumero(196);

}