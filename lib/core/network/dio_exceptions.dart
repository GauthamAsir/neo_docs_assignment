import 'package:dio/dio.dart';

// enum ErrorType { noInternet, serverNotReachable, unknown }
//
// extension ErrorTypeExtension on ErrorType {
//   String get errorTitle {
//     switch (this) {
//       case ErrorType.noInternet:
//         return 'Connection Error';
//       case ErrorType.serverNotReachable:
//         return 'Server Unavailable';
//       case ErrorType.unknown:
//         return 'Unknown Error';
//     }
//   }
//
//   String get errorMessage {
//     switch (this) {
//       case ErrorType.noInternet:
//         return 'No internet connection';
//       case ErrorType.serverNotReachable:
//         return 'Server temporarily unavailable';
//       case ErrorType.unknown:
//         return 'Something went wrong';
//     }
//   }
//
//   String get errorDesc {
//     switch (this) {
//       case ErrorType.noInternet:
//         return 'You’re offline. Please check your internet connection and try again.';
//       case ErrorType.serverNotReachable:
//         return 'Our servers are currently experiencing issues or undergoing maintenance. Please try again in a few moments.';
//       case ErrorType.unknown:
//         return 'Something went wrong';
//     }
//   }
// }

class DioExceptions implements Exception {
  late String message;
  late DioExceptionType errorType;
  late DioException exception;

  DioExceptions.defaultError({Object? e}) {
    message = e?.toString() ?? 'Something went wrong';
    errorType = DioExceptionType.unknown;
    exception = DioException(error: e, requestOptions: RequestOptions());
  }

  DioExceptions.fromDioError(DioException dioError) {
    errorType = dioError.type;
    exception = dioError;
    switch (dioError.type) {
      case DioExceptionType.cancel:
        message = 'Request to API server was cancelled';
        break;
      case DioExceptionType.connectionTimeout:
        message = 'Connection timeout with API server';
        break;
      case DioExceptionType.receiveTimeout:
        message = 'Receive timeout in connection with API server';
        break;
      case DioExceptionType.badResponse:
        message = _handleError(dioError.response?.statusCode, dioError.response?.data);
        break;
      case DioExceptionType.sendTimeout:
        message = 'Send timeout in connection with API server';
        break;
      case DioExceptionType.connectionError:
        if (dioError.message!.contains('ServerNotReachable')) {
          message = 'Server is taking a break';
        } else {
          message = 'No Internet connection';
        }
        break;
      case DioExceptionType.unknown:
        if (dioError.message!.contains('ServerNotReachable')) {
          message = 'Server Unavailable';
        } else if (dioError.message!.contains('SocketException')) {
          message = 'No Internet';
          break;
        } else if (dioError.message!.contains('HandshakeException')) {
          message = 'Response data not found';
          break;
        } else if (dioError.message!.contains('No Internet')) {
          message = 'No Internet';
          break;
        } else {
          message = 'Unexpected error occurred';
          break;
        }
      default:
        message = 'Something went wrong';
        break;
    }
  }

  String _handleError(int? statusCode, dynamic error) {
    String? message;

    if (error is String) {
      message = error;
    } else if (error is Map<String, dynamic>) {
      message = error['message']?.toString();
    } else {
      message = null;
    }

    switch (statusCode) {
      case 400:
        return message ?? 'Bad request';
      case 401:
        return message ?? 'Unauthorized';
      case 403:
        return message ?? 'Forbidden';
      case 404:
        return message ?? 'Not found';
      case 500:
        return message ?? 'Internal server error';
      case 501:
        return message ?? 'Not implemented';
      case 502:
        return message ?? 'Bad gateway';
      case 503:
        return message ?? 'Service unavailable';
      case 504:
        return message ?? 'Gateway timeout';
      case 505:
        return message ?? 'HTTP version not supported';
      default:
        return message ?? 'Oops something went wrong';
    }
  }

  @override
  String toString() => message;
}

extension DioExceptionTypeExtension on DioExceptionType {
  String toPrettyDescription() {
    switch (this) {
      case DioExceptionType.connectionTimeout:
        return 'connection timeout';
      case DioExceptionType.sendTimeout:
        return 'send timeout';
      case DioExceptionType.receiveTimeout:
        return 'receive timeout';
      case DioExceptionType.badCertificate:
        return 'bad certificate';
      case DioExceptionType.badResponse:
        return 'bad response';
      case DioExceptionType.cancel:
        return 'request cancelled';
      case DioExceptionType.connectionError:
        return 'connection error';
      case DioExceptionType.unknown:
        return 'unknown';
    }
  }
}
