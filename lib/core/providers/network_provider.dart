import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neo_docs_assignment/core/providers/connectivity_provider.dart';

import '../network/dio_client.dart';

// Network
final dioInstanceProvider = Provider<Dio>((ref) {
  return Dio();
});

final dioClientProvider = Provider<DioClient>((ref) {
  final dio = ref.watch(dioInstanceProvider);
  final connectivity = ref.watch(connectivityProvider);

  return DioClient(dio, connectivity);
});