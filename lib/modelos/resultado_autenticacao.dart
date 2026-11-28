import 'modelos.dart';

// Diferenciar um erro esperado de erro  tecnico
enum TipoResultado{
  sucesso,
  validacao,
  credenciaisInvalidas,
  bloqueado,
  senhaExpirada,
  erroInesperado,
}

// diferença de final para const : final pode iniciar vazio ou com zero, cons não pode ser alterado depois de iniciado
class ResultadoAutenticacao{
  final TipoResultado tipo;
  final String mensagem;
  final Usuario? usuario;

  const ResultadoAutenticacao({required this.tipo, required this.mensagem, this.usuario});
  bool get sucesso => tipo ==TipoResultado.sucesso;
}