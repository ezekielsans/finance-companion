import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../models/goal.dart';
import '../../providers/finance_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/app_theme.dart';
import '../../utils/money.dart';
import '../../widgets/category_icon_badge.dart';
import '../../widgets/soft_card.dart';
import 'add_new_goal_screen.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final goals = context.watch<FinanceProvider>().goals;

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Goals', style: AppText.headingXl()),
                IconButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AddNewGoalScreen()),
                  ),
                  icon: const Icon(Icons.add_circle, color: AppColors.primary, size: 32),
                ),
              ],
            ),
          ),
          Expanded(
            child: goals.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Text(
                        'No goals yet. Tap + to create your first savings goal.',
                        textAlign: TextAlign.center,
                        style: AppText.bodyMd(),
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 120),
                    itemCount: goals.length,
                    separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
                    itemBuilder: (_, i) => _GoalCard(goal: goals[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final SavingsGoal goal;
  const _GoalCard({required this.goal});

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CategoryIconBadge(icon: goal.style.icon, color: goal.style.color, size: 44),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(goal.name,
                        style: AppText.bodyMd(color: AppColors.onSurface)
                            .copyWith(fontWeight: FontWeight.w700, fontSize: 17)),
                    Text('Target: ${DateFormat('MMM yyyy').format(goal.targetDate)}',
                        style: AppText.bodySm()),
                  ],
                ),
              ),
              Text('${(goal.progress * 100).round()}%',
                  style: AppText.headingLg(color: AppColors.primary).copyWith(fontSize: 20)),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.full),
            child: LinearProgressIndicator(
              value: goal.progress.toDouble(),
              minHeight: 8,
              backgroundColor: AppColors.surfaceContainerHigh,
              valueColor: const AlwaysStoppedAnimation(AppColors.primary),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${Money.fmt(goal.savedAmount)} saved',
                  style: AppText.bodySm(color: AppColors.onSurface)),
              Text('of ${Money.fmt(goal.targetAmount)}', style: AppText.bodySm()),
            ],
          ),
          if (goal.progress < 1) ...[
            const SizedBox(height: AppSpacing.sm),
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Text(
                'Save ${Money.fmt(goal.requiredMonthly)}/month to hit your goal on time.',
                style: AppText.bodySm(color: AppColors.onSurface),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
