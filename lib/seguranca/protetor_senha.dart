import 'seguranca.dart';

class DadosSenha{
  final String hash; //resultado da derivação, não é a senha original
  final String salt; //valor aleatório individual
  final int interacoes;
  const DadosSenha(this.hash, this.salt, this.interacoes);
}