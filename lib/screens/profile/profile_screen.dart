import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/finance_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/app_theme.dart';
import '../../widgets/soft_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceProvider>();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, 120),
        children: [
          Center(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: AppColors.surfaceContainerHigh,
                  child: Icon(Icons.person, size: 40, color: AppColors.onSurfaceVariant),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(finance.userName, style: AppText.headingXl()),
                Text('alex@email.com', style: AppText.bodySm()),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SoftCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _ProfileTile(icon: Icons.account_balance_wallet_outlined, label: 'Linked Accounts'),
                Divider(indent: AppSpacing.md, endIndent: AppSpacing.md),
                _ProfileTile(icon: Icons.notifications_outlined, label: 'Notifications'),
                Divider(indent: AppSpacing.md, endIndent: AppSpacing.md),
                _ProfileTile(icon: Icons.lock_outline, label: 'Security'),
                Divider(indent: AppSpacing.md, endIndent: AppSpacing.md),
                _ProfileTile(icon: Icons.help_outline, label: 'Help & Support'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ProfileTile({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(label, style: AppText.bodyMd(color: AppColors.onSurface)),
      trailing: const Icon(Icons.chevron_right, color: AppColors.outline),
      onTap: () {},
    );
  }
}
