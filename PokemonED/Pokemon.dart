// sempre bote um return depois dos if! SENAO NAO RODA.

class Pokemon {
  int _numero = 0;
  String _nome = '';
  String _tipo = '';
  int _nivel= 0;
  int _hpAtual= 0;
  int _hpMaximo= 0;
  bool _capturado= false;
  int energia = 50;

  String? proximaEvolucao;
  int nivelEvolucao = 0;

  bool visto = false;
  bool favorito = false;

  int get numero => _numero;
  String get nome => _nome;
  String get tipo => _tipo;
  int get nivel => _nivel;
  int get hpAtual => _hpAtual;
  int get hpMaximo => _hpMaximo;
  bool get capturado => _capturado;

  @override
  String toString() => nome;

  Pokemon(int numero, String nome, String tipo, int nivel, int hpAtual, int hpMaximo, bool capturado){
    _numero = numero;
    _nome = nome;
    _tipo = tipo;
    _nivel = nivel;
    _hpAtual = hpAtual; 
    _hpMaximo = hpMaximo;
    _capturado = capturado;
  }
void exibirFicha(){
  print('^^^^^^^^^^^^^^^^^^^^');
  print('Numero... $_numero');
  print('nome... $_nome');
  print('tipo... $_tipo'); // categoria seria tipo????
  print('nivel... $_nivel');
  print('hp Atual $_hpAtual');
  print('hp Maximo... $_hpMaximo');
  print('capturado... $_capturado');
  print('energia... $energia');

print('^^^^^^^^^^^^^^^^^^^^');

  if(proximaEvolucao != null){
    print('Proxima evolução: $proximaEvolucao');
    return;
  }
}

void subirNivel(int quantidade){
  _nivel = _nivel + quantidade;

  if (quantidade + _nivel >=100) {
    print('$_nome esta no nivel maximo');
    _nivel = 100;
    return;
  }

  else {
    print('$_nome subiu de nivel! nivel:$_nivel');
    return;
  }
}

void receberDano(int dano){
  if(dano <= 0){
    print('quis danos são esses');
    return;
  }

  if(dano >= _hpAtual){
    _hpAtual = 0;
    print('$_nome sofreu $dano de dano e morreu </3');
    return;
  }

  _hpAtual = _hpAtual - dano;
  print('$_nome sofreu $dano de dano! HP agora: $_hpAtual');
}

  void curar(int valor){

    if(valor >= _hpMaximo){
      _hpAtual = _hpMaximo;
      print('$_nome foi totalmente curado!');
      return;
    }

    _hpAtual = _hpAtual + valor;
    
    if(valor <= 0){
      print('assim n da ne patrao');
      return;
    }

    else {
      print('$_nome foi curado: +$valor!');
      _hpAtual = _hpAtual + valor;
      return;
    }
    
  }

  void evoluir(){
      if(_nivel >= nivelEvolucao && proximaEvolucao != null){
        
        print('$_nome evoluiu para $proximaEvolucao!');
        _nome = proximaEvolucao!;
        proximaEvolucao = null;
        nivelEvolucao = 1;
        _hpMaximo = _hpMaximo + 20;
        _hpAtual = _hpMaximo;

        return;
      }

      else{

        print('Esse Pokemon não pode evoluir');
        return;
      
      }
  }

  int calcularAtaqueBase(){
    int ataqueBase = _nivel * 5;

    if(_tipo.toLowerCase() == 'fogo'){
      ataqueBase = _nivel * 3;
      return ataqueBase;
    }

    if(_tipo.toLowerCase() == 'agua'){
      ataqueBase = _nivel *2 + 10;
      return ataqueBase;
    }

    if(_tipo.toLowerCase() == 'eletrico'){
      ataqueBase = _nivel * 2 + 15;
      return ataqueBase;
    }

    return ataqueBase;
  }

}
class PokemonFogo extends Pokemon {
    PokemonFogo(int numero, String nome, int nivel, int hpAtual, int hpMaximo, bool capturado)
    : super(numero, nome, 'Fogo', nivel, hpAtual, hpMaximo, capturado);
  }

class PokemonAgua extends Pokemon {
    PokemonAgua(int numero, String nome, int nivel, int hpAtual, int hpMaximo, bool capturado)
    : super(numero, nome, 'Agua', nivel, hpAtual, hpMaximo, capturado);
  }

class PokemonEletrico extends Pokemon {
    PokemonEletrico(int numero, String nome, int nivel, int hpAtual, int hpMaximo, bool capturado)
    : super(numero, nome, 'Eletrico', nivel, hpAtual, hpMaximo, capturado);
  }

abstract class Habilidade {
  String nome;
  int custoEnergia = 30;

  Habilidade(this.nome, this.custoEnergia);

  void usar(Pokemon usuario, Pokemon alvo);
}

  // me pergunto se seria errado fazer a classe HabilidadeAtaque...
void gastarEnergia(Pokemon usuario, int custoEnergia){
  if(usuario.energia >= custoEnergia){
    usuario.energia = usuario.energia - custoEnergia;
    print('${usuario.nome} gastou $custoEnergia de energia! Energia restante: ${usuario.energia}');
    return;
  }
  else{
    print('${usuario.nome} não tem energia suficiente para usar essa habilidade!');
    return;
  }
}


