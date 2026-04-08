import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:adminluxeaura/data/model/orders_statistics_model.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class RevenueChartWidget extends StatelessWidget {
  final List<DailyRevenue> data;
  final bool isDarkMode;

  const RevenueChartWidget({
    Key? key,
    required this.data,
    required this.isDarkMode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      child: SfCartesianChart(
        title: ChartTitle(text: 'الإيرادات اليومية'),
        legend: Legend(isVisible: true, position: LegendPosition.bottom),
        primaryXAxis: CategoryAxis(),
        primaryYAxis: NumericAxis(
          labelFormat: '{value} ر.س',
          title: AxisTitle(text: 'المبلغ (ريال)'),
        ),
        series: <CartesianSeries>[
          ColumnSeries<DailyRevenue, String>(
            dataSource: data,
            xValueMapper: (DailyRevenue revenue, _) => revenue.date,
            yValueMapper: (DailyRevenue revenue, _) => revenue.revenue,
            name: 'الإيرادات',
            color: AppColor.primaryColor,
            dataLabelSettings: DataLabelSettings(isVisible: true),
          ),
        ],
        tooltipBehavior: TooltipBehavior(enable: true),
      ),
    );
  }
}

class StatusDistributionWidget extends StatelessWidget {
  final Map<String, int> distribution;
  final bool isDarkMode;

  const StatusDistributionWidget({
    Key? key,
    required this.distribution,
    required this.isDarkMode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // تحويل Map إلى List
    List<ChartData> chartData = distribution.entries.map((entry) {
      Color statusColor;

      switch (entry.key) {
        case 'في انتظار الموافقة':
          statusColor = Colors.orange;
          break;
        case 'قيد التنفيذ':
          statusColor = Colors.blue;
          break;
        case 'في الطريق':
          statusColor = AppColor.primaryColor;
          break;
        case 'تم الاستلام':
          statusColor = Colors.green;
          break;
        case 'ملغية':
          statusColor = AppColor.dangerColor;
          break;
        default:
          statusColor = AppColor.grey;
      }

      return ChartData(entry.key, entry.value, statusColor);
    }).toList();

    return Container(
      height: 300,
      child: SfCircularChart(
        title: ChartTitle(text: 'توزيع حالة الطلبات'),
        legend: Legend(
          isVisible: true,
          position: LegendPosition.bottom,
          overflowMode: LegendItemOverflowMode.wrap,
        ),
        series: <CircularSeries>[
          PieSeries<ChartData, String>(
            dataSource: chartData,
            xValueMapper: (ChartData data, _) => data.category,
            yValueMapper: (ChartData data, _) => data.value,
            dataLabelSettings: DataLabelSettings(
              isVisible: true,
              labelPosition: ChartDataLabelPosition.inside,
              textStyle: TextStyle(color: Colors.white, fontSize: 12),
            ),
            pointColorMapper: (ChartData data, _) => data.color,
          ),
        ],
        tooltipBehavior: TooltipBehavior(enable: true),
      ),
    );
  }
}

class ChartData {
  final String category;
  final int value;
  final Color color;

  ChartData(this.category, this.value, this.color);
}