import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../controllers/dashboard_controller.dart';

/// Cyber-styled search field for filtering products.
class ProductSearchBar extends StatelessWidget {
  final DashboardController controller;

  const ProductSearchBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: controller.updateSearch,
      style: const TextStyle(
          color: AppColor.kTextPrim,
          fontSize: 12,
          fontFamily: 'monospace'),
      decoration: InputDecoration(
        hintText: 'CARI PRODUK...',
        hintStyle: TextStyle(
            color: AppColor.kTextSec.withOpacity(0.5),
            fontSize: 11,
            letterSpacing: 1.5,
            fontFamily: 'monospace'),
        prefixIcon: const Icon(Icons.search_rounded,
            color: AppColor.kCyanDim, size: 18),
        filled: true,
        fillColor: AppColor.kBgDeep,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              BorderSide(color: AppColor.kCyanDim.withOpacity(0.2)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              BorderSide(color: AppColor.kCyanDim.withOpacity(0.2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              const BorderSide(color: AppColor.kCyan, width: 1.5),
        ),
      ),
    );
  }
}