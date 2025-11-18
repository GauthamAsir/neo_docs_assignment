import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neo_docs_assignment/core/constants/app_constants.dart';
import 'package:neo_docs_assignment/core/network/dio_exceptions.dart';
import 'package:neo_docs_assignment/core/widgets/error_page.dart';
import 'package:neo_docs_assignment/core/widgets/loading.dart';
import 'package:neo_docs_assignment/features/dashboard/presentation/provider/dashboard_provider.dart';
import 'package:neo_docs_assignment/features/dashboard/presentation/widgets/bar_widget.dart';

import '../../../core/utility/extensions.dart';

class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});

  static const routeName = 'dashboard';

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  final controller = TextEditingController();
  final indicatorWidth = 30.0;
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetch();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void save(String? val) {
    if (formKey.currentState?.validate() == true) {
      formKey.currentState?.save();
    }
  }

  void fetch() {
    ref.read(dashboardProvider.notifier).update(null);
    controller.clear();
    ref.read(riskRangeListProvider.notifier).fetch();
  }

  @override
  Widget build(BuildContext context) {
    final currentValue = ref.watch(dashboardProvider);
    final riskRangePro = ref.watch(riskRangeListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Neo Docs'), centerTitle: false),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          fetch();
        },
        child: const Icon(Icons.refresh_rounded),
      ),
      body: Padding(
        padding: AppConstants.horizontalPadding,
        child: riskRangePro.when(
          data: (data) {
            if (data.isEmpty) {
              return Column(
                crossAxisAlignment: .start,
                mainAxisAlignment: .center,
                children: [
                  Text(
                    'No Data Found',
                    style: Theme.of(
                      context,
                    ).textTheme.displaySmall?.copyWith(color: context.cs.onSurface, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () async {
                      fetch();
                    },
                    child: const Text('Try Again'),
                  ),
                ],
              );
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  const SizedBox(height: 40),
                  BarWidget(currentValue: currentValue, indicatorWidth: indicatorWidth, riskRangesList: data),
                  const SizedBox(height: 60),
                  Row(
                    crossAxisAlignment: .start,
                    mainAxisSize: .min,
                    spacing: 20,
                    children: [
                      const Spacer(),
                      Expanded(
                        flex: 5,
                        child: Form(
                          key: formKey,
                          child: TextFormField(
                            controller: controller,
                            onSaved: (val) {
                              ref.read(dashboardProvider.notifier).update(int.tryParse(val ?? '') ?? 0);
                            },
                            onFieldSubmitted: (val) {
                              save(val);
                            },
                            validator: ref.read(riskRangeListProvider.notifier).validate,
                            textAlign: TextAlign.center,
                            decoration: const InputDecoration(hintText: 'Enter your value'),
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          save(controller.text);
                        },
                        borderRadius: BorderRadius.circular(100),
                        child: const Icon(Icons.arrow_circle_right_outlined, size: 45),
                      ),
                      const Spacer(),
                    ],
                  ),
                  const SizedBox(height: 40),
                  ...List.generate(data.length, (index) {
                    final item = data[index];

                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      visualDensity: .compact,
                      dense: true,
                      title: Text(
                        item.meaning,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle: Text(
                        item.range,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    );
                  }),
                  const SizedBox(height: 40),
                ],
              ),
            );
          },
          error: (e, s) {
            return ErrorPage(
              exception: (e is DioExceptions) ? e : DioExceptions.defaultError(e: e),
              refreshCb: () {
                fetch();
              },
              padding: EdgeInsets.zero,
              useScaffold: false,
            );
          },
          loading: () => const Loading(),
        ),
      ),
    );
  }
}
