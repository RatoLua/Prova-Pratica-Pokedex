import 'Pokemon.dart';

void main(){
  Pokemon pokemon1 =
    Pokemon(196,'Espeon', 'Psiquico',1,100,100,true);
      pokemon1.receberDano(20);
      pokemon1.curar(5);
      pokemon1.subirNivel(10);
  
  Pokemon pokemon2 =
    Pokemon(131,'Lapras', 'Agua/Gelo', 50, 100, 100, true);
      pokemon2.receberDano(10);
      pokemon1.curar(5);

  Pokemon pokemon3 =
    Pokemon(79,'Slowpoke','Agua/Psiquico', 70, 100, 100, true);
      pokemon3.receberDano(3);

pokemon1.exibirFicha();
pokemon2.exibirFicha();
pokemon3.exibirFicha();
}