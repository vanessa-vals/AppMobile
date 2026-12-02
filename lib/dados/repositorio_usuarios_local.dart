import 'dados.dart';


class RepositorioUsuariosLocal {
  final BancoLocal banco;
  RepositorioUsuariosLocal(this.banco);

  //cadastrar usuários iniciais

  Future<Usuario> cadastrar(String nome, String email, DadosSenha senha) async{
    final db = await banco.obterBanco();
    final id = await db.insert('usuarios', {
      'nome': nome,
      'email': email,
      'senha_hash': senha.hash,
      'senha_salt': senha.salt,
      'senha_interacoes': senha.interacoes,
      'senha_alterada_em': DateTime.now().toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.abort);//caso tenha conflito, aborta a operação

    return Usuario(id: id, nome: nome, email: email);

  }

  Future<Map<String, dynamic>?> buscarUsuarioPorEmail(String email) async{
    final db = await banco.obterBanco();
    final lista = await db.query('usuarios', where: 'email = ?', whereArgs: [email]);
    if(lista.isEmpty) return null;
    return lista.first;
  }

  Future<void> atualizarCampos(int id, Map<String, Object?> campos) async{
    final db = await banco.obterBanco();
    final total = await db.update('usuarios', campos, where: 'id = ?', whereArgs: [id]);
    if(total !=1){
      throw StateError('Conta não encontrada!!!');
    }

    //Grava o novo hash e invalida o codigo de recuperação

    Future<void> atualizarSenha(int id, DadosSenha dados) async{
      final db = await banco.obterBanco();
      final total = await db.update('usuarios', {
        'senha_hash': dados.hash,
        'senha_salt': dados.salt,
        'senha_interacoes': dados.interacoes,
        'senha_alterada_em': DateTime.now().toUtc().toIso8601String(),
        'tentativas_invalidas': 0, 'bloqueado_ate': null,
        'codigo_recuperacao_hash': null,'codigo_expira_em': null,
      });

      Future<void> registrarFalha(int id, int tentativas, DateTime? bloqueio) =>atualizarCampos(id, {
        'tentativas_invalidas': tentativas, 
        'bloqueado_ate': bloqueio?.toUtc().toIso8601String(),
      );}

      Future<void> limparFalhas(int id) => atualizarCampos(id, {
        'tentativas_invalidas': 0,
        'bloqueado_ate': null,
      });


  }

}

