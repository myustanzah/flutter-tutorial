import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../controllers/dashboard_controller.dart';

/// Stats cards — 2 columns on mobile to avoid overflow.
class StatsSummaryRow extends StatelessWidget {
  final DashboardController controller;
  const StatsSummaryRow({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (_, __) => Column(
        children: [
          // Revenue full width
          _StatCard(
            icon: Icons.trending_up_rounded,
            label: 'PENDAPATAN HARI INI',
            value: _fmt(controller.todayRevenue),
            accentColor: AppColor.kCyan,
            fullWidth: true,
          ),
          const SizedBox(height: 8),
          // Transactions + Cart side by side
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.receipt_long_rounded,
                  label: 'TRANSAKSI',
                  value: '${controller.todayTransactions} TRX',
                  accentColor: AppColor.kPurple,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _StatCard(
                  icon: Icons.shopping_bag_outlined,
                  label: 'KERANJANG',
                  value: '${controller.cartCount} ITEM',
                  accentColor: AppColor.kGreen,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _fmt(double val) {
    final parts = val.toStringAsFixed(0).split('');
    final sb = StringBuffer();
    for (int i = 0; i < parts.length; i++) {
      if (i != 0 && (parts.length - i) % 3 == 0) sb.write('.');
      sb.write(parts[i]);
    }
    return 'Rp $sb';
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color accentColor;
  final bool fullWidth;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.accentColor,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColor.kBgMid,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentColor.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(color: accentColor.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Row(
        mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: accentColor.withOpacity(0.3)),
            ),
            child: Icon(icon, color: accentColor, size: 16),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        color: AppColor.kTextSec,
                        fontSize: 8,
                        letterSpacing: 1.2,
                        fontFamily: 'monospace')),
                const SizedBox(height: 2),
                Text(value,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: accentColor,
                        fontSize: fullWidth ? 16 : 13,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                        fontFamily: 'monospace')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}