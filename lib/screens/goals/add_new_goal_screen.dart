import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../models/category.dart';
import '../../models/goal.dart';
import '../../providers/finance_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/app_theme.dart';
import '../../utils/money.dart';

class AddNewGoalScreen extends StatefulWidget {
  const AddNewGoalScreen({super.key});

  @override
  State<AddNewGoalScreen> createState() => _AddNewGoalScreenState();
}

class _AddNewGoalScreenState extends State<AddNewGoalScreen> {
  final TextEditingController _amountController = TextEditingController(text: '');
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  GoalCategory _category = GoalCategory.travel;
  DateTime _targetDate = DateTime(DateTime.now().year + 1, 12, 31);

  double get _targetAmount => double.tryParse(_amountController.text) ?? 0;

  double get _requiredMonthly {
    final now = DateTime.now();
    final months = ((_targetDate.year - now.year) * 12 +
            (_targetDate.month - now.month))
        .clamp(1, 1000);
    return _targetAmount / months;
  }

  bool get _canSubmit => _targetAmount > 0 && _nameController.text.trim().isNotEmpty;

  void _submit() {
    if (!_canSubmit) return;
    final goal = SavingsGoal(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      category: _category,
      targetAmount: _targetAmount,
      targetDate: _targetDate,
      note: _noteController.text.trim(),
    );
    context.read<FinanceProvider>().addGoal(goal);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(title: const Text('New Goal')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.lg),
                children: [
                  Center(
                    child: Column(
                      children: [
                        Text('TARGET AMOUNT', style: AppText.labelMd()),
                        const SizedBox(height: 8),
                        IntrinsicWidth(
                          child: TextField(
                            controller: _amountController,
                            textAlign: TextAlign.center,
                            keyboardType:
                                const TextInputType.numberWithOptions(decimal: true),
                            onChanged: (_) => setState(() {}),
                            style: AppText.displayLgMobile(
                                color: _targetAmount > 0
                                    ? AppColors.onSurface
                                    : AppColors.outline),
                            decoration: const InputDecoration(
                              isCollapsed: true,
                              border: InputBorder.none,
                              filled: false,
                              hintText: '0.00',
                              prefixText: '₱ ',
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(height: 2, width: 80, color: AppColors.primaryFixed),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(AppRadius.xl),
                      boxShadow: AppShadows.card,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Goal Name',
                            style: AppText.bodyMd(color: AppColors.onSurface)
                                .copyWith(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _nameController,
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(hintText: 'e.g., Dream Vacation'),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text('Category',
                            style: AppText.bodyMd(color: AppColors.onSurface)
                                .copyWith(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        SizedBox(
                          height: 88,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              for (final c in GoalCategory.values)
                                Padding(
                                  padding: const EdgeInsets.only(right: AppSpacing.sm),
                                  child: _GoalCategoryChip(
                                    category: c,
                                    selected: c == _category,
                                    onTap: () => setState(() => _category = c),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(AppRadius.xl),
                      boxShadow: AppShadows.card,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Target Date',
                            style: AppText.bodyMd(color: AppColors.onSurface)
                                .copyWith(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        InkWell(
                          onTap: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: _targetDate,
                              firstDate: DateTime.now(),
                              lastDate: DateTime(2100),
                            );
                            if (picked != null) setState(() => _targetDate = picked);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.md, vertical: 14),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerLow,
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                              border: Border.all(color: AppColors.outlineVariant),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.calendar_today,
                                    size: 18, color: AppColors.onSurfaceVariant),
                                const SizedBox(width: 8),
                                Text(DateFormat('MM/dd/yyyy').format(_targetDate),
                                    style: AppText.bodyMd(color: AppColors.onSurface)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                            border: Border.all(color: AppColors.outlineVariant),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Required Savings',
                                        style: AppText.bodyMd(color: AppColors.onSurface)
                                            .copyWith(
                                                fontWeight: FontWeight.w700, fontSize: 17)),
                                    Text(
                                        'To reach your goal by ${DateFormat('MMM yyyy').format(_targetDate)}',
                                        style: AppText.bodySm()),
                                    const SizedBox(height: 8),
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.baseline,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Text(Money.fmt(_requiredMonthly),
                                            style: AppText.headingXl(
                                                color: AppColors.primary)),
                                        const SizedBox(width: 4),
                                        Text('/ month', style: AppText.bodySm()),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.savings, color: AppColors.primary, size: 28),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(AppRadius.xl),
                      boxShadow: AppShadows.card,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Motivation Note (Optional)',
                            style: AppText.bodyMd(color: AppColors.onSurface)
                                .copyWith(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _noteController,
                          maxLines: 3,
                          decoration:
                              const InputDecoration(hintText: 'Why are you saving for this?'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.lg),
              child: ElevatedButton(
                onPressed: _canSubmit ? _submit : null,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_circle_outline, size: 20),
                    SizedBox(width: 8),
                    Text('Create Goal'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GoalCategoryChip extends StatelessWidget {
  final GoalCategory category;
  final bool selected;
  final VoidCallback onTap;
  const _GoalCategoryChip(
      {required this.category, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final style = kGoalCategoryStyles[category]!;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 76,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? style.color.withOpacity(0.1) : AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
              color: selected ? style.color : AppColors.outlineVariant,
              width: selected ? 1.5 : 1),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: style.color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(style.icon, color: style.color, size: 18),
            ),
            const SizedBox(height: 6),
            Text(style.label,
                style: AppText.bodySm(color: AppColors.onSurface)
                    .copyWith(fontWeight: FontWeight.w600, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
