import 'Pokemon.dart'; 

class Pokedex {
  List<Pokemon> _pokemons = [];

  List<Pokemon> get pokemons => _pokemons;

  void adicionarPokemon(Pokemon p){
    for (int i = 0; i < _pokemons.length; i++){
      if (_pokemons[i].numero == p.numero){
        print('Esse já tem fi');
        return;
      }
    }
    _pokemons.add(p);
    print('Pokemon ${p.nome} adicionado à Pokedex');
  }

  void removerPokemonPorNumero(int numero){
    int listaDes = _pokemons.length; // <- var local!
    _pokemons.removeWhere((p) => p.numero == numero); 
    
    if(_pokemons.length < listaDes){
      print('O Pokemon num $numero foi removido');
    }
    else
      print('O pokemon nao foi removido');
    
    return;
  }

  
  Pokemon? buscarPorNumero(int numero){
    for (int i = 0; i < _pokemons.length; i++){
      if(_pokemons[i].numero == numero){
        print('Pokemon encontrado: ${_pokemons[i].nome} (Número: ${_pokemons[i].numero})');
        return _pokemons[i];
      }
    }
    print('Pokemon com número $numero não encontrado na Pokedex');
    return null;
  }

  void listarTodos(){
    if (_pokemons.isEmpty){
      print('A pokedex ta vazia');
      return;
    }
    else{
      print('Pokemons na Pokedex:');
      for (int i = 0; i < _pokemons.length; i++){
        print('${_pokemons[i].numero} - ${_pokemons[i].nome}');
      }
    }
    return;
  }

  void listarCapturados(){
    List<Pokemon> capturados = _pokemons.where((p) => p.capturado).toList();
    if (capturados.isEmpty){
      print('Nenhum pokemon capturado');
      return;
    }
    else{
      print('Pokemons capturados:');
      for (int i = 0; i < capturados.length; i++){
        print('${capturados[i].numero} - ${capturados[i].nome}');
      }
    }
  }
  void listarPorTipo(String tipo){
    List<Pokemon> porTipo = _pokemons.where((p) => p.tipo.toLowerCase() == tipo.toLowerCase()).toList();
    if (porTipo.isEmpty){
      print('Nenhum pokemon do tipo $tipo encontrado');
      return;
    }
    else{
      print('Pokemons do tipo $tipo:');
      for (int i = 0; i < porTipo.length; i++){
        print('${porTipo[i].numero} - ${porTipo[i].nome}');
      }
    }
  }

  void listarAcimaDoNivel(int nivelMinimo){
    List<Pokemon> acimaDoNivel = _pokemons.where((p) => p.nivel > nivelMinimo).toList();
    if (acimaDoNivel.isEmpty){
      print('Nenhum pokemon acima do nivel $nivelMinimo encontrado');
      return;
    }
    else{
      print('Pokemons acima do nivel $nivelMinimo:');
      for (int i = 0; i < acimaDoNivel.length; i++){
        print('${acimaDoNivel[i].numero} - ${acimaDoNivel[i].nome}');
      }
    }
  }

  void listarQuePodemEvoluir(){
    List<Pokemon> podemEvoluir = _pokemons.where((p) => p.proximaEvolucao != null && p.nivel >= p.nivelEvolucao).toList();
    if (podemEvoluir.isEmpty){
      print('Nenhum pokemon pode evoluir agora');
      return;
    }
    else{
      print('Pokemons que podem evoluir:');
      for (int i = 0; i < podemEvoluir.length; i++){
        print('${podemEvoluir[i].numero} - ${podemEvoluir[i].nome}');
      }
    }
  }

  void HpBaixo(){
    print('Pokemons com HP abaixo de 30:');
    for (int i = 0; i < _pokemons.length; i++){
      if (_pokemons[i].hpAtual < 30){
        print('${_pokemons[i].numero} - ${_pokemons[i].nome}');
      }
    }
  }

  void OrdemAlfabetica(){
    List<Pokemon> ordenados = List.from(_pokemons);
    ordenados.sort((a, b) => a.nome.compareTo(b.nome));
    print('Pokemons em ordem alfabetica:');
    for (int i = 0; i < ordenados.length; i++){
      print('${ordenados[i].numero} - ${ordenados[i].nome}');
    }
  }

  void NivelDecrescente(){
    List<Pokemon> ordenados = List.from(_pokemons);
    ordenados.sort((a, b) => b.nivel.compareTo(a.nivel));
    print('Pokemons em ordem de nivel decrescente:');
    for (int i = 0; i < ordenados.length; i++){
      print('${ordenados[i].numero} - ${ordenados[i].nome} (Nivel: ${ordenados[i].nivel})');
    }
  }

  void PokemonsFavoritos(){
    List<Pokemon> favoritos = _pokemons.where((p) => p.favorito).toList();
    if (favoritos.isEmpty){
      print('Nenhum pokemon favorito encontrado');
      return;
    }
    else{
      print('Pokemons favoritos:');
      for (int i = 0; i < favoritos.length; i++){
        print('${favoritos[i].numero} - ${favoritos[i].nome}');
      }
    }
  }

  int totalPokemons(){
    print('Total de pokemons na Pokedex: ${_pokemons.length}');
    return _pokemons.length; 

  }

  Map<String, int> quantidadePorTipo(){
    Map<String, int> contagem = {};
    for (var pokemon in _pokemons){
      contagem[pokemon.tipo] = (contagem[pokemon.tipo] ?? 0) + 1;
    }
     print('Quantidade por tipo:');
    contagem.forEach((tipo, quantidade) {
      print('  $tipo: $quantidade');
    });
    return contagem;
  }

  double mediaDeNivel(){
    if (_pokemons.isEmpty) return 0.0;
    int somaNiveis = _pokemons.fold(0, (soma, p) => soma + p.nivel);
    double mediaNivel = somaNiveis / _pokemons.length;
    print('Média de nível: ${mediaNivel.toStringAsFixed(2)}');
    return somaNiveis / _pokemons.length;
  }

  double percentualCapturados(){
    if (_pokemons.isEmpty) return 0.0;
    int capturados = _pokemons.where((p) => p.capturado).length;
    double percentualCapturados = (capturados / _pokemons.length) * 100;
    print('Percentual capturados: ${percentualCapturados.toStringAsFixed(1)}%');
    return percentualCapturados;
  }
}
