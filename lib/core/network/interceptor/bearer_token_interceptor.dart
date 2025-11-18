import 'package:dio/dio.dart';
import 'package:neo_docs_assignment/core/constants/endpoints.dart';
import 'package:neo_docs_assignment/core/utility/custom_log.dart';

class BearerTokenInterceptor extends Interceptor {

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      const token = Endpoints.token;
      if (token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } catch (e) {
      CustomLogPrinter.printLog('Error fetching token: $e');
    }
    handler.next(options);
  }
}
