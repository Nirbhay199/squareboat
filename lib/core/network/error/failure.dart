import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String errorMessage;

  const Failure({required this.errorMessage});
  @override
  // TODO: implement props
  List<Object?> get props => [errorMessage];
}

class ServerFailure extends Failure {
  final int? statusCode;
  final Map<String, dynamic>? extra;

  const ServerFailure(
      {this.statusCode, this.extra, required super.errorMessage});
  @override
  // TODO: implement props
  List<Object?> get props => [errorMessage, statusCode, extra];
}
