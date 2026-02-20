import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../../data/models/cashier_seed_data.dart';
import '../controllers/dashboard_controller.dart';

/// Horizontal scrollable category filter tabs.
class CategoryFilterTabs extends StatelessWidget {
  final DashboardController controller;

  const CategoryFilterTabs({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (_, __) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: CashierSeedData.categories.map((cat) {
            final isSelected = controller.selectedCategory == cat;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () => controller.selectCategory(cat),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? const LinearGradient(
                            colors: [AppColor.kPurple, AppColor.kCyan])
                        : null,
                    color: isSelected ? null : AppColor.kBgMid,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? Colors.transparent
                          : AppColor.kCyanDim.withOpacity(0.2),
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColor.kCyan.withOpacity(0.2),
                              blurRadius: 10,
                            )
                          ]
                        : [],
                  ),
                  child: Text(
                    cat,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : AppColor.kTextSec,
                      fontSize: 11,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      letterSpacing: 1.5,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}