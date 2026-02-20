import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../../../../core/constants/app_text_style.dart';

/// Compact top bar with safe area for mobile.
class DashboardTopBar extends StatelessWidget {
  final VoidCallback? onLogout;

  const DashboardTopBar({super.key, this.onLogout});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      padding: EdgeInsets.fromLTRB(14, topPadding + 10, 14, 10),
      decoration: BoxDecoration(
        color: AppColor.kBgMid,
        border: Border(
          bottom: BorderSide(color: AppColor.kCyanDim.withOpacity(0.25)),
        ),
      ),
      child: Row(
        children: [
          _buildBrand(),
          const Spacer(),
          _buildInfoChips(),
          const SizedBox(width: 10),
          _buildLogoutBtn(),
        ],
      ),
    );
  }

  Widget _buildBrand() {
    return Row(
      children: [
        Container(
          width: 34, height: 34,
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.kCyan, width: 1.5),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(color: AppColor.kCyan.withOpacity(0.25), blurRadius: 10),
            ],
          ),
          child: const Center(
            child: Text('HST',
                style: TextStyle(
                    color: AppColor.kCyan,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                    fontFamily: 'monospace')),
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('HST CASHIER',
                style: TextStyle(
                    color: AppColor.kCyan,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2.5,
                    fontFamily: 'monospace')),
            Text('POS SYSTEM v1.0', style: AppTextStyles.brandSubtitle),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoChips() {
    return Row(
      children: [
        _Chip(label: 'KASIR', value: 'MEJA 02'),
        const SizedBox(width: 6),
        _Chip(label: 'SHIFT', value: 'SIANG'),
      ],
    );
  }

  Widget _buildLogoutBtn() {
    return GestureDetector(
      onTap: onLogout,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          border: Border.all(color: AppColor.kCyanDim.withOpacity(0.35)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.power_settings_new_rounded,
            color: AppColor.kCyanDim, size: 16),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final String value;
  const _Chip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: AppColor.kBgDeep,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColor.kCyanDim.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  color: AppColor.kTextSec,
                  fontSize: 7,
                  letterSpacing: 1.2,
                  fontFamily: 'monospace')),
          Text(value,
              style: const TextStyle(
                  color: AppColor.kCyan,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                  fontFamily: 'monospace')),
        ],
      ),
    );
  }
}