import 'package:dio/dio.dart';
import 'package:moodtravel/core/network/error/exception.dart';

ServerException errorHandler(DioException error){
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
      // TODO: Handle this case.
      return ServerException(
          errorMessage: "connectionTimeout",
          statusCode: error.response?.statusCode,
          extra: error.response?.extra);
    case DioExceptionType.sendTimeout:
      // TODO: Handle this case.
      return ServerException(
          errorMessage: "sendTimeout",
          statusCode: error.response?.statusCode,
          extra: error.response?.extra);
    case DioExceptionType.receiveTimeout:
      // TODO: Handle this case.
      return ServerException(
          errorMessage: "receiveTimeout",
          statusCode: error.response?.statusCode,
          extra: error.response?.extra);
    case DioExceptionType.badCertificate:
      // TODO: Handle this case.
      return ServerException(
          errorMessage: "badCertificate",
          statusCode: error.response?.statusCode,
          extra: error.response?.extra);
    case DioExceptionType.badResponse:
      // TODO: Handle this case.
      {
        switch (error.response?.statusCode) {
          case 400:
          case 401:
          case 402:
          case 403:
          default:
            return ServerException(
                errorMessage: error.response?.statusMessage,
                statusCode: error.response?.statusCode,
                extra: error.response?.extra);
        }
      }
    case DioExceptionType.cancel:
      // TODO: Handle this case.
      return ServerException(
          errorMessage: "cancel",
          statusCode: error.response?.statusCode,
          extra: error.response?.extra);
    case DioExceptionType.connectionError:
      // TODO: Handle this case.
      return ServerException(
          errorMessage: "connectionError",
          statusCode: error.response?.statusCode,
          extra: error.response?.extra);
    case DioExceptionType.unknown:
      // TODO: Handle this case.
      return ServerException(
          errorMessage: "unknown",
          statusCode: error.response?.statusCode,
          extra: error.response?.extra);
  }
}
