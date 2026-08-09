import 'package:flutter/material.dart';

class ReportEmptyView extends StatelessWidget {
  const ReportEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.bar_chart_outlined, size: 72),
            SizedBox(height: 16),
            Text(
              'لا توجد مبيعات',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'لا توجد عمليات بيع خلال الفترة المحددة.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
