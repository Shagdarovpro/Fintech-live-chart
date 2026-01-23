import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

class ServerFailure extends Failure {
  // Вместо того чтобы писать: const ServerFailure(String message) : super(message);
  // Используй super.message:
  const ServerFailure(super.message); 
}