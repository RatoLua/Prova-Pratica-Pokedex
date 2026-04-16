import 'Pokemon.dart';

void main(){
  Pokemon pokemon1 =
    Pokemon(196,'Espeon', 'Psiquico',1,100,100,true);
      pokemon1.proximaEvolucao = 'Espeon so que melhor';
      pokemon1.nivelEvolucao = 20;
  
  Pokemon pokemon2 =
    Pokemon(131,'Lapras', 'Agua/Gelo', 1, 100, 100, false);

  Pokemon pokemon3 =
    Pokemon(79,'Slowpoke','Agua/Psiquico', 2, 100, 100, true);
      pokemon3.proximaEvolucao = 'Jose';
      pokemon3.nivelEvolucao = 10;

  pokemon1.exibirFicha();
  pokemon2.exibirFicha();
  pokemon3.exibirFicha();
}