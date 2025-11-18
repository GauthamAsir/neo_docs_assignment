import 'package:dio/dio.dart';
import 'package:neo_docs_assignment/core/network/dio_exceptions.dart';
import 'package:neo_docs_assignment/features/dashboard/data/model/risk_range_model.dart';

import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/remote/dashboard_remote_datasource.dart';

class DashboardRepositoryImpl implements DashboardRepository {

  final DashboardRemoteDatasource _remoteDataSource;

  DashboardRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<RiskRangeModel>> fetchRiskRanges() async {
    try {

      final res = await _remoteDataSource.fetch();
      final data = res.data;

      if(data is List) {
        return data.map((e) => RiskRangeModel.fromJson(e)).toList();
      }

      return [];

    } catch(e) {

      if(e is DioException) {
        final errorMessage = DioExceptions.fromDioError(e);
        throw errorMessage;
      }

      throw DioExceptions.defaultError(e: e);
    }
  }

}