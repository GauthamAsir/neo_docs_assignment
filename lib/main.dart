import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neo_docs_assignment/routes/app_routes.dart';

import 'core/providers/theme_provider.dart';
import 'core/routes/app_router.dart';
import 'core/theme/themes.dart';
import 'core/utility/custom_log.dart';

void main() {
  try {

    WidgetsFlutterBinding.ensureInitialized();

    runApp(const ProviderScope(child: MyApp()));
  } catch (e, s) {
    CustomLogPrinter.printDebugLog('Main', e, s);
  }
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, ref) {

    final mode = ref.watch(themeModeProvider);
    ref.watch(themeModeProvider.notifier).init();

    return MaterialApp.router(
      title: 'Abith English',
      debugShowCheckedModeBanner: false,
      routerConfig: AppRoutes.router,
      scaffoldMessengerKey: AppRouter.scaffoldMessengerKey,
      locale: const Locale('en', ''),
      theme: ref.watch(lightTheme),
      darkTheme: ref.watch(darkTheme),
      themeMode: mode,
    );
  }
}