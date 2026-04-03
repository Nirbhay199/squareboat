import 'package:dartz/dartz.dart';
import 'package:moodtravel/core/network/error/failure.dart';

abstract class UseCase<T, Param> {
  Future<Either<ServerFailure, T>> call(Param param);
}
