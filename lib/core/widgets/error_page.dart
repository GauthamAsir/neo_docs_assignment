import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neo_docs_assignment/core/constants/app_constants.dart';
import 'package:neo_docs_assignment/core/routes/app_router.dart';
import 'package:neo_docs_assignment/core/utility/extensions.dart';
import 'package:neo_docs_assignment/core/widgets/custom_builder.dart';

import '../network/dio_exceptions.dart';
import '../providers/connectivity_provider.dart';

class ErrorPage extends ConsumerWidget {
  const ErrorPage({super.key, required this.exception, required this.refreshCb, this.padding, this.useScaffold = true});

  final DioExceptions exception;
  final Function refreshCb;
  final EdgeInsetsGeometry? padding;
  final bool useScaffold;

  @override
  Widget build(BuildContext context, ref) {
    return CustomBuilder(
      builder: (_, child1, _) {
        if (useScaffold) {
          return Scaffold(body: child1);
        }
        return child1!;
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        padding: padding ?? AppConstants.horizontalPadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exception.errorType.toPrettyDescription().capitalize(),
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: context.cs.primary, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Text(
              exception.message,
              style: Theme.of(
                context,
              ).textTheme.displaySmall?.copyWith(color: context.cs.onSurface, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            InkWell(
              onLongPress: () async {
                await Clipboard.setData(ClipboardData(text: defaultDioExceptionReadableStringBuilder(exception.exception)));
                AppRouter.showErrorSnackbar('Error copied to clipboard');
              },
              child: Text(
                defaultDioExceptionReadableStringBuilder(exception.exception),
                overflow: TextOverflow.ellipsis,
                maxLines: 4,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: context.cs.onSurface,
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () async {
                final connection = ref.read(connectivityProvider);

                final result = await connection.checkConnectivity();

                if (!result.contains(ConnectivityResult.mobile) && !result.contains(ConnectivityResult.wifi)) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    AppRouter.showErrorSnackbar(
                      'No internet connection available. Please check you connection and try again',
                    );
                  });
                  return;
                }
                refreshCb();
              },
              child: Text(exception.errorType == DioExceptionType.connectionError ? 'Retry' : 'Try Again'),
            ),
          ],
        ),
      ),
    );
  }
}
