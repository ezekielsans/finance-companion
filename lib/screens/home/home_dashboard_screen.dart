import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/transaction.dart';
import '../../providers/finance_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/app_theme.dart';
import '../../utils/money.dart';
import '../../widgets/category_icon_badge.dart';
import '../../widgets/soft_card.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceProvider>();
    final recent = finance.transactions.take(5).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 120),
        children: [
          _Header(name: finance.userName),
          const SizedBox(height: AppSpacing.lg),
          _BalanceCard(
            balance: finance.totalBalance,
            income: finance.totalIncomeAllTime,
            expense: finance.totalExpenseAllTime,
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 132,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _StatCard(
                  icon: Icons.receipt_long,
                  iconColor: AppColors.primary,
                  label: 'Expenses today',
                  value: Money.fmt(finance.expensesToday),
                ),
                const SizedBox(width: AppSpacing.sm),
                _StatCard(
                  icon: Icons.savings,
                  iconColor: AppColors.tertiary,
                  label: 'Savings Goal',
                  value: '${(finance.primaryGoalProgress * 100).round()}%',
                  ring: finance.primaryGoalProgress,
                ),
                const SizedBox(width: AppSpacing.sm),
                _StatCard(
                  icon: Icons.speed,
                  iconColor: AppColors.secondary,
                  label: 'Daily Limit',
                  value: Money.fmt(finance.dailyBudgetLimit),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _SmartTipCard(
            text: finance.foodSpendThisMonth > 0
                ? 'Your food spending is at ${Money.fmt(finance.foodSpendThisMonth)} this month. Try cooking at home more to save.'
                : 'Track a few transactions and we\'ll surface smart tips here.',
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recent', style: AppText.headingLg()),
              TextButton(
                onPressed: () {},
                child: Text('View All',
                    style: AppText.bodyMd(color: AppColors.primary)
                        .copyWith(fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          SoftCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              children: [
                if (recent.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Text('No transactions yet — tap + to add one.',
                        style: AppText.bodyMd()),
                  ),
                for (int i = 0; i < recent.length; i++) ...[
                  _TransactionRow(tx: recent[i]),
                  if (i != recent.length - 1)
                    const Divider(indent: AppSpacing.md, endIndent: AppSpacing.md),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String name;
  const _Header({required this.name});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 24,
          backgroundColor: AppColors.surfaceContainerHigh,
          child: Icon(Icons.person, color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Good morning,', style: AppText.bodyMd()),
              Text(name,
                  style: AppText.headingXl(color: AppColors.primary)),
            ],
          ),
        ),
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surfaceContainerLowest,
            boxShadow: AppShadows.card,
          ),
          child: Stack(
            children: [
              const Center(
                child: Icon(Icons.notifications_outlined,
                    color: AppColors.onSurface),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                      color: AppColors.error, shape: BoxShape.circle),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BalanceCard extends StatelessWidget {
  final double balance;
  final double income;
  final double expense;
  const _BalanceCard(
      {required this.balance, required this.income, required this.expense});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryContainer],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.25),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('TOTAL BALANCE',
              style: AppText.labelMd(color: AppColors.onPrimary.withOpacity(0.8))),
          const SizedBox(height: 8),
          Text(Money.fmt(balance),
              style: AppText.displayLgMobile(color: AppColors.onPrimary)),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              _Pill(
                icon: Icons.arrow_upward,
                text: Money.compact(income),
                bg: Colors.white.withOpacity(0.18),
              ),
              const SizedBox(width: 8),
              _Pill(
                icon: Icons.arrow_downward,
                text: Money.compact(expense),
                bg: AppColors.inverseSurface.withOpacity(0.35),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color bg;
  const _Pill({required this.icon, required this.text, required this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(AppRadius.full)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 4),
          Text(text,
              style: AppText.bodySm(color: Colors.white).copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final double? ring;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    this.ring,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 148,
      child: SoftCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CategoryIconBadge(icon: icon, color: iconColor, size: 36),
                if (ring != null)
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      value: ring,
                      strokeWidth: 3,
                      backgroundColor: AppColors.surfaceContainerHigh,
                      valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                    ),
                  ),
              ],
            ),
            const Spacer(),
            Text(label,
                style: AppText.bodySm(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
            const SizedBox(height: 2),
            Text(value,
                style: AppText.headingLg().copyWith(fontSize: 20),
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}

class _SmartTipCard extends StatelessWidget {
  final String text;
  const _SmartTipCard({required this.text});

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      color: AppColors.surfaceContainerLow,
      shadow: const [],
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CategoryIconBadge(
              icon: Icons.lightbulb, color: AppColors.tertiary),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('SMART TIP', style: AppText.labelMd()),
                const SizedBox(height: 4),
                Text(text, style: AppText.bodyMd(color: AppColors.onSurface)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TransactionRow extends StatelessWidget {
  final AppTransaction tx;
  const _TransactionRow({required this.tx});

  @override
  Widget build(BuildContext context) {
    final isExpense = tx.type == TxType.expense;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 10),
      child: Row(
        children: [
          CategoryIconBadge(icon: tx.style.icon, color: tx.style.color),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tx.note.isEmpty ? tx.style.label : tx.note,
                    style: AppText.bodyMd(color: AppColors.onSurface)
                        .copyWith(fontWeight: FontWeight.w600)),
                Text(tx.style.label, style: AppText.bodySm()),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${isExpense ? '-' : '+'}${Money.fmt(tx.amount)}',
                style: AppText.bodyMd(
                        color: isExpense ? AppColors.onSurface : AppColors.emerald)
                    .copyWith(fontWeight: FontWeight.w700),
              ),
              Text(_relativeDay(tx.date), style: AppText.bodySm()),
            ],
          ),
        ],
      ),
    );
  }

  String _relativeDay(DateTime d) {
    final now = DateTime.now();
    final diff = DateTime(now.year, now.month, now.day)
        .difference(DateTime(d.year, d.month, d.day))
        .inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return '$diff days ago';
  }
}
