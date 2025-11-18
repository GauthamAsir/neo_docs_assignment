import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

import '../dio_exceptions.dart';

class ConnectivityInterceptor extends Interceptor {
  final Connectivity _connectivity;

  ConnectivityInterceptor(this._connectivity);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      final result = await _connectivity.checkConnectivity();
      if (!result.contains(ConnectivityResult.mobile) && !result.contains(ConnectivityResult.wifi)) {
        final e = DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          error: DioExceptions.fromDioError(DioException(requestOptions: options, message: 'No Internet')),
        );
        handler.reject(e);
        return;
      }
    } catch (e) {
      final exce = DioException(
        requestOptions: options,
        error: DioExceptions.fromDioError(
          DioException(requestOptions: options, message: 'Unexpected connectivity error'),
        ),
      );
      handler.reject(exce);
      return;
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final isConnErr = err.type == DioExceptionType.connectionError;
    final isConnTimeout = err.type == DioExceptionType.connectionTimeout;
    final isRecvTimeout = err.type == DioExceptionType.receiveTimeout;

    final sock = err.error;
    final isSocket = sock is SocketException;

    if (err.response?.statusCode != null && err.response!.statusCode! >= 500 && err.response!.statusCode! <= 505) {
      final dioExceptions = DioExceptions.fromDioError(
        DioException(
          requestOptions: err.requestOptions,
          type: DioExceptionType.connectionError,
          message: 'ServerNotReachable',
        ),
      );

      final normalized = DioException(
        requestOptions: err.requestOptions,
        type: DioExceptionType.connectionError,
        message: 'ServerNotReachable',
        response: err.response,
        error: dioExceptions,
      );

      handler.reject(normalized);
      return;
    }

    if (isConnErr || isConnTimeout || isRecvTimeout || isSocket) {
      final dioExceptions = DioExceptions.fromDioError(
        DioException(
          requestOptions: err.requestOptions,
          type: DioExceptionType.connectionError,
          message: 'ServerNotReachable',
        ),
      );

      final normalized = DioException(
        requestOptions: err.requestOptions,
        type: DioExceptionType.connectionError,
        message: 'ServerNotReachable',
        response: err.response,
        error: dioExceptions,
      );

      handler.reject(normalized);
      return;
    }

    handler.next(err);
  }
}
