import 'package:neo_docs_assignment/features/dashboard/data/model/risk_range_model.dart';

abstract class DashboardRepository {
  Future<List<RiskRangeModel>> fetchRiskRanges();
}