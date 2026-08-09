import 'package:flutter/material.dart';

import '../../domain/entities/sales_report.dart';
import 'report_stat_card.dart';

class ReportSummaryCard extends StatelessWidget {
  const ReportSummaryCard({
    required this.report,
    super.key,
  });

  final SalesReport report;

  String _money(int milli) =>
      '${(milli / 1000).toStringAsFixed(3)} د.ل';

  @override
  Widget build(BuildContext context) {
    final cards = <Widget>[
      ReportStatCard(
        title: 'إجمالي المبيعات',
        value: _money(report.totalSalesMilli),
        icon: Icons.payments_outlined,
      ),
      ReportStatCard(
        title: 'عدد الطلبات',
        value: '${report.ordersCount}',
        icon: Icons.receipt_long_outlined,
      ),
      ReportStatCard(
        title: 'متوسط الطلب',
        value: _money(report.averageOrderMilli),
        icon: Icons.analytics_outlined,
      ),
      ReportStatCard(
        title: 'النقدي',
        value: _money(report.payment.cashMilli),
        icon: Icons.money_outlined,
      ),
      ReportStatCard(
        title: 'البطاقات',
        value: _money(report.payment.cardMilli),
        icon: Icons.credit_card_outlined,
      ),
      ReportStatCard(
        title: 'الخصومات',
        value: _money(report.discountsMilli),
        icon: Icons.discount_outlined,
      ),
      ReportStatCard(
        title: 'الضرائب',
        value: _money(report.taxesMilli),
        icon: Icons.percent,
      ),
      ReportStatCard(
        title: 'قبل الخصم والضريبة',
        value: _money(report.subtotalMilli),
        icon: Icons.calculate_outlined,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        var columns = 1;

        if (constraints.maxWidth >= 1200) {
          columns = 4;
        } else if (constraints.maxWidth >= 800) {
          columns = 3;
        } else if (constraints.maxWidth >= 520) {
          columns = 2;
        }

        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: columns,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: columns == 1 ? 3.6 : 2.4,
          children: cards,
        );
      },
    );
  }
}
