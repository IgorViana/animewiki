abstract class Failure {
  final String message;
  Failure(this.message);
}

class ServerFailure extends Failure {
  ServerFailure([String message = 'Ocorreu um erro no servidor']) : super(message);
}

class NetworkFailure extends Failure {
  NetworkFailure([String message = 'Sem conexão com a internet']) : super(message);
}
