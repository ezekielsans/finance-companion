import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../models/category.dart';
import '../../models/transaction.dart';
import '../../providers/finance_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/app_theme.dart';
import 'transaction_success_screen.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  TxType _type = TxType.expense;
  String _amountStr = '0';
  TxCategory _category = TxCategory.food;
  DateTime _date = DateTime.now();
  String _paymentMethod = 'Cash';
  final TextEditingController _noteController = TextEditingController();

  double get _amount => double.tryParse(_amountStr) ?? 0;

  void _tapKey(String key) {
    setState(() {
      if (key == 'back') {
        _amountStr = _amountStr.length > 1
            ? _amountStr.substring(0, _amountStr.length - 1)
            : '0';
        return;
      }
      if (key == '.') {
        if (!_amountStr.contains('.')) _amountStr += '.';
        return;
      }
      if (_amountStr == '0') {
        _amountStr = key;
      } else {
        // cap at 2 decimal places
        if (_amountStr.contains('.')) {
          final decimals = _amountStr.split('.').last;
          if (decimals.length >= 2) return;
        }
        _amountStr += key;
      }
    });
  }

  void _save() {
    if (_amount <= 0) return;
    final tx = AppTransaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: _type,
      category: _type == TxType.income ? TxCategory.income : _category,
      amount: _amount,
      date: _date,
      note: _noteController.text.trim(),
      paymentMethod: _paymentMethod,
    );
    context.read<FinanceProvider>().addTransaction(tx);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const TransactionSuccessScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isExpense = _type == TxType.expense;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Add Transaction'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Column(
                  children: [
                    const SizedBox(height: AppSpacing.sm),
                    _TypeToggle(
                      isExpense: isExpense,
                      onChanged: (e) => setState(() => _type = e),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Text('How much?', style: AppText.bodyMd()),
                    const SizedBox(height: AppSpacing.sm),
                    FittedBox(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text('₱ ',
                              style: AppText.headingXl(color: AppColors.primary)),
                          Text(
                            NumberFormat('#,##0.##').format(_amount == 0
                                ? 0
                                : double.tryParse(_amountStr) ?? 0) +
                                (_amountStr.endsWith('.') ? '.' : ''),
                            style: AppText.displayLgMobile(color: AppColors.primary),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    SizedBox(
                      height: 92,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          for (final c in TxCategory.values)
                            if (c != TxCategory.income)
                              Padding(
                                padding: const EdgeInsets.only(right: AppSpacing.sm),
                                child: _CategoryChip(
                                  category: c,
                                  selected: c == _category,
                                  onTap: () => setState(() => _category = c),
                                ),
                              ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: _MetaButton(
                            icon: Icons.calendar_today,
                            label: _isToday(_date)
                                ? 'Today'
                                : DateFormat('MMM d').format(_date),
                            onTap: () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: _date,
                                firstDate: DateTime(2020),
                                lastDate: DateTime(2100),
                              );
                              if (picked != null) setState(() => _date = picked);
                            },
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _MetaButton(
                            icon: Icons.account_balance_wallet_outlined,
                            label: _paymentMethod,
                            trailing: Icons.expand_more,
                            onTap: () async {
                              final method = await showModalBottomSheet<String>(
                                context: context,
                                backgroundColor: AppColors.surfaceContainerLowest,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(AppRadius.xl)),
                                ),
                                builder: (_) => _PaymentMethodSheet(
                                    current: _paymentMethod),
                              );
                              if (method != null) {
                                setState(() => _paymentMethod = method);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    TextField(
                      controller: _noteController,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.edit_note),
                        hintText: 'Add note...',
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                ),
              ),
            ),
            _Keypad(onKey: _tapKey),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.lg),
              child: ElevatedButton.icon(
                onPressed: _amount > 0 ? _save : null,
                icon: const Icon(Icons.check),
                label: const Text('Save Transaction'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _isToday(DateTime d) {
    final now = DateTime.now();
    return d.year == now.year && d.month == now.month && d.day == now.day;
  }
}

class _TypeToggle extends StatelessWidget {
  final bool isExpense;
  final ValueChanged<TxType> onChanged;
  const _TypeToggle({required this.isExpense, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ToggleSeg(
              label: 'Expense',
              selected: isExpense,
              onTap: () => onChanged(TxType.expense),
            ),
          ),
          Expanded(
            child: _ToggleSeg(
              label: 'Income',
              selected: !isExpense,
              onTap: () => onChanged(TxType.income),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleSeg extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _ToggleSeg(
      {required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? AppColors.surfaceContainerLowest : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.full),
          boxShadow: selected ? AppShadows.card : null,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: AppText.bodyMd(
                  color: selected ? AppColors.onSurface : AppColors.outline)
              .copyWith(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final TxCategory category;
  final bool selected;
  final VoidCallback onTap;
  const _CategoryChip(
      {required this.category, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final style = kCategoryStyles[category]!;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 80,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          boxShadow: AppShadows.card,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(style.icon,
                color: selected ? Colors.white : style.color, size: 22),
            const SizedBox(height: 6),
            Text(
              style.label.split(' ').first,
              style: AppText.bodySm(
                      color: selected ? Colors.white : AppColors.onSurface)
                  .copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final IconData? trailing;
  final VoidCallback onTap;
  const _MetaButton(
      {required this.icon, required this.label, required this.onTap, this.trailing});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18, color: AppColors.primary),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
              child: Text(label,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.bodySm(color: AppColors.onSurface)
                      .copyWith(fontWeight: FontWeight.w600))),
          if (trailing != null) Icon(trailing, size: 18, color: AppColors.outline),
        ],
      ),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        backgroundColor: AppColors.surfaceContainerLowest,
        side: const BorderSide(color: AppColors.outlineVariant),
      ),
    );
  }
}

class _PaymentMethodSheet extends StatelessWidget {
  final String current;
  const _PaymentMethodSheet({required this.current});

  static const _methods = ['Cash', 'Card', 'Bank Transfer', 'E-Wallet'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Payment Method', style: AppText.headingLg().copyWith(fontSize: 18)),
            const SizedBox(height: AppSpacing.sm),
            for (final m in _methods)
              ListTile(
                title: Text(m, style: AppText.bodyMd(color: AppColors.onSurface)),
                trailing: m == current
                    ? const Icon(Icons.check, color: AppColors.primary)
                    : null,
                onTap: () => Navigator.of(context).pop(m),
              ),
          ],
        ),
      ),
    );
  }
}

class _Keypad extends StatelessWidget {
  final ValueChanged<String> onKey;
  const _Keypad({required this.onKey});

  @override
  Widget build(BuildContext context) {
    const keys = [
      '1', '2', '3',
      '4', '5', '6',
      '7', '8', '9',
      '.', '0', 'back',
    ];
    return Container(
      color: AppColors.surfaceContainerLow,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: 2.4,
        children: [
          for (final k in keys)
            InkWell(
              onTap: () => onKey(k),
              child: Center(
                child: k == 'back'
                    ? const Icon(Icons.backspace_outlined,
                        color: AppColors.onSurface)
                    : Text(k,
                        style: AppText.headingLg().copyWith(fontSize: 26)),
              ),
            ),
        ],
      ),
    );
  }
}
