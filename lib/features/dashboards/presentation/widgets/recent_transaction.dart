import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../../data/models/cashier_model.dart';
import '../controllers/dashboard_controller.dart';

/// Bottom panel showing recent transaction history.
class RecentTransactionsPanel extends StatelessWidget {
  final DashboardController controller;

  const RecentTransactionsPanel({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.kBgMid,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColor.kCyanDim.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.history_rounded,
                  color: AppColor.kPurple, size: 14),
              const SizedBox(width: 8),
              const Text('RIWAYAT TRANSAKSI',
                  style: TextStyle(
                      color: AppColor.kPurple,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2.5,
                      fontFamily: 'monospace')),
              const Spacer(),
              Text('HARI INI',
                  style: TextStyle(
                      color: AppColor.kTextSec,
                      fontSize: 9,
                      letterSpacing: 1.5,
                      fontFamily: 'monospace')),
            ],
          ),
          const SizedBox(height: 12),
          ...controller.recentTransactions
              .map((t) => _TransactionRow(transaction: t)),
        ],
      ),
    );
  }
}

class _TransactionRow extends StatelessWidget {
  final TransactionModel transaction;
  const _TransactionRow({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isPaid  = transaction.status == 'paid';
    // final isVoid  = transaction.status == 'void';
    final statusColor = isPaid ? AppColor.kGreen : Colors.redAccent;
    final statusLabel = isPaid ? 'LUNAS' : 'VOID';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          // Time
          Text(transaction.time,
              style: const TextStyle(
                  color: AppColor.kTextSec,
                  fontSize: 10,
                  fontFamily: 'monospace')),
          const SizedBox(width: 12),
          // ID
          Expanded(
            child: Text(transaction.id,
                style: const TextStyle(
                    color: AppColor.kTextPrim,
                    fontSize: 10,
                    fontFamily: 'monospace')),
          ),
          // Items
          Text('${transaction.itemCount} item',
              style: const TextStyle(
                  color: AppColor.kTextSec,
                  fontSize: 9,
                  fontFamily: 'monospace')),
          const SizedBox(width: 12),
          // Total
          Text(_fmt(transaction.total),
              style: const TextStyle(
                  color: AppColor.kCyan,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace')),
          const SizedBox(width: 10),
          // Status
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: statusColor.withOpacity(0.4)),
            ),
            child: Text(statusLabel,
                style: TextStyle(
                    color: statusColor,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                    fontFamily: 'monospace')),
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