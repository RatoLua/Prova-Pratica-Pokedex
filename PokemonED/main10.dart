import 'Pokemon.dart';
import 'Pokedex.dart';

void main(){

  Pokemon pokemon1 =
    Pokemon(196,'Espeon', 'Psiquico',1,100,100,true,);
     pokemon1.proximaEvolucao = 'Espeon so que melhor';
     pokemon1.favorito = true;
     
  Pokemon pokemon2 =
    Pokemon(131,'Lapras', 'Agua/Gelo', 50, 25, 100, false); 

  Pokemon pokemon3 =
    Pokemon(79,'Slowpoke','Agua/Psiquico', 70, 15, 100, true); 
     pokemon3.favorito = true;
     
  Pokemon pokemon4 =
    Pokemon(25,'Pikachu','Eletrico', 30, 100, 100, false);
     pokemon4.favorito = true;

  Pokemon pokemon5 =
    Pokemon(150,'Mewtwo','Psiquico', 100, 100, 100, true);
     pokemon5.favorito = true;

  Pokemon pokemon6 =
    Pokemon(77,'Ponyta','Fogo', 100, 45, 100, true); 

  Pokedex pokedex = Pokedex();  
    PokemonFogo charmander = PokemonFogo(4, 'Charmander', 15, 50, 100, true); 
    PokemonAgua squirtle = PokemonAgua(7, 'Squirtle', 20, 60, 100, true);
    PokemonEletrico Magnemite = PokemonEletrico(81, 'Magnemite', 30, 40, 100, true); 

    pokedex.adicionarPokemon(pokemon1);
    pokedex.adicionarPokemon(pokemon2);
    pokedex.adicionarPokemon(pokemon3);
    pokedex.adicionarPokemon(pokemon4);
    pokedex.adicionarPokemon(pokemon5);
    pokedex.adicionarPokemon(pokemon6);
    pokedex.adicionarPokemon(charmander);
    pokedex.adicionarPokemon(squirtle);
    pokedex.adicionarPokemon(Magnemite);


 
    print('Pokemons com HP abaixo de 30:');
    var hpBaixo = pokedex.pokemons.where((p) => p.hpAtual < 30).toList();
      for (var p in hpBaixo) {
        print('${p.numero} - ${p.nome} (HP: ${p.hpAtual})');
    }


    print('Pokemons em ordem alfabetica:');
    var porNome = List.from(pokedex.pokemons)..sort((a, b) => a.nome.compareTo(b.nome));
      for (var p in porNome) {
        print('${p.numero} - ${p.nome}');
    }

    print('Pokemons em ordem decrescente de nível:');
    var porNivel = List.from(pokedex.pokemons)..sort((a, b) => b.nivel.compareTo(a.nivel));
      for (var p in porNivel) {
        print('${p.numero} - ${p.nome} (Nível: ${p.nivel})');
    }


    print('Pokemons favoritados:');
    var favoritos = pokedex.pokemons.where((p) => p.favorito).toList();
    if (favoritos.isEmpty) {
      print('Nenhum pokémon favoritado');
    } else {
        for (var p in favoritos) {
         print('${p.numero} - ${p.nome}');
      }
    }
}