// lib/core/errors/failures.dart
abstract class Failure {
  final String message;
  const Failure(this.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([String m = 'No internet connection']) : super(m);
}

class ServerFailure extends Failure {
  const ServerFailure([String m = 'Server error']) : super(m);
}

class CacheFailure extends Failure {
  const CacheFailure([String m = 'Cache error']) : super(m);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure([String m = 'Not found']) : super(m);
}

class UnknownFailure extends Failure {
  const UnknownFailure([String m = 'Unknown error']) : super(m);
}
