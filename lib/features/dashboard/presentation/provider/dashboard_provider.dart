import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neo_docs_assignment/core/providers/network_provider.dart';
import 'package:neo_docs_assignment/core/utility/custom_log.dart';
import 'package:neo_docs_assignment/features/dashboard/data/datasources/remote/dashboard_remote_datasource.dart';
import 'package:neo_docs_assignment/features/dashboard/data/model/risk_range_model.dart';
import 'package:neo_docs_assignment/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:neo_docs_assignment/features/dashboard/domain/usecases/dashboard_usecase.dart';

final riskRangeListProvider = AsyncNotifierProvider.autoDispose(RiskRangeListNotifier.new);

final dashboardProvider = NotifierProvider.autoDispose(DashboardNotifier.new);

class DashboardNotifier extends Notifier<int?> {
  @override
  int? build() {
    return null;
  }

  void update(int? value) {
    state = value;
  }
}

class RiskRangeListNotifier extends AsyncNotifier<List<RiskRangeModel>> {
  @override
  FutureOr<List<RiskRangeModel>> build() {
    return [];
  }

  String? validate(String? val) {
    if (val == null || val.isEmpty) {
      return 'Value is required';
    }
    final value = int.tryParse(val);
    if (value == null) {
      return 'Invalid value';
    }

    if (value > (state.value?.lastOrNull?.maxRange ?? 0) || value < (state.value?.firstOrNull?.minRange ?? 0)) {
      return 'Value is out of range';
    }

    return null;
  }

  Future<void> fetch() async {
    try {
      state = const AsyncLoading();
      final res = await ref.watch(_useCaseProvider).fetch();
      state = AsyncValue.data(res);
    } catch (e, s) {
      CustomLogPrinter.printDebugLog('Fetch Risk Range', e, s);
      state = AsyncValue.error(e, s);
    }
  }
}

final _apiProvider = Provider.autoDispose((ref) => DashboardRemoteDatasource(ref.watch(dioClientProvider)));
final _repoProvider = Provider.autoDispose((ref) => DashboardRepositoryImpl(ref.watch(_apiProvider)));
final _useCaseProvider = Provider.autoDispose((ref) => DashboardUsecase(ref.watch(_repoProvider)));
