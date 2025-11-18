import 'package:dio/dio.dart';

import '../../constants/endpoints.dart';

class EnvironmentInterceptor extends Interceptor {
  EnvironmentInterceptor();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.baseUrl = Endpoints.baseUrl;
    handler.next(options);
  }
}
