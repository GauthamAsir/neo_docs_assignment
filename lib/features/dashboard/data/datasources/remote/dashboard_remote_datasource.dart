import 'package:dio/dio.dart';
import 'package:neo_docs_assignment/core/network/dio_client.dart';

import '../../../../../core/constants/endpoints.dart';

class DashboardRemoteDatasource {

  final DioClient _dioClient;

  DashboardRemoteDatasource(this._dioClient);

  Future<Response> fetch() async {
    final response = await _dioClient.get(Endpoints.riskRanges);
    return response;
  }

}