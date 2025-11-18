import 'package:flutter/material.dart';
import 'package:neo_docs_assignment/core/constants/app_constants.dart';

import '../../data/model/risk_range_model.dart';

class BarWidget extends StatelessWidget {
  const BarWidget({super.key, this.currentValue, required this.indicatorWidth, required this.riskRangesList});

  final int? currentValue;
  final double indicatorWidth;
  final List<RiskRangeModel> riskRangesList;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .center,
      children: [
        Row(
          children: List.generate(riskRangesList.length, (index) {
            final item = riskRangesList[index];
            final flex = item.maxRange - item.minRange;
            final showTopLabel = index % 2 == 0;

            return _LabelText(flex: flex, text: item.maxRange.toString(), showTopLabel: showTopLabel);
          }),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Row(
                children: List.generate(riskRangesList.length, (index) {
                  final item = riskRangesList[index];
                  final flex = item.maxRange - item.minRange;

                  return Expanded(
                    flex: flex,
                    child: Tooltip(
                      message: '${item.meaning} (${item.range})',
                      preferBelow: index % 2 == 0,
                      child: Container(height: indicatorWidth, color: item.getColor),
                    ),
                  );
                }),
              ),
            ),
            if (currentValue != null) ...[
              Positioned.fill(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final totalRange = (riskRangesList.last.maxRange - riskRangesList.first.minRange);
                    final safeTotal = totalRange == 0 ? 1 : totalRange;

                    // Caluclate and clamp the value between 0-1
                    final double indicatorPosition = (((currentValue ?? 0) - riskRangesList.first.minRange) / safeTotal)
                        .clamp(0, 1);

                    final indicatorX = constraints.maxWidth * indicatorPosition;
                    double left = indicatorX - (indicatorWidth / 2);

                    // Clamp so it doesnt overflow the bar
                    // Clamp to avoid extreme end
                    final maxLeft = constraints.maxWidth - indicatorWidth - AppConstants.horizontalPadding.left;
                    if (left < 0) {
                      left = -(5 + AppConstants.horizontalPadding.left);
                    }
                    if (left > maxLeft) {
                      left = maxLeft;
                    }

                    // CustomLogPrinter.printLog(
                    //   'indicatorPosition: $indicatorPosition, indicatorX: $indicatorX, left: $left',
                    // );

                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          left: left,
                          // left: left,
                          // right: 20,
                          bottom: -50,
                          child: Column(
                            mainAxisSize: .min,
                            children: [
                              const SizedBox(
                                width: 70,
                                height: 30,
                                child: FittedBox(fit: BoxFit.cover, child: Icon(Icons.arrow_drop_up)),
                              ),
                              Text(
                                (currentValue ?? 0).toInt().toString(),
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ],
        ),
        Row(
          children: [
            Text(
              riskRangesList.first.minRange.toString(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
            ),
            ...List.generate(riskRangesList.length, (index) {
              final item = riskRangesList[index];
              final flex = item.maxRange - item.minRange;
              final showBottomLabel = index % 2 != 0;

              return _LabelText(flex: flex, text: item.maxRange.toString(), showTopLabel: showBottomLabel);
            }),
          ],
        ),
      ],
    );
  }
}

class _LabelText extends StatelessWidget {
  const _LabelText({required this.flex, required this.text, required this.showTopLabel});

  final int flex;
  final String text;
  final bool showTopLabel;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Align(
        alignment: Alignment.centerRight,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: showTopLabel
              ? Text(text, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500))
              : const SizedBox(height: 20),
        ),
      ),
    );
  }
}
