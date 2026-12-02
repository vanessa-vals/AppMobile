import 'servicos.dart';

//Regras de negócio do login: Não depender do frontEnd(Wigets) 
class ServicoAutenticacao{
  final RepositorioUsuariosLocal repositorio;
  //final protetorSenhas;// A desenvolver

  static const int maximoFalhas= 3;// limite de tentativas de login antes de bloquear a conta
  static const Duration duracaoBloqueio = Duration(minutes: 1);//prazo de bloqueio da conta após atingir o limite de tentativas
  static const Duration validadeSenha = Duration(days: 1);//prazo de nova senha
  static const Duration validadeCodigo = Duration(minutes: 5);//prazo de novo código
 bool _emailValido(String email) => RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(email);//validação de email
// RegExp(r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+$",
}

//remove espaços das extremidades e converte para minusculo.
String _normalizarEmail(String email) {
  return email.trim().toLowerCase();
}

bool _senhaForte(String senha){
  //verifica se a senha atende as regras de segurança
  if(senha.length<12) {
  return false;
}

  //verifica se a senha contém pelo menos uma letra 
  if(!RegExp(r'[A-Z,a-z]').hasMatch(senha)){ 
  return false;
}


 //verifica se a senha contém pelo menos um numero 
  if(!RegExp(r'[0-9]').hasMatch(senha)){
  return false;
}

 return true;
}

 DadosSenha _dados(Map<String, Object?> registro) => DadosSenha(
  registro['senha_hash'] as String,
  registro['senha_salt'] as String,
  registro['senha_interacoes'] as int,
 );
 
 
 