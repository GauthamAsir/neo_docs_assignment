import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:neo_docs_assignment/core/network/interceptor/bearer_token_interceptor.dart';
import 'package:neo_docs_assignment/core/network/interceptor/connectivity_interceptor.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../constants/endpoints.dart';
import 'interceptor/environment_interceptor.dart';

class DioClient {
  final Dio _dio;
  final Connectivity _connectivity;

  // injecting dio instance
  DioClient(this._dio, this._connectivity) {
    _dio
      ..options.connectTimeout = const Duration(seconds: Endpoints.connectionTimeout)
      ..options.receiveTimeout = const Duration(seconds: Endpoints.receiveTimeout)
      ..options.responseType = ResponseType.json
      ..interceptors.addAll([
        EnvironmentInterceptor(),
        ConnectivityInterceptor(_connectivity),
        BearerTokenInterceptor(),
        PrettyDioLogger(requestHeader: true, requestBody: true, maxWidth: 150),
      ]);
  }

  // Get:-----------------------------------------------------------------------
  Future<Response> get(
    String uri, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final Response response = await _dio.get(
        uri,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
