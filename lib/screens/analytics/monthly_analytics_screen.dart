import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../models/category.dart';
import '../../providers/finance_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/app_theme.dart';
import '../../utils/money.dart';
import '../../widgets/soft_card.dart';

class MonthlyAnalyticsScreen extends StatefulWidget {
  const MonthlyAnalyticsScreen({super.key});

  @override
  State<MonthlyAnalyticsScreen> createState() => _MonthlyAnalyticsScreenState();
}

class _MonthlyAnalyticsScreenState extends State<MonthlyAnalyticsScreen> {
  DateTime _month = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceProvider>();
    final breakdown = finance.categoryBreakdownThisMonth;
    final totalSpend = breakdown.values.fold(0.0, (a, b) => a + b);
    final trend = finance.weeklySpendTrend;
    final income = finance.totalIncomeAllTime;
    final expense = finance.totalExpenseAllTime;
    final netSavings = income - expense;
    final savingsRate = income == 0 ? 0.0 : (netSavings / income).clamp(0, 1);

    final sortedCats = breakdown.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 120),
        children: [
          Text('Finance Companion',
              style: AppText.headingLg(color: AppColors.primary)),
          const SizedBox(height: AppSpacing.md),
          Text('Monthly Analytics', style: AppText.headingXl()),
          Text('Track your financial momentum', style: AppText.bodySm()),
          const SizedBox(height: AppSpacing.md),
          _MonthSelector(
            month: _month,
            onPrev: () => setState(
                () => _month = DateTime(_month.year, _month.month - 1)),
            onNext: () => setState(
                () => _month = DateTime(_month.year, _month.month + 1)),
          ),
          const SizedBox(height: AppSpacing.md),
          _MetricCard(
            label: 'TOTAL INCOME',
            value: Money.fmt(income),
            trendUp: true,
            trendText: '+2.4%',
            icon: Icons.arrow_downward,
            iconBg: AppColors.primaryFixed,
            iconColor: AppColors.primary,
          ),
          const SizedBox(height: AppSpacing.sm),
          _MetricCard(
            label: 'TOTAL EXPENSES',
            value: Money.fmt(expense),
            trendUp: false,
            trendText: '-1.2%',
            icon: Icons.arrow_upward,
            iconBg: AppColors.errorContainer,
            iconColor: AppColors.error,
          ),
          const SizedBox(height: AppSpacing.sm),
          _MetricCard(
            label: 'NET SAVINGS',
            value: Money.fmt(netSavings),
            trendUp: true,
            trendText: '+5.1%',
            icon: Icons.savings,
            iconBg: AppColors.tertiaryFixed,
            iconColor: AppColors.tertiary,
          ),
          const SizedBox(height: AppSpacing.lg),
          SoftCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Spending Trend', style: AppText.headingLg().copyWith(fontSize: 18)),
                const SizedBox(height: AppSpacing.md),
                SizedBox(height: 160, child: _TrendChart(values: trend)),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SoftCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Categories', style: AppText.headingLg().copyWith(fontSize: 18)),
                const SizedBox(height: AppSpacing.md),
                SizedBox(
                  height: 180,
                  child: _CategoryDonut(breakdown: breakdown, total: totalSpend),
                ),
                const SizedBox(height: AppSpacing.md),
                for (final e in sortedCats.take(3))
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                              color: kCategoryStyles[e.key]!.color,
                              shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                            child: Text(kCategoryStyles[e.key]!.label,
                                style: AppText.bodyMd(color: AppColors.onSurface))),
                        Text(
                          totalSpend == 0
                              ? '0%'
                              : '${(e.value / totalSpend * 100).round()}%',
                          style: AppText.bodyMd(color: AppColors.onSurface)
                              .copyWith(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SoftCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Top Spending', style: AppText.headingLg().copyWith(fontSize: 18)),
                const SizedBox(height: AppSpacing.sm),
                if (sortedCats.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text('No spending recorded this month yet.',
                        style: AppText.bodyMd()),
                  ),
                for (final e in sortedCats)
                  _TopSpendingRow(
                    label: kCategoryStyles[e.key]!.label,
                    icon: kCategoryStyles[e.key]!.icon,
                    color: kCategoryStyles[e.key]!.color,
                    amount: e.value,
                    fraction: totalSpend == 0 ? 0 : e.value / totalSpend,
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SoftCard(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Savings Rate', style: AppText.headingLg().copyWith(fontSize: 18)),
                    const Icon(Icons.emoji_events, color: AppColors.tertiary),
                  ],
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Goal: 35%', style: AppText.bodySm()),
                ),
                const SizedBox(height: AppSpacing.md),
                SizedBox(
                  width: 140,
                  height: 140,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 140,
                        height: 140,
                        child: CircularProgressIndicator(
                          value: savingsRate.toDouble(),
                          strokeWidth: 14,
                          backgroundColor: AppColors.surfaceContainerHigh,
                          valueColor:
                              const AlwaysStoppedAnimation(AppColors.primary),
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('${(savingsRate * 100).round()}%',
                              style: AppText.headingXl()),
                          Text('vs last month',
                              style: AppText.bodySm(color: AppColors.emerald)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthSelector extends StatelessWidget {
  final DateTime month;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  const _MonthSelector(
      {required this.month, required this.onPrev, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
              onPressed: onPrev,
              icon: const Icon(Icons.chevron_left, color: AppColors.primary)),
          Text(DateFormat('MMMM yyyy').format(month),
              style: AppText.bodyMd(color: AppColors.primary)
                  .copyWith(fontWeight: FontWeight.w700)),
          IconButton(
              onPressed: onNext,
              icon: const Icon(Icons.chevron_right, color: AppColors.primary)),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final bool trendUp;
  final String trendText;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;

  const _MetricCard({
    required this.label,
    required this.value,
    required this.trendUp,
    required this.trendText,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppText.labelMd()),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(value,
                        style: AppText.headingLg().copyWith(fontSize: 22)),
                    const SizedBox(width: 8),
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: (trendUp ? AppColors.emerald : AppColors.error)
                            .withOpacity(0.12),
                        borderRadius: BorderRadius.circular(AppRadius.full),
                      ),
                      child: Text(
                        trendText,
                        style: AppText.bodySm(
                                color: trendUp ? AppColors.emerald : AppColors.error)
                            .copyWith(fontWeight: FontWeight.w700, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
                color: iconBg, borderRadius: BorderRadius.circular(AppRadius.md)),
            child: Icon(icon, color: iconColor, size: 20),
          ),
        ],
      ),
    );
  }
}

class _TrendChart extends StatelessWidget {
  final List<double> values;
  const _TrendChart({required this.values});

  @override
  Widget build(BuildContext context) {
    final maxY = (values.isEmpty ? 0 : values.reduce((a, b) => a > b ? a : b));
    final safeMaxY = maxY <= 0 ? 100.0 : maxY * 1.3;
    final spots = [
      for (int i = 0; i < values.length; i++) FlSpot(i.toDouble(), values[i])
    ];

    return LineChart(
      LineChartData(
        minY: 0,
        maxY: safeMaxY,
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          leftTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final labels = ['W1', 'W2', 'W3', 'W4'];
                final i = value.toInt();
                if (i < 0 || i >= labels.length) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(labels[i], style: AppText.bodySm()),
                );
              },
            ),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: AppColors.primary,
            barWidth: 3,
            dotData: FlDotData(
              getDotPainter: (spot, percent, bar, index) => FlDotCirclePainter(
                radius: 4,
                color: AppColors.surfaceContainerLowest,
                strokeColor: AppColors.primary,
                strokeWidth: 2,
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withOpacity(0.18),
                  AppColors.primary.withOpacity(0.0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryDonut extends StatelessWidget {
  final Map<TxCategory, double> breakdown;
  final double total;
  const _CategoryDonut({required this.breakdown, required this.total});

  @override
  Widget build(BuildContext context) {
    if (total == 0) {
      return Center(
        child: Text('Active categories will appear here.',
            style: AppText.bodyMd(), textAlign: TextAlign.center),
      );
    }
    final entries = breakdown.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Stack(
      alignment: Alignment.center,
      children: [
        PieChart(
          PieChartData(
            sectionsSpace: 2,
            centerSpaceRadius: 50,
            sections: [
              for (final e in entries)
                PieChartSectionData(
                  value: e.value,
                  color: kCategoryStyles[e.key]!.color,
                  showTitle: false,
                  radius: 28,
                ),
            ],
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${breakdown.length}', style: AppText.headingLg()),
            Text('Active', style: AppText.bodySm()),
          ],
        ),
      ],
    );
  }
}

class _TopSpendingRow extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final double amount;
  final double fraction;

  const _TopSpendingRow({
    required this.label,
    required this.icon,
    required this.color,
    required this.amount,
    required this.fraction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppRadius.md)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(label,
                        style: AppText.bodyMd(color: AppColors.onSurface)
                            .copyWith(fontWeight: FontWeight.w600)),
                    Text(Money.fmt(amount),
                        style: AppText.bodyMd(color: AppColors.onSurface)),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.full),
                  child: LinearProgressIndicator(
                    value: fraction.clamp(0, 1).toDouble(),
                    minHeight: 6,
                    backgroundColor: AppColors.surfaceContainerHigh,
                    valueColor: AlwaysStoppedAnimation(color),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
