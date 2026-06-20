import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../screens/home/home_dashboard_screen.dart';
import '../screens/analytics/monthly_analytics_screen.dart';
import '../screens/goals/goals_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/transaction/add_transaction_screen.dart';

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  static const _screens = [
    HomeDashboardScreen(),
    MonthlyAnalyticsScreen(),
    SizedBox.shrink(), // placeholder for FAB slot, never shown
    GoalsScreen(),
    ProfileScreen(),
  ];

  void _openAddTransaction() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      extendBody: true,
      body: IndexedStack(
        index: _index,
        children: _screens,
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.35),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: FloatingActionButton(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          shape: const CircleBorder(),
          onPressed: _openAddTransaction,
          child: const Icon(Icons.add, size: 28),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _BottomNav(
        index: _index,
        onChanged: (i) => setState(() => _index = i),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;

  const _BottomNav({required this.index, required this.onChanged});

  static const _items = [
    (icon: Icons.home_rounded, label: 'Home'),
    (icon: Icons.donut_small_rounded, label: 'Budget'),
    (icon: null, label: ''), // FAB notch
    (icon: Icons.flag_rounded, label: 'Goals'),
    (icon: Icons.person_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      color: AppColors.surfaceContainerLowest,
      elevation: 8,
      height: 72,
      padding: EdgeInsets.zero,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_items.length, (i) {
          if (_items[i].icon == null) {
            return const SizedBox(width: 56); // space for the FAB
          }
          final selected = i == index;
          final color = selected ? AppColors.primary : AppColors.outline;
          return InkWell(
            onTap: () => onChanged(i),
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(_items[i].icon, color: color, size: 24),
                  const SizedBox(height: 2),
                  Text(_items[i].label,
                      style: AppText.labelMd(color: color)
                          .copyWith(letterSpacing: 0, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
