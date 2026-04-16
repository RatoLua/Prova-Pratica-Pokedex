import 'Pokemon.dart';

void main(){
  Pokemon pokemon1 =
    Pokemon(196,'Espeon', 'Psiquico',1,100,100,true);
      pokemon1.exibirFicha();
  
  Pokemon pokemon2 =
    Pokemon(131,'Lapras', 'Agua/Gelo', 50, 100, 100, true);
      pokemon2.exibirFicha();

  Pokemon pokemon3 =
    Pokemon(79,'Slowpoke','Agua/Psiquico', 70, 100, 100, true);
      pokemon3.exibirFicha();
}