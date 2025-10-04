import 'package:flutter/material.dart';

import '../../screens/homepage.dart';

class DonutChartWidget extends StatelessWidget {
  final double size;
  final double strokeWidth;
  final double doneValue;
  final double pendingValue;
  final double scheduleValue;

  const DonutChartWidget({
    Key? key,
    this.size = 250,
    this.strokeWidth = 35,
    this.doneValue = 22,
    this.pendingValue = 28,
    this.scheduleValue = 9,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DonutChart(
      size: size,
      strokeWidth: strokeWidth,
      segments: [
        DonutSegment(
          value: doneValue,
          color: const Color(0xFF2196F3), // Blue - Done
          label: 'Done',
        ),
        DonutSegment(
          value: pendingValue,
          color: const Color(0xFFFF9800), // Orange - Pending
          label: 'Pending',
        ),
        DonutSegment(
          value: scheduleValue,
          color: const Color(0xFF9C27B0), // Purple - Schedule
          label: 'Schedule',
        ),
      ],
    );
  }
}
