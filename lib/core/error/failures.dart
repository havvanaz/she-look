sealed class Failure {
  final String code;
  const Failure(this.code);
}

class ServerFailure extends Failure {
  const ServerFailure(super.code);
}

class TimeoutFailure extends Failure {
  const TimeoutFailure() : super('timeout');
}