class HabilidadeAtaque extends Habilidade {
  HabilidadeAtaque(String nome, int custoEnergia) : super(nome, custoEnergia);

  @override
  void usar(Pokemon usuario, Pokemon alvo) {
    if(usuario.energia < custoEnergia){
      print('${usuario.nome} não tem energia suficiente para usar $nome!');
      return;
    }

    int dano = usuario.calcularAtaqueBase();
    print('${usuario.nome} usou $nome em ${alvo.nome} causando $dano de dano!');
    alvo.receberDano(dano);
    usuario.energia -= custoEnergia;
    print('${usuario.nome} gastou $custoEnergia de energia! Energia restante: ${usuario.energia}');
    print('HP de ${usuario.nome}: ${usuario.hpAtual} | HP de ${alvo.nome}: ${alvo.hpAtual}');
  }
}

class JatoDAgua extends Habilidade {
  JatoDAgua(String nome, int custoEnergia) : super(nome, custoEnergia);

  @override
  void usar(Pokemon usuario, Pokemon alvo) {
    if(usuario.energia < custoEnergia){
      print('${usuario.nome} não tem energia suficiente para usar $nome!');
      return;
    }

    if(usuario.tipo.toLowerCase() != 'agua'){
      print('${usuario.nome} não pode usar $nome! É uma habilidade de tipo Água.');
      return;
    }

    int dano = usuario.calcularAtaqueBase();
    print('${usuario.nome} usou $nome em ${alvo.nome} causando $dano de dano!');
    alvo.receberDano(dano);
    usuario.energia -= custoEnergia;
    print('${usuario.nome} gastou $custoEnergia de energia! Energia restante: ${usuario.energia}');
    print('HP de ${usuario.nome}: ${usuario.hpAtual} | HP de ${alvo.nome}: ${alvo.hpAtual}');
  }
}  

class ChoqueDoTrovao extends Habilidade {
  ChoqueDoTrovao(String nome, int custoEnergia) : super(nome, custoEnergia);

  @override
  void usar(Pokemon usuario, Pokemon alvo) {
    if(usuario.energia < custoEnergia){
      print('${usuario.nome} não tem energia suficiente para usar essa habilidade!');
      return;
    }
    
    if(usuario.tipo.toLowerCase() != 'eletrico'){
      print('${usuario.nome} não pode usar ${nome}! É uma habilidade de tipo Elétrico.');
      return;
    }
    
    int dano = usuario.calcularAtaqueBase() + 3;
    print('${usuario.nome} usou $nome em ${alvo.nome} causando $dano de dano!');
    alvo.receberDano(dano);
    usuario.energia -= custoEnergia;
    print('${usuario.nome} gastou $custoEnergia de energia! Energia restante: ${usuario.energia}');
    print('HP de ${usuario.nome}: ${usuario.hpAtual} | HP de ${alvo.nome}: ${alvo.hpAtual}');
  }
}
class LancaChamas extends Habilidade {
  LancaChamas(String nome, int custoEnergia) : super(nome, custoEnergia);

  @override
  void usar(Pokemon usuario, Pokemon alvo) {
    if(usuario.energia < custoEnergia){
      print('${usuario.nome} não tem energia suficiente para usar essa habilidade!');
      return;
    }
    
    if(usuario.tipo.toLowerCase() != 'fogo'){
      print('${usuario.nome} não pode usar ${nome}! É uma habilidade de tipo Fogo.');
      return;
    }
    
    int dano = usuario.calcularAtaqueBase() + 7;
    print('${usuario.nome} usou $nome em ${alvo.nome} causando $dano de dano!');
    alvo.receberDano(dano);
    usuario.energia -= custoEnergia;
    print('${usuario.nome} gastou $custoEnergia de energia! Energia restante: ${usuario.energia}');
    print('HP de ${usuario.nome}: ${usuario.hpAtual} | HP de ${alvo.nome}: ${alvo.hpAtual}');
  }
}


class RegistravelNaPokedex {
  void marcarComoVisto(Pokemon pokemon) {
    print('${pokemon.nome} foi visto na Pokedex');
  }

  void marcarComoCapturado(Pokemon pokemon) {
    pokemon.visto = true;
    pokemon._capturado = true;
    print('${pokemon.nome} foi capturado na Pokedex');
  }

  void Favoritar(Pokemon pokemon) {
    if (pokemon._capturado == false) {
      print('Você precisa capturar ${pokemon.nome} antes de favorita-lo');
      return;
    }
    else {
      pokemon.favorito = true;
       print('${pokemon.nome} foi favoritado na Pokedex');
    }
    
  }

  void Desfavoritar(Pokemon pokemon) {
    if (pokemon.favorito == false) {
      print('${pokemon.nome} nao está favoritado');
      return;
    }
    else {
      pokemon.favorito = false;
       print('${pokemon.nome} foi desfavoritado');
    }
    
  }
}