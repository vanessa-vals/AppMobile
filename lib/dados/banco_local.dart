import 'dados.dart';

class BancoLocal{
  BancoLocal._(); //Construtor 

  static final BancoLocal instancia = BancoLocal._();
  Database? _banco;

  Future<Database> obterBanco() async{
    //Retorna o banco existente, caso o BD esteja aberto.
    if(_banco!= null && _banco!.isOpen) return _banco!;{
      
    }
    //localizar a pasta e o BD (nome).
    final pasta = await getDatabasesPath(); //localizando o BD
    final arquivo = join(pasta, 'autenticacao_local.bd');

    _banco= await openDatabase(arquivo,
    version: 1,

    //executado somente quando o BD é criado pela primeira vez

    onCreate: (db, version) async {
      await db.execute('''
       CREATE TABLE usuarios(
       id INTERGER PRIMARY KEY AUTOINCREMENT,
       nome TEXT NOT NULL,
       email TEXT NOT NULL UNIQUE,
       senha_hash TEXT NOT NULL,
       senha_salt TEXT NOT NULL,
       senha_interacoes INTERGER NOT NULL,
       senha_alterada_em INTERGER NOT NULL DEFAULT 0,
       tentativas_invalidas INTERGER NOT NULL DEFAULT 0,
       bloqueado_até TEXT,
       codigo_recuperacao_has TEXT,
       codigo_expira_em TEXT,
       )
''');
  },
);
    return _banco!;

  }

}