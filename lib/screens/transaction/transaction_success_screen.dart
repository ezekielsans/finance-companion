import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../models/transaction.dart';
import '../../providers/finance_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/app_theme.dart';
import '../../utils/money.dart';
import '../../widgets/category_icon_badge.dart';
import '../../widgets/soft_card.dart';
import 'add_transaction_screen.dart';

class TransactionSuccessScreen extends StatelessWidget {
  const TransactionSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceProvider>();
    final tx = finance.lastSavedTransaction;
    final isExpense = tx?.type != TxType.income;
    final foodSpend = finance.foodSpendThisMonth;
    final foodLimit = finance.foodBudgetLimit;
    final usedFraction = foodLimit == 0 ? 0.0 : (foodSpend / foodLimit).clamp(0, 1);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg, AppSpacing.xl, AppSpacing.lg, AppSpacing.lg),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    Center(
                      child: Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          color: AppColors.primaryFixed.withOpacity(0.5),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Container(
                            width: 64,
                            height: 64,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.check,
                                color: Colors.white, size: 32),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      isExpense ? 'Transaction Saved' : 'Income Saved',
                      textAlign: TextAlign.center,
                      style: AppText.headingXl(color: AppColors.primary),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isExpense
                          ? 'Your expense has been successfully recorded.'
                          : 'Your income has been successfully recorded.',
                      textAlign: TextAlign.center,
                      style: AppText.bodyMd(),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    if (tx != null)
                      SoftCard(
                        child: Column(
                          children: [
                            Text('AMOUNT', style: AppText.labelMd()),
                            const SizedBox(height: 4),
                            Text(Money.fmt(tx.amount),
                                style:
                                    AppText.headingXl().copyWith(fontSize: 32)),
                            const SizedBox(height: AppSpacing.sm),
                            const Divider(),
                            const SizedBox(height: AppSpacing.sm),
                            Row(
                              children: [
                                CategoryIconBadge(
                                    icon: tx.style.icon, color: tx.style.color),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(tx.style.label,
                                          style: AppText.bodyMd(
                                                  color: AppColors.onSurface)
                                              .copyWith(
                                                  fontWeight: FontWeight.w600)),
                                      if (tx.note.isNotEmpty)
                                        Text(tx.note, style: AppText.bodySm()),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(DateFormat('MMM d').format(tx.date),
                                        style: AppText.bodyMd(
                                            color: AppColors.onSurface)),
                                    Text(DateFormat('h:mm a').format(tx.date),
                                        style: AppText.bodySm()),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: AppSpacing.lg),
                    if (isExpense)
                      SoftCard(
                        color: AppColors.surfaceContainerLow,
                        shadow: const [],
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const CategoryIconBadge(
                                    icon: Icons.lightbulb,
                                    color: AppColors.tertiary),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text('Smart Tip',
                                          style: AppText.bodyMd(
                                                  color: AppColors.onSurface)
                                              .copyWith(
                                                  fontWeight: FontWeight.w700)),
                                      const SizedBox(height: 2),
                                      Text(
                                        usedFraction < 0.9
                                            ? 'Nice work staying within budget! You still have room left this month.'
                                            : 'Heads up — you\'re close to your food budget limit this month.',
                                        style: AppText.bodyMd(),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Container(
                              padding: const EdgeInsets.all(AppSpacing.sm),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainerLowest,
                                borderRadius: BorderRadius.circular(AppRadius.md),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('Food Budget',
                                          style: AppText.bodyMd(
                                                  color: AppColors.onSurface)
                                              .copyWith(
                                                  fontWeight: FontWeight.w600)),
                                      Text(
                                          '${Money.fmt(foodSpend)} / ${Money.fmt(foodLimit)}',
                                          style: AppText.bodySm()),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  ClipRRect(
                                    borderRadius:
                                        BorderRadius.circular(AppRadius.full),
                                    child: LinearProgressIndicator(
                                      value: usedFraction.toDouble(),
                                      minHeight: 8,
                                      backgroundColor:
                                          AppColors.surfaceContainerHigh,
                                      valueColor: AlwaysStoppedAnimation(
                                          usedFraction > 0.9
                                              ? AppColors.error
                                              : AppColors.primary),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                        '${(usedFraction * 100).round()}% used',
                                        style: AppText.bodySm()),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () =>
                    Navigator.of(context).popUntil((r) => r.isFirst),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Done'),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              OutlinedButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                        builder: (_) => const AddTransactionScreen()),
                  );
                },
                child: const Text('Add Another Transaction'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
