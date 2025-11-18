import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:neo_docs_assignment/core/routes/app_router.dart';
import 'package:neo_docs_assignment/features/dashboard/presentation/dashboard_page.dart';

import '../core/utility/custom_log.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    routes: [GoRoute(path: '/', name: DashboardPage.routeName, builder: (_, _) => const DashboardPage())],
    navigatorKey: AppRouter.navigatorKey,
    initialLocation: '/',
    errorBuilder: (context, state) {
      CustomLogPrinter.printLog(state.uri.toString());
      return Scaffold(body: Center(child: SelectableText('${state.uri.path} Not Found')));
    },
  );
}
