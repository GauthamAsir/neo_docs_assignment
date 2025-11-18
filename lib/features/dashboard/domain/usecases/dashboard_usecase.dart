import 'package:neo_docs_assignment/features/dashboard/domain/repositories/dashboard_repository.dart';

import '../../data/model/risk_range_model.dart';

class DashboardUsecase {
  final DashboardRepository repo;

  DashboardUsecase(this.repo);

  Future<List<RiskRangeModel>> fetch() async {
    return await repo.fetchRiskRanges();
  }

}