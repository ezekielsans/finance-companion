import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum TxCategory {
  food,
  transport,
  shopping,
  bills,
  health,
  entertainment,
  income,
}

class CategoryStyle {
  final String label;
  final IconData icon;
  final Color color;
  const CategoryStyle(this.label, this.icon, this.color);
}

const Map<TxCategory, CategoryStyle> kCategoryStyles = {
  TxCategory.food: CategoryStyle('Food & Drink', Icons.restaurant, AppColors.catFood),
  TxCategory.transport:
      CategoryStyle('Transport', Icons.directions_car_filled, AppColors.catTransport),
  TxCategory.shopping:
      CategoryStyle('Shopping', Icons.shopping_bag, AppColors.catShopping),
  TxCategory.bills: CategoryStyle('Bills', Icons.receipt_long, AppColors.catBills),
  TxCategory.health:
      CategoryStyle('Health & Wellness', Icons.fitness_center, AppColors.catHealth),
  TxCategory.entertainment:
      CategoryStyle('Entertainment', Icons.movie, AppColors.catEntertainment),
  TxCategory.income: CategoryStyle('Income', Icons.attach_money, AppColors.emerald),
};

enum GoalCategory { travel, tech, emergency, education }

const Map<GoalCategory, CategoryStyle> kGoalCategoryStyles = {
  GoalCategory.travel: CategoryStyle('Travel', Icons.flight, AppColors.catTravel),
  GoalCategory.tech: CategoryStyle('Tech', Icons.laptop_mac, AppColors.catTech),
  GoalCategory.emergency:
      CategoryStyle('Emergency', Icons.shield, AppColors.catEmergency),
  GoalCategory.education:
      CategoryStyle('Education', Icons.school, AppColors.catEducation),
};
